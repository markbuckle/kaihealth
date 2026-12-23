select r.effective_date, b.name, o.value, b.unit_display
from clinical.observations o
join clinical.biomarkers b on b.id = o.biomarker_id
join clinical.diagnostic_reports r on r.id = o.report_id
order by b.sort_order, r.effective_date;