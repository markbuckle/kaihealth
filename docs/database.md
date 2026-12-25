# Database

Phase 0 database for the demo member. Supabase Postgres 17, synthetic data only. Follows the design principles in `architecture.md`.

## Schemas

| Schema | Holds | Rules |
|---|---|---|
| `identity` | `members` (name, email, province, the subject id, an optional `auth_user_id`) and `notifications` | No health data. Notifications store a kind, never a result. |
| `clinical` | `subjects`, `practitioners`, the `biomarkers` catalogue and its `reference_zones`, `diagnostic_reports` (one per draw), `observations` (one per result), `clinician_notes`, `recommendations`, `weekly_focus`, `appointments` | No member names or contact details. The one name is a practitioner's `display_name`, shown to the member as their clinician. Everything is keyed by `subject_id`, a random id that only `identity.members` maps to a person. |
| `consent` | `policies` (purpose and version) and `events`, plus the `current_decisions` view | `events` is append-only. A change of mind is a new row. |
| `audit` | `events`: who read or changed which resource, for which subject and purpose | Append-only and without foreign keys, so it can move to its own account in Phase 1. |

### How results are shaped

- A `diagnostic_reports` row is a FHIR DiagnosticReport: one blood draw, `preliminary` while a clinician reviews and `final` once signed off.
- An `observations` row is a FHIR Observation. It keeps the unit and reference range it was reported with, so a later catalogue change never changes an old result.
- Partial dates (FHIR allows `2026-04`) are stored as the first of the month with `effective_precision = 'month'`.
- **Statuses and scores are never stored.** The app derives them with `apps/web/lib/health/`, as it does today.
- The area, status and plan-category lists are SQL domains that mirror `lib/health/`. Change both together.

### Access

- Row-level security is on for every table, with no policies, and the `anon` and `authenticated` roles have no access to these schemas. The browser never queries the database.
- The server reads and writes with the service role. It can only `select` and `insert` on `audit.events` and `consent.events`, and a trigger rejects any update, delete or truncate there for every role.
- None of these schemas is exposed through the Supabase REST API (`config.jsonc` keeps the default `public` only).

## How the app reads it

`apps/web/lib/member-data.ts` is the only thing screens read from. It reads the member from this database through `apps/web/lib/member-database.ts` and works out what the screens show. The landing page never reads the database: its preview uses `content/demo/`.

- **Query layer.** postgres.js 3.4 (`postgres`): plain SQL over a direct or pooled connection, from the server only. It has no tie to Supabase, so it moves unchanged to a managed Postgres in Canada in Phase 1. Version 4 is a rewrite first released in October 2026; moving to 4.x is a later upgrade.
- **Role.** Every query runs in a transaction that starts with `set local role service_role`, so it gets that role's grants and not the login's, which owns the tables. Set per transaction, it also works through a transaction-mode pooler.
- **Separation.** One query turns the member id into a subject id (`identity`). The clinical queries are given only the subject id. No query joins the two schemas, and email and province are never selected.
- **Final reports only.** A draw that is not signed off yet is not read.
- **Ranges.** Each result's status comes from the reference range stored with it, not from the catalogue.
- **Failure.** If the database cannot be reached, the dashboard shows an error after 5 seconds. The landing page is unaffected.

### Audit rows

Every read of clinical data writes to `audit.events` in the same transaction, so nothing is returned unless the rows are saved. One `/dashboard` load writes five rows with one `request_id`: `CareTeam`, `DiagnosticReport`, `Observation`, `CarePlan` and `Appointment`.

- `actor_type` is `system` with no `actor_id`, because nobody is signed in. `purpose` is `care`.
- `resource_id` is null: the read covers all of the subject's records of that type.
- Reading a name, the unread count or the biomarker catalogue writes no row. None of them is a member's health data.

## The demo member

No person is named in the code. The seed loads in three parts:

1. `supabase/seed.sql`: the biomarker catalogue and consent policies.
2. `supabase/seed.people.local.sql`: the clinician, and the member with their name, email, subject id, notifications and consent. Git ignores it; copy `seed.people.example.sql` to create it.
3. `supabase/seed.record.sql`: the member's clinical record, keyed by the subject and clinician ids only, so on its own it points at no one.

The committed parts were generated from `apps/web/content/demo/` and are edited by hand from now on.

- One invented member in NL, `is_synthetic = true`. The app finds it by `DEMO_MEMBER_ID`. No sign-in account is linked yet.
- One invented clinician, an NP.
- Two draws (April 2026, month only, and 14 October 2026, reviewed 21 October), 21 results each, and the clinician's note on the October ApoB result.
- The action plan, this week's focus (week of 14 December 2026), the next draw due April 2027, two unread notifications.
- Consent: care granted. ML research and marketing never granted. Policy wording is a placeholder.

