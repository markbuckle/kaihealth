-- SYNTHETIC DEMO DATA. The demo member's clinical record, part 3 of the seed (see seed.sql).
-- Keyed by subject id and clinician id only; the people behind them are in seed.people.local.sql.
-- None of this belongs to a real person and none of it is medical guidance.

-- Two draws, oldest first. Only the month of the April draw is known.
insert into clinical.diagnostic_reports (id, subject_id, status, effective_date, effective_precision, reviewed_on, reviewed_by)
values
  ('e1a5c3f0-8b2d-4e71-9a46-3c0d7f5b1e28', 'b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', 'final', '2026-04-01', 'month', null, null),
  ('91d0b6e4-2f7a-4c38-b5e1-6a9f0c2d4b73', 'b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', 'final', '2026-10-14', 'day', '2026-10-21', '4a9d2c81-e7f3-4b56-a1d8-0c6b3f92e5a7');

-- Each result keeps the unit and reference range it was reported with.
insert into clinical.observations (subject_id, report_id, biomarker_id, value, unit_code, reference_range)
values
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', 'e1a5c3f0-8b2d-4e71-9a46-3c0d7f5b1e28', 'apob', 1.15, 'g/L', '[{"status":"optimal","high":0.8},{"status":"in-range","low":0.8,"high":1},{"status":"borderline","low":1,"high":1.2},{"status":"out-of-range","low":1.2}]'),
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', 'e1a5c3f0-8b2d-4e71-9a46-3c0d7f5b1e28', 'ldl', 3.8, 'mmol/L', '[{"status":"optimal","high":2.6},{"status":"in-range","low":2.6,"high":3.3},{"status":"borderline","low":3.3,"high":3.7},{"status":"out-of-range","low":3.7}]'),
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', 'e1a5c3f0-8b2d-4e71-9a46-3c0d7f5b1e28', 'lpa', 180, 'nmol/L', '[{"status":"optimal","high":75},{"status":"in-range","low":75,"high":100},{"status":"borderline","low":100,"high":125},{"status":"out-of-range","low":125}]'),
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', 'e1a5c3f0-8b2d-4e71-9a46-3c0d7f5b1e28', 'hdl', 1.3, 'mmol/L', '[{"status":"out-of-range","high":0.9},{"status":"borderline","low":0.9,"high":1},{"status":"in-range","low":1,"high":1.3},{"status":"optimal","low":1.3}]'),
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', 'e1a5c3f0-8b2d-4e71-9a46-3c0d7f5b1e28', 'hs-crp', 3.1, 'mg/L', '[{"status":"optimal","high":1},{"status":"in-range","low":1,"high":2},{"status":"borderline","low":2,"high":3},{"status":"out-of-range","low":3}]'),
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', 'e1a5c3f0-8b2d-4e71-9a46-3c0d7f5b1e28', 'hba1c', 5.9, '%', '[{"status":"optimal","high":5.5},{"status":"in-range","low":5.5,"high":6},{"status":"borderline","low":6,"high":6.5},{"status":"out-of-range","low":6.5}]'),
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', 'e1a5c3f0-8b2d-4e71-9a46-3c0d7f5b1e28', 'fasting-glucose', 5.6, 'mmol/L', '[{"status":"out-of-range","high":3.3},{"status":"in-range","low":3.3,"high":4},{"status":"optimal","low":4,"high":5.2},{"status":"in-range","low":5.2,"high":5.6},{"status":"borderline","low":5.6,"high":6.1},{"status":"out-of-range","low":6.1}]'),
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', 'e1a5c3f0-8b2d-4e71-9a46-3c0d7f5b1e28', 'triglycerides', 1.4, 'mmol/L', '[{"status":"optimal","high":1.3},{"status":"in-range","low":1.3,"high":1.7},{"status":"borderline","low":1.7,"high":2.3},{"status":"out-of-range","low":2.3}]'),
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', 'e1a5c3f0-8b2d-4e71-9a46-3c0d7f5b1e28', 'vitamin-d', 42, 'nmol/L', '[{"status":"out-of-range","high":30},{"status":"borderline","low":30,"high":50},{"status":"in-range","low":50,"high":75},{"status":"optimal","low":75}]'),
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', 'e1a5c3f0-8b2d-4e71-9a46-3c0d7f5b1e28', 'vitamin-b12', 290, 'pmol/L', '[{"status":"out-of-range","high":150},{"status":"borderline","low":150,"high":220},{"status":"in-range","low":220,"high":350},{"status":"optimal","low":350}]'),
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', 'e1a5c3f0-8b2d-4e71-9a46-3c0d7f5b1e28', 'ferritin', 88, 'ug/L', '[{"status":"out-of-range","high":20},{"status":"in-range","low":20,"high":50},{"status":"optimal","low":50,"high":150},{"status":"in-range","low":150,"high":200},{"status":"out-of-range","low":200}]'),
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', 'e1a5c3f0-8b2d-4e71-9a46-3c0d7f5b1e28', 'alt', 44, 'U/L', '[{"status":"optimal","high":30},{"status":"in-range","low":30,"high":40},{"status":"borderline","low":40,"high":56},{"status":"out-of-range","low":56}]'),
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', 'e1a5c3f0-8b2d-4e71-9a46-3c0d7f5b1e28', 'testosterone', 15.9, 'nmol/L', '[{"status":"out-of-range","high":8.6},{"status":"in-range","low":8.6,"high":17},{"status":"optimal","low":17,"high":25},{"status":"in-range","low":25,"high":29},{"status":"out-of-range","low":29}]'),
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', 'e1a5c3f0-8b2d-4e71-9a46-3c0d7f5b1e28', 'cortisol', 445, 'nmol/L', '[{"status":"out-of-range","high":140},{"status":"in-range","low":140,"high":250},{"status":"optimal","low":250,"high":380},{"status":"in-range","low":380,"high":550},{"status":"out-of-range","low":550}]'),
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', 'e1a5c3f0-8b2d-4e71-9a46-3c0d7f5b1e28', 'dhea-s', 6.9, 'umol/L', '[{"status":"out-of-range","high":2.2},{"status":"in-range","low":2.2,"high":4.5},{"status":"optimal","low":4.5,"high":10},{"status":"in-range","low":10,"high":15.2},{"status":"out-of-range","low":15.2}]'),
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', 'e1a5c3f0-8b2d-4e71-9a46-3c0d7f5b1e28', 'hemoglobin', 146, 'g/L', '[{"status":"out-of-range","high":120},{"status":"in-range","low":120,"high":135},{"status":"optimal","low":135,"high":160},{"status":"in-range","low":160,"high":175},{"status":"out-of-range","low":175}]'),
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', 'e1a5c3f0-8b2d-4e71-9a46-3c0d7f5b1e28', 'platelets', 232, '10*9/L', '[{"status":"out-of-range","high":140},{"status":"in-range","low":140,"high":180},{"status":"optimal","low":180,"high":320},{"status":"in-range","low":320,"high":400},{"status":"out-of-range","low":400}]'),
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', 'e1a5c3f0-8b2d-4e71-9a46-3c0d7f5b1e28', 'white-blood-cells', 5.8, '10*9/L', '[{"status":"out-of-range","high":3.5},{"status":"in-range","low":3.5,"high":4},{"status":"optimal","low":4,"high":5.5},{"status":"in-range","low":5.5,"high":10.5},{"status":"out-of-range","low":10.5}]'),
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', 'e1a5c3f0-8b2d-4e71-9a46-3c0d7f5b1e28', 'egfr', 96, 'mL/min/{1.73_m2}', '[{"status":"out-of-range","high":45},{"status":"borderline","low":45,"high":60},{"status":"in-range","low":60,"high":90},{"status":"optimal","low":90}]'),
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', 'e1a5c3f0-8b2d-4e71-9a46-3c0d7f5b1e28', 'cystatin-c', 0.82, 'mg/L', '[{"status":"optimal","high":0.85},{"status":"in-range","low":0.85,"high":1},{"status":"borderline","low":1,"high":1.2},{"status":"out-of-range","low":1.2}]'),
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', 'e1a5c3f0-8b2d-4e71-9a46-3c0d7f5b1e28', 'tsh', 2, 'm[IU]/L', '[{"status":"out-of-range","high":0.4},{"status":"in-range","low":0.4,"high":1},{"status":"optimal","low":1,"high":2.5},{"status":"in-range","low":2.5,"high":4},{"status":"out-of-range","low":4}]'),
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', '91d0b6e4-2f7a-4c38-b5e1-6a9f0c2d4b73', 'apob', 1.02, 'g/L', '[{"status":"optimal","high":0.8},{"status":"in-range","low":0.8,"high":1},{"status":"borderline","low":1,"high":1.2},{"status":"out-of-range","low":1.2}]'),
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', '91d0b6e4-2f7a-4c38-b5e1-6a9f0c2d4b73', 'ldl', 3.4, 'mmol/L', '[{"status":"optimal","high":2.6},{"status":"in-range","low":2.6,"high":3.3},{"status":"borderline","low":3.3,"high":3.7},{"status":"out-of-range","low":3.7}]'),
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', '91d0b6e4-2f7a-4c38-b5e1-6a9f0c2d4b73', 'lpa', 178, 'nmol/L', '[{"status":"optimal","high":75},{"status":"in-range","low":75,"high":100},{"status":"borderline","low":100,"high":125},{"status":"out-of-range","low":125}]'),
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', '91d0b6e4-2f7a-4c38-b5e1-6a9f0c2d4b73', 'hdl', 1.4, 'mmol/L', '[{"status":"out-of-range","high":0.9},{"status":"borderline","low":0.9,"high":1},{"status":"in-range","low":1,"high":1.3},{"status":"optimal","low":1.3}]'),
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', '91d0b6e4-2f7a-4c38-b5e1-6a9f0c2d4b73', 'hs-crp', 2.2, 'mg/L', '[{"status":"optimal","high":1},{"status":"in-range","low":1,"high":2},{"status":"borderline","low":2,"high":3},{"status":"out-of-range","low":3}]'),
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', '91d0b6e4-2f7a-4c38-b5e1-6a9f0c2d4b73', 'hba1c', 5.7, '%', '[{"status":"optimal","high":5.5},{"status":"in-range","low":5.5,"high":6},{"status":"borderline","low":6,"high":6.5},{"status":"out-of-range","low":6.5}]'),
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', '91d0b6e4-2f7a-4c38-b5e1-6a9f0c2d4b73', 'fasting-glucose', 5.3, 'mmol/L', '[{"status":"out-of-range","high":3.3},{"status":"in-range","low":3.3,"high":4},{"status":"optimal","low":4,"high":5.2},{"status":"in-range","low":5.2,"high":5.6},{"status":"borderline","low":5.6,"high":6.1},{"status":"out-of-range","low":6.1}]'),
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', '91d0b6e4-2f7a-4c38-b5e1-6a9f0c2d4b73', 'triglycerides', 1.1, 'mmol/L', '[{"status":"optimal","high":1.3},{"status":"in-range","low":1.3,"high":1.7},{"status":"borderline","low":1.7,"high":2.3},{"status":"out-of-range","low":2.3}]'),
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', '91d0b6e4-2f7a-4c38-b5e1-6a9f0c2d4b73', 'vitamin-d', 61, 'nmol/L', '[{"status":"out-of-range","high":30},{"status":"borderline","low":30,"high":50},{"status":"in-range","low":50,"high":75},{"status":"optimal","low":75}]'),
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', '91d0b6e4-2f7a-4c38-b5e1-6a9f0c2d4b73', 'vitamin-b12', 310, 'pmol/L', '[{"status":"out-of-range","high":150},{"status":"borderline","low":150,"high":220},{"status":"in-range","low":220,"high":350},{"status":"optimal","low":350}]'),
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', '91d0b6e4-2f7a-4c38-b5e1-6a9f0c2d4b73', 'ferritin', 85, 'ug/L', '[{"status":"out-of-range","high":20},{"status":"in-range","low":20,"high":50},{"status":"optimal","low":50,"high":150},{"status":"in-range","low":150,"high":200},{"status":"out-of-range","low":200}]'),
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', '91d0b6e4-2f7a-4c38-b5e1-6a9f0c2d4b73', 'alt', 36, 'U/L', '[{"status":"optimal","high":30},{"status":"in-range","low":30,"high":40},{"status":"borderline","low":40,"high":56},{"status":"out-of-range","low":56}]'),
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', '91d0b6e4-2f7a-4c38-b5e1-6a9f0c2d4b73', 'testosterone', 16.8, 'nmol/L', '[{"status":"out-of-range","high":8.6},{"status":"in-range","low":8.6,"high":17},{"status":"optimal","low":17,"high":25},{"status":"in-range","low":25,"high":29},{"status":"out-of-range","low":29}]'),
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', '91d0b6e4-2f7a-4c38-b5e1-6a9f0c2d4b73', 'cortisol', 410, 'nmol/L', '[{"status":"out-of-range","high":140},{"status":"in-range","low":140,"high":250},{"status":"optimal","low":250,"high":380},{"status":"in-range","low":380,"high":550},{"status":"out-of-range","low":550}]'),
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', '91d0b6e4-2f7a-4c38-b5e1-6a9f0c2d4b73', 'dhea-s', 7.2, 'umol/L', '[{"status":"out-of-range","high":2.2},{"status":"in-range","low":2.2,"high":4.5},{"status":"optimal","low":4.5,"high":10},{"status":"in-range","low":10,"high":15.2},{"status":"out-of-range","low":15.2}]'),
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', '91d0b6e4-2f7a-4c38-b5e1-6a9f0c2d4b73', 'hemoglobin', 148, 'g/L', '[{"status":"out-of-range","high":120},{"status":"in-range","low":120,"high":135},{"status":"optimal","low":135,"high":160},{"status":"in-range","low":160,"high":175},{"status":"out-of-range","low":175}]'),
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', '91d0b6e4-2f7a-4c38-b5e1-6a9f0c2d4b73', 'platelets', 240, '10*9/L', '[{"status":"out-of-range","high":140},{"status":"in-range","low":140,"high":180},{"status":"optimal","low":180,"high":320},{"status":"in-range","low":320,"high":400},{"status":"out-of-range","low":400}]'),
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', '91d0b6e4-2f7a-4c38-b5e1-6a9f0c2d4b73', 'white-blood-cells', 6.1, '10*9/L', '[{"status":"out-of-range","high":3.5},{"status":"in-range","low":3.5,"high":4},{"status":"optimal","low":4,"high":5.5},{"status":"in-range","low":5.5,"high":10.5},{"status":"out-of-range","low":10.5}]'),
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', '91d0b6e4-2f7a-4c38-b5e1-6a9f0c2d4b73', 'egfr', 98, 'mL/min/{1.73_m2}', '[{"status":"out-of-range","high":45},{"status":"borderline","low":45,"high":60},{"status":"in-range","low":60,"high":90},{"status":"optimal","low":90}]'),
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', '91d0b6e4-2f7a-4c38-b5e1-6a9f0c2d4b73', 'cystatin-c', 0.78, 'mg/L', '[{"status":"optimal","high":0.85},{"status":"in-range","low":0.85,"high":1},{"status":"borderline","low":1,"high":1.2},{"status":"out-of-range","low":1.2}]'),
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', '91d0b6e4-2f7a-4c38-b5e1-6a9f0c2d4b73', 'tsh', 2.1, 'm[IU]/L', '[{"status":"out-of-range","high":0.4},{"status":"in-range","low":0.4,"high":1},{"status":"optimal","low":1,"high":2.5},{"status":"in-range","low":2.5,"high":4},{"status":"out-of-range","low":4}]');

