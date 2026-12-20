-- SYNTHETIC DEMO DATA. One invented member, Alex Morgan, and the biomarker catalogue.
-- None of this belongs to a real person and none of it is medical guidance.
-- Generated from apps/web/content/demo at commit cfca793, so the database member matches the
-- demo dashboard value for value. Edit this file directly from now on.
-- The reference ranges are synthetic demo ranges, not clinical ones (see content/demo/results.ts).
-- Runs after the migrations on `supabase db reset`.

-- Biomarker catalogue
insert into clinical.biomarkers
  (id, code_system, code, code_display, name, short_name, area, unit_code, unit_display, decimals, scale_min, scale_max, sort_order)
values
  ('apob', 'urn:kai:placeholder', 'TO-CONFIRM', 'Apolipoprotein B', 'ApoB', 'ApoB', 'heart', 'g/L', 'g/L', 2, 0.4, 1.5, 1),
  ('ldl', 'urn:kai:placeholder', 'TO-CONFIRM', 'LDL cholesterol', 'LDL cholesterol', 'LDL', 'heart', 'mmol/L', 'mmol/L', 1, 1, 4.6, 2),
  ('lpa', 'urn:kai:placeholder', 'TO-CONFIRM', 'Lipoprotein(a)', 'Lp(a)', 'Lp(a)', 'heart', 'nmol/L', 'nmol/L', 0, 0, 250, 3),
  ('hdl', 'urn:kai:placeholder', 'TO-CONFIRM', 'HDL cholesterol', 'HDL cholesterol', 'HDL', 'heart', 'mmol/L', 'mmol/L', 1, 0.6, 2, 4),
  ('hs-crp', 'urn:kai:placeholder', 'TO-CONFIRM', 'C-reactive protein, high sensitivity', 'hs-CRP', 'hs-CRP', 'inflammation', 'mg/L', 'mg/L', 1, 0, 6, 5),
  ('hba1c', 'http://loinc.org', '4548-4', 'Hemoglobin A1c/Hemoglobin.total in Blood', 'HbA1c', 'HbA1c', 'metabolic', '%', '%', 1, 4.5, 7, 6),
  ('fasting-glucose', 'urn:kai:placeholder', 'TO-CONFIRM', 'Glucose, fasting', 'Fasting glucose', 'fasting glucose', 'metabolic', 'mmol/L', 'mmol/L', 1, 3, 7, 7),
  ('triglycerides', 'urn:kai:placeholder', 'TO-CONFIRM', 'Triglycerides', 'Triglycerides', 'triglycerides', 'metabolic', 'mmol/L', 'mmol/L', 1, 0.3, 3, 8),
  ('vitamin-d', 'urn:kai:placeholder', 'TO-CONFIRM', '25-hydroxyvitamin D', 'Vitamin D (25-OH)', 'Vitamin D', 'nutrients', 'nmol/L', 'nmol/L', 0, 0, 120, 9),
  ('vitamin-b12', 'urn:kai:placeholder', 'TO-CONFIRM', 'Vitamin B12', 'Vitamin B12', 'B12', 'nutrients', 'pmol/L', 'pmol/L', 0, 50, 600, 10),
  ('ferritin', 'http://loinc.org', '2276-4', 'Ferritin [Mass/volume] in Serum or Plasma', 'Ferritin', 'ferritin', 'nutrients', 'ug/L', 'µg/L', 0, 0, 220, 11),
  ('alt', 'http://loinc.org', '1742-6', 'Alanine aminotransferase [Enzymatic activity/volume] in Serum or Plasma', 'ALT', 'ALT', 'liver', 'U/L', 'U/L', 0, 0, 70, 12),
  ('testosterone', 'urn:kai:placeholder', 'TO-CONFIRM', 'Testosterone, total', 'Testosterone, total', 'testosterone', 'hormones', 'nmol/L', 'nmol/L', 1, 5, 33, 13),
  ('cortisol', 'urn:kai:placeholder', 'TO-CONFIRM', 'Cortisol, morning', 'Cortisol, morning', 'cortisol', 'hormones', 'nmol/L', 'nmol/L', 0, 80, 620, 14),
  ('dhea-s', 'urn:kai:placeholder', 'TO-CONFIRM', 'DHEA sulfate', 'DHEA-S', 'DHEA-S', 'hormones', 'umol/L', 'µmol/L', 1, 0, 17, 15),
  ('hemoglobin', 'http://loinc.org', '718-7', 'Hemoglobin [Mass/volume] in Blood', 'Hemoglobin', 'hemoglobin', 'blood', 'g/L', 'g/L', 0, 100, 190, 16),
  ('platelets', 'http://loinc.org', '777-3', 'Platelets [#/volume] in Blood by Automated count', 'Platelets', 'platelets', 'blood', '10*9/L', '×10⁹/L', 0, 100, 450, 17),
  ('white-blood-cells', 'http://loinc.org', '6690-2', 'Leukocytes [#/volume] in Blood by Automated count', 'White blood cells', 'white blood cells', 'blood', '10*9/L', '×10⁹/L', 1, 2.5, 12, 18),
  ('egfr', 'urn:kai:placeholder', 'TO-CONFIRM', 'Estimated glomerular filtration rate', 'eGFR', 'eGFR', 'kidney', 'mL/min/{1.73_m2}', 'mL/min/1.73m²', 0, 20, 120, 19),
  ('cystatin-c', 'urn:kai:placeholder', 'TO-CONFIRM', 'Cystatin C', 'Cystatin C', 'cystatin C', 'kidney', 'mg/L', 'mg/L', 2, 0.5, 1.5, 20),
  ('tsh', 'http://loinc.org', '3016-3', 'Thyrotropin [Units/volume] in Serum or Plasma', 'TSH', 'TSH', 'thyroid', 'm[IU]/L', 'mIU/L', 1, 0, 4.5, 21);