## Running it locally

Needs Docker Desktop.

```
pnpm dlx supabase start      # first run downloads the images
pnpm dlx supabase db reset   # applies migrations/ then the three seed files
pnpm dlx supabase stop
```

Studio opens at http://127.0.0.1:54323. The demo member is in Table Editor under the `identity` schema.

### Setting it up for the dashboard

The dashboard needs the database; the landing page does not. Before the first `db reset`:

1. Copy `supabase/seed.people.example.sql` to `supabase/seed.people.local.sql` and replace the placeholder names, email and member id with invented ones. Keep the clinician and subject ids: `seed.record.sql` points at them. Without this file the reset stops with a foreign key error.
2. Copy `apps/web/.env.example` to `apps/web/.env.local`.
3. Set `DATABASE_URL` to the database URL from `pnpm dlx supabase status`, and `DEMO_MEMBER_ID` to the member id from step 1.
4. Run `pnpm dlx supabase db reset`, then restart `pnpm start`.

| Setting | What it holds |
|---|---|
| `DATABASE_URL` | Where the database is, with its password. Never committed. |
| `DEMO_MEMBER_ID` | The member the demo dashboard shows. |

If either is missing, `/dashboard` shows an error that names it.

## The hosted demo

The public demo on Vercel reads a hosted Supabase project. Setting it up needs your Supabase and Vercel accounts:

1. Create a Supabase project in the Canada (Central) region, `ca-central-1`. Under Settings, API, keep the exposed schemas to `public` only.
2. Link it and load the schema and seed, including your `seed.people.local.sql`:
   ```
   pnpm dlx supabase login
   pnpm dlx supabase link --project-ref <project ref>
   pnpm dlx supabase db push --remote --include-seed
   ```
3. In Vercel, add `DATABASE_URL` and `DEMO_MEMBER_ID` under Settings, Environment Variables, for Production and Preview. Use the transaction pooler connection string (port 6543) from the project's Connect panel: Vercel functions have no IPv6, which the direct connection needs.
4. Redeploy.

Free Supabase projects pause after a week without use. While paused, `/dashboard` shows an error until the project is restored in the Supabase dashboard.

### Local services

`supabase start` runs each Supabase service in its own container. Only `db` holds data; the rest are features. Keep a service off in `supabase/config.jsonc` (`"enabled": false` at the top of its section) until a feature needs it, and turn it on in that feature's PR. Fewer running services means fewer places to misconfigure.

| Container | What it does | Config section | Turn it on when |
|---|---|---|---|
| db | Postgres, where all the data lives | `db` | Always on |
| studio, pg_meta | The web UI for browsing tables, and its helper | `studio` | Always on locally for development. Never deployed. |
| auth | Supabase Auth: sign-up, sign-in, sessions, MFA | `auth` | Kept on. Used from the sign-in PR, when `identity.members.auth_user_id` gets linked. |
| kong, rest | The API gateway, and the REST API generated from the database | `api` | Kept on, because auth is reached through kong. The REST API serves only `public`, and the app does not use it. |
| storage | File storage in buckets | `storage` | Members can download lab report PDFs or requisitions, or upload files. Files go in object storage with only the reference in the database. |
| realtime | Pushes database changes to the browser over websockets | `realtime` | Something must update live without a refresh, such as Messages or a results-ready alert. Not needed while pages load on request. |
| edge_runtime | Serverless functions that run next to the database | `edge_runtime` | A job must run outside Next.js, such as a lab partner webhook or a scheduled reminder. Next.js route handlers cover most of this first. |
| inbucket | A fake inbox that catches emails sent locally | `local_smtp` | Testing auth emails (sign-up confirmation, magic links, password reset) or the mailer adapter. |
| analytics, vector | Collects and searches logs from the other services | `analytics` | Debugging the other services through their logs. Before real members, logs move to the Canadian logging setup instead. |

## Not done yet

- **Sign-in.** `identity.members.auth_user_id` links a member to a Supabase Auth user when that arrives. Until then the dashboard always shows the demo member.
- **New members with no data.** Home throws a clear error when a member has no clinician, no next draw or no weekly focus. The sign-in PR must handle a new member who has none of these yet.
- **Results in clinician review.** Only `final` reports are read, so a draw waiting for sign-off does not show at all. An "in clinician review" state needs the `preliminary` reports to be read too.
- **postgres.js 4.x.** A later upgrade, once the rewrite has settled.
- **Billing.** No membership table until Stripe test mode is wired in.
