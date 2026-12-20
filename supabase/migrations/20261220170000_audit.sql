-- Audit log of every health-data read and change (architecture principle 4).
-- Phase 0 keeps it in its own schema. Phase 1 moves it to a separate account, so nothing here
-- has a foreign key into the other schemas: an audit row must outlive what it describes.

create schema audit;
comment on schema audit is 'Append-only audit log. Rows are inserted, never changed or removed.';

-- Shared by every append-only table (this one and consent.events).
create function audit.reject_change() returns trigger
language plpgsql
set search_path = ''
as $$
begin
  raise exception '% is append-only: % is not allowed', tg_table_schema || '.' || tg_table_name, tg_op
    using errcode = 'insufficient_privilege';
end;
$$;

create table audit.events (
  id bigint generated always as identity primary key,
  occurred_at timestamptz not null default now(),
  actor_type text not null check (actor_type in ('member', 'practitioner', 'system')),
  -- null for system actors
  actor_id uuid,
  action text not null check (action in ('read', 'create', 'update', 'delete', 'export')),
  -- the clinical subject whose data was touched, never a name or email
  subject_id uuid,
  -- a FHIR resource type, for example Observation or DiagnosticReport
  resource_type text not null,
  resource_id text,
  purpose text not null default 'care' check (purpose in ('care', 'ml-research', 'marketing')),
  -- ties the rows of one request together
  request_id text,
  check ((actor_type = 'system') = (actor_id is null))
);

create index events_subject_idx on audit.events (subject_id, occurred_at desc);

create trigger events_append_only
  before update or delete on audit.events
  for each row execute function audit.reject_change();

create trigger events_no_truncate
  before truncate on audit.events
  for each statement execute function audit.reject_change();

alter table audit.events enable row level security;

-- No browser role reads or writes the audit log. The server writes it with the service role.
revoke all on schema audit from public, anon, authenticated;
grant usage on schema audit to service_role;
grant select, insert on audit.events to service_role;
