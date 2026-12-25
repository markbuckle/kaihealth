---
name: migration-review
description: "Review new or changed SQL in supabase/migrations/ against the access and privacy rules in docs/database.md. Use when a change touches supabase/migrations/."
user-invocable: true
---

Read-only: report findings, do not edit files. Read `docs/database.md` (Schemas, Access) and the changed migrations, then check each new table, view or column:

1. **Access:** `enable row level security` with no policies. Grants go to `service_role` only, never `public`, `anon` or `authenticated`. A `grant ... on all tables in schema` only covers tables that already exist, so a table added in a later migration needs its own grant.
2. **Append-only:** `audit.events` and `consent.events` keep `select, insert` only and their triggers that reject update, delete and truncate. A new append-only table gets the shared trigger function from the audit migration.
3. **Separation:** no member name, email, province or other contact detail outside `identity`. The one name allowed in `clinical` is `practitioners.display_name`. `clinical` tables key on `subject_id`, and nothing references across `identity` and `clinical` except `identity.members` holding the subject id. `audit` has no foreign keys.
4. **Derived values:** no column stores a result's status or a score. A status that labels a reference zone is fine. Area, status and plan-category domains change together with `apps/web/lib/health/`.
5. **Exposure:** no new schema is added to the API in `supabase/config.jsonc`.
6. **Seeds:** tracked seed files hold synthetic data only, start with `-- SYNTHETIC DEMO DATA`, and name no person (people go in the git-ignored local seed).
7. **Migrations:** a new file per change, never an edit to a migration already on `main`. If a new resource type is read, `docs/database.md` gets its audit row.

Report findings most serious first, each with `file:line`, the rule it breaks and the smallest fix. If nothing is wrong, say so in one line.
