-- Clinical data (architecture principle 1). Nothing in this schema names a person: results
-- belong to a subject, a random id. Only identity.members knows which member a subject is.
-- Results are shaped like FHIR: a DiagnosticReport is one blood draw and holds Observations.
-- Statuses and scores are never stored. The app derives them from a value and its reference
-- range with the pure functions in apps/web/lib/health/.

create schema clinical;
comment on schema clinical is 'FHIR-shaped results and care data, keyed by subject id only.';

-- These lists mirror apps/web/lib/health/ (areas.ts, types.ts, plan.ts). Change both together.
create domain clinical.area_id as text
  check (value in ('heart', 'inflammation', 'metabolic', 'nutrients', 'liver', 'hormones', 'blood', 'kidney', 'thyroid'));

create domain clinical.result_status as text
  check (value in ('optimal', 'in-range', 'borderline', 'out-of-range'));

create domain clinical.plan_category as text
  check (value in ('exercise', 'nutrition', 'sleep', 'lifestyle', 'screening', 'follow-up-testing'));

-- FHIR allows partial dates. A month-precision date is stored as the first of the month.
create domain clinical.date_precision as text check (value in ('day', 'month'));

create table clinical.practitioners (
  id uuid primary key default gen_random_uuid(),
  display_name text not null,
  -- for example NP or MD
  credential text not null,
  created_at timestamptz not null default now()
);

create table clinical.subjects (
  id uuid primary key default gen_random_uuid(),
  -- the clinician who reviews this subject's results
  clinician_id uuid references clinical.practitioners (id),
  created_at timestamptz not null default now()
);

-- The biomarker catalogue. Shared by every subject, so it holds no personal data.
create table clinical.biomarkers (
  id text primary key check (id ~ '^[a-z0-9]+(-[a-z0-9]+)*$'),
  -- urn:kai:placeholder marks a LOINC code still to be confirmed
  code_system text not null,
  code text not null,
  code_display text not null,
  name text not null,
  -- the name as it reads inside a sentence
  short_name text not null,
  area clinical.area_id not null,
  -- a UCUM code for data and a display form for people
  unit_code text not null,
  unit_display text not null,
  decimals smallint not null check (decimals between 0 and 4),
  -- the values at either end of the range bar
  scale_min numeric not null,
  scale_max numeric not null,
  sort_order smallint not null unique,
  check (scale_min < scale_max)
);

-- The current reference range of each biomarker, as zones running low to high.
create table clinical.reference_zones (
  biomarker_id text not null references clinical.biomarkers (id) on delete cascade,
  position smallint not null check (position >= 0),
  status clinical.result_status not null,
  -- low is inclusive, high is exclusive; null means open-ended
  low numeric,
  high numeric,
  primary key (biomarker_id, position),
  check (low is null or high is null or low < high)
);

-- One blood draw and its review.
create table clinical.diagnostic_reports (
  id uuid primary key default gen_random_uuid(),
  subject_id uuid not null references clinical.subjects (id) on delete cascade,
  -- FHIR DiagnosticReport.status: preliminary while a clinician reviews, final once signed off
  status text not null check (status in ('registered', 'partial', 'preliminary', 'final')),
  effective_date date not null,
  effective_precision clinical.date_precision not null default 'day',
  reviewed_on date,
  reviewed_by uuid references clinical.practitioners (id),
  created_at timestamptz not null default now(),
  unique (id, subject_id),
  check (effective_precision = 'day' or extract(day from effective_date) = 1),
  check ((reviewed_on is null) = (reviewed_by is null)),
  check (reviewed_on is null or reviewed_on >= effective_date)
);

create index diagnostic_reports_subject_idx on clinical.diagnostic_reports (subject_id, effective_date desc);

