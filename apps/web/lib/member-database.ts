// Reads the member from Postgres for lib/member-data.ts, the only file that imports this one.
// Plain SQL over a direct or pooled connection, so any Postgres host works.
//
// Identity and clinical data are read in separate queries. The identity query turns a member id
// into a subject id, and that id is all the clinical queries are given. Statuses and scores are
// never read: lib/health derives them.

// fails the build if a client component ever imports this file
import 'server-only';
import { randomUUID } from 'node:crypto';
import { connection } from 'next/server';
import postgres from 'postgres';
import { type AreaId, healthAreas } from './health/areas';
import { planCategories, type Recommendation } from './health/plan';
import { toObservation } from './health/results';
import {
  type Biomarker,
  type Draw,
  type ReferenceRange,
  type ResultSeries,
  statuses,
} from './health/types';

export type MemberRecord = { firstName: string; lastName: string; unreadNotifications: number };

export type WeeklyFocus = {
  recommendationId: string;
  title: string;
  summary: string;
  detail: string;
  areas: AreaId[];
};

// what Home is worked out from
export type HomeRecord = {
  firstName: string;
  clinician: string;
  // oldest first
  draws: Draw[];
  // in the order the dashboard lists biomarkers
  series: ResultSeries[];
  nextDrawDue: string;
  resultsConsultBooked: boolean;
  recommendations: Recommendation[];
  weeklyFocus: WeeklyFocus;
};

let client: postgres.Sql | undefined;

async function database(): Promise<postgres.Sql> {
  // keeps every query at request time, so a build never reads the database
  await connection();
  if (!client) {
    const url = process.env.DATABASE_URL;
    if (!url) throw new Error('DATABASE_URL is not set. See apps/web/.env.example.');
    client = postgres(url, {
      // seconds; idle connections close so dev server reloads and idle functions let them go
      connect_timeout: 5,
      idle_timeout: 20,
      // a transaction-mode pooler, which serverless hosts need, cannot keep prepared statements
      prepare: false,
    });
  }
  return client;
}

// Every query runs in a transaction as service_role, so it gets that role's limited grants and
// not the login's, which owns the tables. Set per transaction, it also works through a pooler.
function asServiceRole<T>(sql: postgres.Sql, read: (tx: postgres.TransactionSql) => Promise<T>) {
  return sql.begin('isolation level repeatable read', async (tx) => {
    await tx`set local role service_role`;
    return read(tx);
  });
}

export async function readMember(memberId: string): Promise<MemberRecord> {
  const sql = await database();
  const [member] = await asServiceRole(
    sql,
    (tx) => tx<{ first_name: string; last_name: string; unread: number }[]>`
      select m.first_name, m.last_name,
        (select count(*)::int from identity.notifications n
          where n.member_id = m.id and n.read_at is null) as unread
      from identity.members m
      where m.id = ${memberId}
    `,
  );
  if (!member) throw new Error('No member has the configured id.');
  return {
    firstName: member.first_name,
    lastName: member.last_name,
    unreadNotifications: member.unread,
  };
}

export async function readHome(memberId: string): Promise<HomeRecord> {
  const sql = await database();
  const [member] = await asServiceRole(
    sql,
    (tx) => tx<{ first_name: string; subject_id: string }[]>`
      select first_name, subject_id from identity.members where id = ${memberId}
    `,
  );
  if (!member) throw new Error('No member has the configured id.');
  return { firstName: member.first_name, ...(await readCare(sql, member.subject_id)) };
}

// the FHIR resource types readCare reads, one audit row each
const careResources = ['CareTeam', 'DiagnosticReport', 'Observation', 'CarePlan', 'Appointment'];

// A transaction of its own, apart from the identity read. The audit rows share it with the
// clinical reads, so nothing is returned unless they are saved.
function readCare(sql: postgres.Sql, subjectId: string): Promise<Omit<HomeRecord, 'firstName'>> {
  return asServiceRole(sql, async (tx) => {
    await auditReads(tx, subjectId, careResources);
    const [clinician, results, plan, appointments] = await Promise.all([
      readClinician(tx, subjectId),
      readResults(tx, subjectId),
      readPlan(tx, subjectId),
      readAppointments(tx, subjectId),
    ]);
    return { clinician, ...results, ...plan, ...appointments };
  });
}