insert into clinical.clinician_notes (subject_id, observation_id, author_id, written_on, body)
select 'b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', o.id, '4a9d2c81-e7f3-4b56-a1d8-0c6b3f92e5a7', '2026-10-21', 'Good progress since April. With your Lp(a) and family history, I would like to see ApoB under 0.90 g/L. Strength training and more soluble fibre are your best next steps. We will recheck in April.'
from clinical.observations o
where o.report_id = '91d0b6e4-2f7a-4c38-b5e1-6a9f0c2d4b73' and o.biomarker_id = 'apob';

-- The action plan and this week's focus
insert into clinical.recommendations (subject_id, slug, category, rank, title, areas, secondary_action)
values
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', 'strength-training', 'exercise', 1, 'Strength training twice a week', array['heart', 'metabolic']::clinical.area_id[], 'Plan your sessions'),
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', 'soluble-fibre', 'nutrition', 2, 'Add 10 g of soluble fibre a day to help lower ApoB', array['heart']::clinical.area_id[], 'Meal ideas'),
  ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', 'lpa-follow-up', 'follow-up-testing', 3, 'Talk to your family doctor about your Lp(a) result', array['heart']::clinical.area_id[], null);

-- week_of is not in the demo content: the week of 14 December 2026, when this seed was written.
insert into clinical.weekly_focus (subject_id, recommendation_id, week_of, title, summary, detail, areas)
select 'b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', r.id, '2026-12-14', 'Add two strength sessions', 'Two 25 minute sessions on non-back-to-back days.', 'Strength work helps lower ApoB and improves how your body handles sugar.', array['heart', 'metabolic']::clinical.area_id[]
from clinical.recommendations r
where r.subject_id = 'b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60' and r.slug = 'strength-training';

-- The next draw is due in April 2027, known to the month only, and not booked yet. No results consult is booked.
insert into clinical.appointments (subject_id, kind, status, scheduled_date, scheduled_precision)
values ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', 'blood-draw', 'due', '2027-04-01', 'month');
