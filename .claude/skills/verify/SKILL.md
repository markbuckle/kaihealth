---
name: verify
description: "Review the current branch's changes against CLAUDE.md before they are committed. Use before shipping any change."
user-invocable: true
---

Review the uncommitted and branch changes (`git diff main...HEAD` plus the working tree). Read-only: report findings, do not edit files.

1. Run the gates, in order, and stop at the first failure: `pnpm format`, `pnpm lint`, `pnpm typecheck`, `pnpm build`. Give the error if one fails.
2. Read the diff against the rules in CLAUDE.md. Check these in particular:
   - Data: dashboard pages never import `content/demo/` and only `lib/member-data.ts` imports `lib/member-database.ts`. SQL names its columns, filters clinical reads by `subject_id`, and writes its `audit.events` rows in the same transaction. Statuses and scores are derived, never typed or stored.
   - Privacy: no real names, emails or ids in code, no analytics or third-party scripts, no `NEXT_PUBLIC_` database variable, `content/demo/` files start with `// SYNTHETIC DEMO DATA`, no new medical claims.
   - UI: Radix imported only inside `components/ui/`, primitives take a `variant`, role tokens used before one-off values (marked `// one-off:`), new dashboard pages added to `content/dashboard-nav.ts` with the right `ready` flag, no link that can 404.
   - Code: no `any`, no `as` cast to silence a type error, no non-null assertion, no new dependency, relative imports, kebab-case files, no dead code or speculative abstraction.
   - Prose: no em dashes or double hyphens in comments, copy or docs.
   - Files that must stay untouched: `design/wireframe/`, the `original` look on the landing page, and the git-ignored `seed.people.local.sql`.
3. If the diff touches `apps/web/lib/member-*.ts`, `supabase/` or `apps/web/content/demo/`, run the `privacy-reviewer` agent on those files and include its findings. If it touches `supabase/migrations/`, also follow the `migration-review` skill.
4. Report what you ran and what it showed. List findings most serious first, each with `file:line`, what is wrong and the smallest fix. If nothing is wrong, say so plainly.