-- One result. The unit and reference range are copied from the lab at result time, so a later
-- change to the catalogue never changes an old result's status.
create table clinical.observations (
  id uuid primary key default gen_random_uuid(),
  subject_id uuid not null,
  report_id uuid not null,
  biomarker_id text not null references clinical.biomarkers (id),
  value numeric not null,
  unit_code text not null,
  -- an array of { status, low?, high? } zones, the same shape as reference_zones
  reference_range jsonb not null check (jsonb_typeof(reference_range) = 'array'),
  created_at timestamptz not null default now(),
  unique (report_id, biomarker_id),
  -- an observation always belongs to the same subject as its report
  foreign key (report_id, subject_id)
    references clinical.diagnostic_reports (id, subject_id) on delete cascade
);

create index observations_subject_biomarker_idx on clinical.observations (subject_id, biomarker_id);

create table clinical.clinician_notes (
  id uuid primary key default gen_random_uuid(),
  subject_id uuid not null references clinical.subjects (id) on delete cascade,
  -- the result the note is about, if any
  observation_id uuid references clinical.observations (id) on delete cascade,
  author_id uuid not null references clinical.practitioners (id),
  written_on date not null,
  body text not null
);

create index clinician_notes_subject_idx on clinical.clinician_notes (subject_id, written_on desc);

-- The action plan.
create table clinical.recommendations (
  id uuid primary key default gen_random_uuid(),
  subject_id uuid not null references clinical.subjects (id) on delete cascade,
  -- a stable name the app links to, for example strength-training
  slug text not null check (slug ~ '^[a-z0-9]+(-[a-z0-9]+)*$'),
  category clinical.plan_category not null,
  -- 1 is the first thing to focus on
  rank smallint not null check (rank > 0),
  title text not null,
  areas clinical.area_id[] not null default '{}',
  -- a second link on the card, for example "Meal ideas"
  secondary_action text,
  unique (subject_id, slug),
  unique (subject_id, rank)
);

-- One step from a recommendation, picked for a week.
create table clinical.weekly_focus (
  id uuid primary key default gen_random_uuid(),
  subject_id uuid not null references clinical.subjects (id) on delete cascade,
  recommendation_id uuid not null references clinical.recommendations (id) on delete cascade,
  -- the Monday the focus starts
  week_of date not null check (extract(isodow from week_of) = 1),
  title text not null,
  summary text not null,
  detail text not null,
  areas clinical.area_id[] not null default '{}',
  unique (subject_id, week_of)
);

-- Upcoming draws and consults. Past draws live in diagnostic_reports.
create table clinical.appointments (
  id uuid primary key default gen_random_uuid(),
  subject_id uuid not null references clinical.subjects (id) on delete cascade,
  kind text not null check (kind in ('blood-draw', 'results-consult')),
  -- due: expected but not booked yet
  status text not null check (status in ('due', 'booked', 'completed', 'cancelled')),
  scheduled_date date not null,
  scheduled_precision clinical.date_precision not null default 'day',
  check (scheduled_precision = 'day' or extract(day from scheduled_date) = 1),
  -- only a due appointment may be known to the month alone
  check (scheduled_precision = 'day' or status = 'due')
);

create index appointments_subject_idx on clinical.appointments (subject_id, scheduled_date);

-- Locked to browser roles. The server reads with the service role, and the browser never
-- queries the database (architecture plan, "never query from the browser").
alter table clinical.practitioners enable row level security;
alter table clinical.subjects enable row level security;
alter table clinical.biomarkers enable row level security;
alter table clinical.reference_zones enable row level security;
alter table clinical.diagnostic_reports enable row level security;
alter table clinical.observations enable row level security;
alter table clinical.clinician_notes enable row level security;
alter table clinical.recommendations enable row level security;
alter table clinical.weekly_focus enable row level security;
alter table clinical.appointments enable row level security;

revoke all on schema clinical from public, anon, authenticated;
grant usage on schema clinical to service_role;
grant select, insert, update, delete on all tables in schema clinical to service_role;
