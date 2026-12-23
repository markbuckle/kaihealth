-- Identity data (architecture principle 1). Names and contact details live here and nowhere
-- else. A member points at one clinical subject; nothing in the clinical schema points back.

create schema identity;
comment on schema identity is 'Who members are. No health data.';

create table identity.members (
  id uuid primary key default gen_random_uuid(),
  -- set when the member signs in for the first time; null for a seeded demo member
  auth_user_id uuid unique references auth.users (id) on delete set null,
  subject_id uuid not null unique references clinical.subjects (id),
  first_name text not null,
  last_name text not null,
  email text not null,
  -- two-letter code; Quebec stays out until Phase 3
  province text not null check (province in ('NL', 'NS', 'PE', 'NB', 'ON', 'MB', 'SK', 'AB', 'BC', 'YT', 'NT', 'NU')),
  -- true for invented members, so they can be found and removed before real data arrives
  is_synthetic boolean not null default false,
  created_at timestamptz not null default now()
);

create unique index members_email_idx on identity.members (lower(email));

-- What the bell in the top bar counts. Kinds only, never result values (principle 2).
create table identity.notifications (
  id uuid primary key default gen_random_uuid(),
  member_id uuid not null references identity.members (id) on delete cascade,
  kind text not null check (kind in ('results-ready', 'clinician-note', 'draw-reminder', 'message')),
  created_at timestamptz not null default now(),
  read_at timestamptz,
  check (read_at is null or read_at >= created_at)
);

create index notifications_unread_idx on identity.notifications (member_id) where read_at is null;

alter table identity.members enable row level security;
alter table identity.notifications enable row level security;

revoke all on schema identity from public, anon, authenticated;
grant usage on schema identity to service_role;
grant select, insert, update, delete on all tables in schema identity to service_role;