async function auditReads(tx: postgres.TransactionSql, subjectId: string, resources: string[]) {
  const requestId = randomUUID();
  const events = resources.map((resource) => ({
    // no one is signed in yet, so no member or practitioner can be named as the reader
    actor_type: 'system',
    action: 'read',
    subject_id: subjectId,
    resource_type: resource,
    purpose: 'care',
    request_id: requestId,
  }));
  await tx`insert into audit.events ${tx(events)}`;
}

async function readClinician(tx: postgres.TransactionSql, subjectId: string): Promise<string> {
  const [clinician] = await tx<{ label: string }[]>`
    select ${practitionerLabel(tx)} as label
    from clinical.subjects s
    join clinical.practitioners p on p.id = s.clinician_id
    where s.id = ${subjectId}
  `;
  if (!clinician) throw new Error('The member has no clinician.');
  return clinician.label;
}

type ReportRow = {
  id: string;
  drawn: string;
  reviewed_on: string | null;
  reviewed_by: string | null;
};

type ObservationRow = {
  report_id: string;
  drawn: string;
  value: number;
  unit_code: string;
  reference_range: (Omit<ReferenceRange, 'status'> & { status: string })[];
  biomarker_id: string;
  code_system: string;
  code: string;
  code_display: string;
  name: string;
  short_name: string;
  area: string;
  unit_display: string;
  decimals: number;
  scale_min: number;
  scale_max: number;
};

// Only final reports: a draw still in clinician review stays off the dashboard.
async function readResults(
  tx: postgres.TransactionSql,
  subjectId: string,
): Promise<Pick<HomeRecord, 'draws' | 'series'>> {
  const drawn = partialDate(tx, 'r.effective_date', 'r.effective_precision');
  const [reports, observations] = await Promise.all([
    tx<ReportRow[]>`
      select r.id, ${drawn} as drawn, r.reviewed_on::text,
        ${practitionerLabel(tx)} as reviewed_by
      from clinical.diagnostic_reports r
      left join clinical.practitioners p on p.id = r.reviewed_by
      where r.subject_id = ${subjectId} and r.status = 'final'
      order by r.effective_date
    `,
    // numeric arrives as text unless it is cast
    tx<ObservationRow[]>`
      select o.report_id, ${drawn} as drawn, o.value::float8, o.unit_code, o.reference_range,
        o.biomarker_id, b.code_system, b.code, b.code_display, b.name, b.short_name, b.area,
        b.unit_display, b.decimals, b.scale_min::float8, b.scale_max::float8
      from clinical.observations o
      join clinical.diagnostic_reports r on r.id = o.report_id
      join clinical.biomarkers b on b.id = o.biomarker_id
      where o.subject_id = ${subjectId} and r.status = 'final'
      order by b.sort_order, r.effective_date
    `,
  ]);

  const draws = reports.map(
    (report): Draw => ({
      drawn: report.drawn,
      ...(report.reviewed_on && report.reviewed_by
        ? { reviewed: { date: report.reviewed_on, by: report.reviewed_by } }
        : {}),
      values: Object.fromEntries(
        observations
          .filter((row) => row.report_id === report.id)
          .map((row) => [row.biomarker_id, row.value]),
      ),
    }),
  );

  // Each result is read against the range it was reported with, so a later catalogue change
  // never changes an old status. The series itself carries the newest result's range.
  const series = new Map<string, ResultSeries>();
  for (const row of observations) {
    const biomarker = toBiomarker(row);
    const earlier = series.get(biomarker.id)?.observations ?? [];
    const observation = toObservation(biomarker, row.value, row.drawn);
    series.set(biomarker.id, { biomarker, observations: [...earlier, observation] });
  }
  return { draws, series: [...series.values()] };
}

