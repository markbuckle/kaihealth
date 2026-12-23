-- SYNTHETIC DEMO DATA. Copy to seed.people.local.sql, which git ignores,
-- and replace the placeholder names, email and member id with invented ones.
-- Part 2 of the seed (see seed.sql): loaded by `supabase db reset` before seed.record.sql, which
-- needs the clinician and subject ids below, so keep those two as they are. Set DEMO_MEMBER_ID in
-- apps/web/.env.local to the member id. None of this belongs to a real person.

insert into clinical.practitioners (id, display_name, credential)
values ('4a9d2c81-e7f3-4b56-a1d8-0c6b3f92e5a7', 'Clinician Name', 'NP');

-- the member's clinical subject, a random id that only identity.members links to a person
insert into clinical.subjects (id, clinician_id, created_at)
values ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', '4a9d2c81-e7f3-4b56-a1d8-0c6b3f92e5a7', '2026-03-30 14:00:00-02:30');

insert into identity.members (id, subject_id, first_name, last_name, email, province, is_synthetic, created_at)
values ('00000000-0000-4000-8000-000000000000', 'b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', 'First', 'Last', 'member@example.com', 'NL', true, '2026-03-30 14:00:00-02:30');

-- unread notifications for the bell
insert into identity.notifications (member_id, kind, created_at)
values
  ('00000000-0000-4000-8000-000000000000', 'results-ready', '2026-10-21 09:00:00-02:30'),
  ('00000000-0000-4000-8000-000000000000', 'clinician-note', '2026-10-21 09:05:00-02:30');

-- the member agreed to care only
insert into consent.events (member_id, purpose, policy_version, decision, source, recorded_at)
values ('00000000-0000-4000-8000-000000000000', 'care', 1, 'granted', 'seed', '2026-03-30 14:00:00-02:30');