insert into clinical.reference_zones (biomarker_id, position, status, low, high)
values
  ('apob', 0, 'optimal', null, 0.8),
  ('apob', 1, 'in-range', 0.8, 1),
  ('apob', 2, 'borderline', 1, 1.2),
  ('apob', 3, 'out-of-range', 1.2, null),
  ('ldl', 0, 'optimal', null, 2.6),
  ('ldl', 1, 'in-range', 2.6, 3.3),
  ('ldl', 2, 'borderline', 3.3, 3.7),
  ('ldl', 3, 'out-of-range', 3.7, null),
  ('lpa', 0, 'optimal', null, 75),
  ('lpa', 1, 'in-range', 75, 100),
  ('lpa', 2, 'borderline', 100, 125),
  ('lpa', 3, 'out-of-range', 125, null),
  ('hdl', 0, 'out-of-range', null, 0.9),
  ('hdl', 1, 'borderline', 0.9, 1),
  ('hdl', 2, 'in-range', 1, 1.3),
  ('hdl', 3, 'optimal', 1.3, null),
  ('hs-crp', 0, 'optimal', null, 1),
  ('hs-crp', 1, 'in-range', 1, 2),
  ('hs-crp', 2, 'borderline', 2, 3),
  ('hs-crp', 3, 'out-of-range', 3, null),
  ('hba1c', 0, 'optimal', null, 5.5),
  ('hba1c', 1, 'in-range', 5.5, 6),
  ('hba1c', 2, 'borderline', 6, 6.5),
  ('hba1c', 3, 'out-of-range', 6.5, null),
  ('fasting-glucose', 0, 'out-of-range', null, 3.3),
  ('fasting-glucose', 1, 'in-range', 3.3, 4),
  ('fasting-glucose', 2, 'optimal', 4, 5.2),
  ('fasting-glucose', 3, 'in-range', 5.2, 5.6),
  ('fasting-glucose', 4, 'borderline', 5.6, 6.1),
  ('fasting-glucose', 5, 'out-of-range', 6.1, null),
  ('triglycerides', 0, 'optimal', null, 1.3),
  ('triglycerides', 1, 'in-range', 1.3, 1.7),
  ('triglycerides', 2, 'borderline', 1.7, 2.3),
  ('triglycerides', 3, 'out-of-range', 2.3, null),
  ('vitamin-d', 0, 'out-of-range', null, 30),
  ('vitamin-d', 1, 'borderline', 30, 50),
  ('vitamin-d', 2, 'in-range', 50, 75),
  ('vitamin-d', 3, 'optimal', 75, null),
  ('vitamin-b12', 0, 'out-of-range', null, 150),
  ('vitamin-b12', 1, 'borderline', 150, 220),
  ('vitamin-b12', 2, 'in-range', 220, 350),
  ('vitamin-b12', 3, 'optimal', 350, null),
  ('ferritin', 0, 'out-of-range', null, 20),
  ('ferritin', 1, 'in-range', 20, 50),
  ('ferritin', 2, 'optimal', 50, 150),
  ('ferritin', 3, 'in-range', 150, 200),
  ('ferritin', 4, 'out-of-range', 200, null),
  ('alt', 0, 'optimal', null, 30),
  ('alt', 1, 'in-range', 30, 40),
  ('alt', 2, 'borderline', 40, 56),
  ('alt', 3, 'out-of-range', 56, null),
  ('testosterone', 0, 'out-of-range', null, 8.6),
  ('testosterone', 1, 'in-range', 8.6, 17),
  ('testosterone', 2, 'optimal', 17, 25),
  ('testosterone', 3, 'in-range', 25, 29),
  ('testosterone', 4, 'out-of-range', 29, null),
  ('cortisol', 0, 'out-of-range', null, 140),
  ('cortisol', 1, 'in-range', 140, 250),
  ('cortisol', 2, 'optimal', 250, 380),
  ('cortisol', 3, 'in-range', 380, 550),
  ('cortisol', 4, 'out-of-range', 550, null),
  ('dhea-s', 0, 'out-of-range', null, 2.2),
  ('dhea-s', 1, 'in-range', 2.2, 4.5),
  ('dhea-s', 2, 'optimal', 4.5, 10),
  ('dhea-s', 3, 'in-range', 10, 15.2),
  ('dhea-s', 4, 'out-of-range', 15.2, null),
  ('hemoglobin', 0, 'out-of-range', null, 120),
  ('hemoglobin', 1, 'in-range', 120, 135),
  ('hemoglobin', 2, 'optimal', 135, 160),
  ('hemoglobin', 3, 'in-range', 160, 175),
  ('hemoglobin', 4, 'out-of-range', 175, null),
  ('platelets', 0, 'out-of-range', null, 140),
  ('platelets', 1, 'in-range', 140, 180),
  ('platelets', 2, 'optimal', 180, 320),
  ('platelets', 3, 'in-range', 320, 400),
  ('platelets', 4, 'out-of-range', 400, null),
  ('white-blood-cells', 0, 'out-of-range', null, 3.5),
  ('white-blood-cells', 1, 'in-range', 3.5, 4),
  ('white-blood-cells', 2, 'optimal', 4, 5.5),
  ('white-blood-cells', 3, 'in-range', 5.5, 10.5),
  ('white-blood-cells', 4, 'out-of-range', 10.5, null),
  ('egfr', 0, 'out-of-range', null, 45),
  ('egfr', 1, 'borderline', 45, 60),
  ('egfr', 2, 'in-range', 60, 90),
  ('egfr', 3, 'optimal', 90, null),
  ('cystatin-c', 0, 'optimal', null, 0.85),
  ('cystatin-c', 1, 'in-range', 0.85, 1),
  ('cystatin-c', 2, 'borderline', 1, 1.2),
  ('cystatin-c', 3, 'out-of-range', 1.2, null),
  ('tsh', 0, 'out-of-range', null, 0.4),
  ('tsh', 1, 'in-range', 0.4, 1),
  ('tsh', 2, 'optimal', 1, 2.5),
  ('tsh', 3, 'in-range', 2.5, 4),
  ('tsh', 4, 'out-of-range', 4, null);