function toBiomarker(row: ObservationRow): Biomarker {
  return {
    id: row.biomarker_id,
    code: { system: row.code_system, code: row.code, display: row.code_display },
    name: row.name,
    shortName: row.short_name,
    area: oneOf(areaIds, row.area),
    unit: { code: row.unit_code, display: row.unit_display },
    precision: row.decimals,
    referenceRange: row.reference_range.map((zone) => ({
      ...zone,
      status: oneOf(statuses, zone.status),
    })),
    scale: { min: row.scale_min, max: row.scale_max },
  };
}

type RecommendationRow = {
  slug: string;
  category: string;
  rank: number;
  title: string;
  areas: string[];
  secondary_action: string | null;
};

type FocusRow = { slug: string; title: string; summary: string; detail: string; areas: string[] };

async function readPlan(
  tx: postgres.TransactionSql,
  subjectId: string,
): Promise<Pick<HomeRecord, 'recommendations' | 'weeklyFocus'>> {
  const [recommendations, [focus]] = await Promise.all([
    tx<RecommendationRow[]>`
      select slug, category, rank, title, areas::text[], secondary_action
      from clinical.recommendations
      where subject_id = ${subjectId}
      order by rank
    `,
    // the latest week that has started
    tx<FocusRow[]>`
      select r.slug, f.title, f.summary, f.detail, f.areas::text[]
      from clinical.weekly_focus f
      join clinical.recommendations r on r.id = f.recommendation_id
      where f.subject_id = ${subjectId} and f.week_of <= current_date
      order by f.week_of desc
      limit 1
    `,
  ]);
  if (!focus) throw new Error('The member has no weekly focus.');

  return {
    recommendations: recommendations.map((row) => ({
      id: row.slug,
      category: oneOf(planCategoryIds, row.category),
      rank: row.rank,
      title: row.title,
      areas: row.areas.map((area) => oneOf(areaIds, area)),
      ...(row.secondary_action ? { secondaryAction: row.secondary_action } : {}),
    })),
    weeklyFocus: {
      recommendationId: focus.slug,
      title: focus.title,
      summary: focus.summary,
      detail: focus.detail,
      areas: focus.areas.map((area) => oneOf(areaIds, area)),
    },
  };
}

async function readAppointments(
  tx: postgres.TransactionSql,
  subjectId: string,
): Promise<Pick<HomeRecord, 'nextDrawDue' | 'resultsConsultBooked'>> {
  const upcoming = await tx<{ kind: string; status: string; scheduled: string }[]>`
    select kind, status, ${partialDate(tx, 'scheduled_date', 'scheduled_precision')} as scheduled
    from clinical.appointments
    where subject_id = ${subjectId} and status in ('due', 'booked')
    order by scheduled_date
  `;
  const nextDraw = upcoming.find((row) => row.kind === 'blood-draw');
  if (!nextDraw) throw new Error('The member has no next draw.');
  return {
    nextDrawDue: nextDraw.scheduled,
    resultsConsultBooked: upcoming.some(
      (row) => row.kind === 'results-consult' && row.status === 'booked',
    ),
  };
}

// the display name and credential, such as "<name>, NP", for a query that joins
// clinical.practitioners as p
function practitionerLabel(tx: postgres.TransactionSql) {
  return tx`p.display_name || ', ' || p.credential`;
}

// "2026-10-14", or "2026-04" when only the month is known. Formatted by Postgres, so no Date
// object is made and no time zone can shift a day.
function partialDate(tx: postgres.TransactionSql, date: string, precision: string) {
  return tx`to_char(${tx(date)}, case ${tx(precision)} when 'month' then 'YYYY-MM' else 'YYYY-MM-DD' end)`;
}

const areaIds = healthAreas.map((area) => area.id);
const planCategoryIds = planCategories.map((category) => category.id);

// The SQL domains mirror the lists in lib/health. This fails loudly if the two ever drift apart.
function oneOf<T extends string>(list: readonly T[], value: string): T {
  const match = list.find((entry) => entry === value);
  if (!match) throw new Error(`The database holds "${value}", which lib/health does not list.`);
  return match;
}
