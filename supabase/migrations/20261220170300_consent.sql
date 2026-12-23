-- One versioned consent ledger with purposes (architecture principle 3). A decision is never
-- edited: a change of mind is a new row, and the latest row per purpose is what counts.

create schema consent;
comment on schema consent is 'Versioned consent policies and an append-only ledger of decisions.';

create domain consent.purpose as text check (value in ('care', 'ml-research', 'marketing'));

create table consent.policies (
  purpose consent.purpose not null,
  version integer not null check (version > 0),
  published_on date not null,
  -- a short description; the full wording lives with the privacy policy
  summary text not null,
  primary key (purpose, version)
);

create table consent.events (
  id bigint generated always as identity primary key,
  member_id uuid not null references identity.members (id),
  purpose consent.purpose not null,
  policy_version integer not null,
  decision text not null check (decision in ('granted', 'withdrawn')),
  -- where the decision was made
  source text not null check (source in ('sign-up', 'settings', 'seed')),
  recorded_at timestamptz not null default now(),
  foreign key (purpose, policy_version) references consent.policies (purpose, version)
);

create index events_member_idx on consent.events (member_id, purpose, recorded_at desc);

create trigger events_append_only
  before update or delete on consent.events
  for each row execute function audit.reject_change();

create trigger events_no_truncate
  before truncate on consent.events
  for each statement execute function audit.reject_change();

-- Each member's standing decision per purpose. A purpose with no row was never granted.
create view consent.current_decisions
with (security_invoker = true)
as
select distinct on (member_id, purpose)
  member_id, purpose, policy_version, decision, recorded_at
from consent.events
order by member_id, purpose, recorded_at desc, id desc;

alter table consent.policies enable row level security;
alter table consent.events enable row level security;

revoke all on schema consent from public, anon, authenticated;
grant usage on schema consent to service_role;
grant select, insert, update, delete on consent.policies to service_role;
grant select, insert on consent.events to service_role;
grant select on consent.current_decisions to service_role;