-- The demo clinician and member. The ids are fixed so the app can find the demo member; real
-- members get random ones.
insert into clinical.practitioners (id, display_name, credential)
values ('4a9d2c81-e7f3-4b56-a1d8-0c6b3f92e5a7', 'Jordan Lee', 'NP');

insert into clinical.subjects (id, clinician_id, created_at)
values ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', '4a9d2c81-e7f3-4b56-a1d8-0c6b3f92e5a7', '2026-03-30 14:00:00-02:30');

insert into identity.members (id, subject_id, first_name, last_name, email, province, is_synthetic, created_at)
values ('7f3c9a52-4d1e-4b8a-9c61-2e5f0a7b8d14', 'b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', 'Alex', 'Morgan', 'alex.morgan@example.com', 'NL', true, '2026-03-30 14:00:00-02:30');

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

-- The next draw is due in a month, not booked yet. No results consult is booked.
insert into clinical.appointments (subject_id, kind, status, scheduled_date, scheduled_precision)
values ('b2e84f17-6a3d-4c92-8f05-9d1c7e4a3b60', 'blood-draw', 'due', '2027-04-01', 'month');

-- Unread notifications for the bell (the demo shows 2)
insert into identity.notifications (member_id, kind, created_at)
values
  ('7f3c9a52-4d1e-4b8a-9c61-2e5f0a7b8d14', 'results-ready', '2026-10-21 09:00:00-02:30'),
  ('7f3c9a52-4d1e-4b8a-9c61-2e5f0a7b8d14', 'clinician-note', '2026-10-21 09:05:00-02:30');

-- Consent. The policy summaries are placeholders until the wording is written with a privacy lawyer.
insert into consent.policies (purpose, version, published_on, summary)
values
  ('care', 1, '2026-03-01', '[PLACEHOLDER] Use of results to provide care and clinician review.'),
  ('ml-research', 1, '2026-03-01', '[PLACEHOLDER] Use of de-identified results for research.'),
  ('marketing', 1, '2026-03-01', '[PLACEHOLDER] Product news by email.');

-- The demo member agreed to care only.
insert into consent.events (member_id, purpose, policy_version, decision, source, recorded_at)
values ('7f3c9a52-4d1e-4b8a-9c61-2e5f0a7b8d14', 'care', 1, 'granted', 'seed', '2026-03-30 14:00:00-02:30');
