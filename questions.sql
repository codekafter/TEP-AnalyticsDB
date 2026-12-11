SELECT
    DATEPART(WEEKDAY, arrived_at) AS weekday_num,
    CASE DATEPART(WEEKDAY, arrived_at)
        WHEN 1 THEN N'Κυριακή'
        WHEN 2 THEN N'Δευτέρα'
        WHEN 3 THEN N'Τρίτη'
        WHEN 4 THEN N'Τετάρτη'
        WHEN 5 THEN N'Πέμπτη'
        WHEN 6 THEN N'Παρασκευή'
        WHEN 7 THEN N'Σάββατο'
    END AS day_of_week,
    DATEPART(HOUR, arrived_at) AS arrival_hour,
    outcome_category,
    COUNT(*) AS arrivals_count
FROM tep_visits
GROUP BY
    DATEPART(WEEKDAY, arrived_at),
    DATEPART(HOUR, arrived_at),
    outcome_category
ORDER BY
    weekday_num,
    arrival_hour,
    outcome_category;
    
    
SELECT
    d.dept_name,
    v.triage_level,
    COUNT(*) AS total_visits,
    AVG(DATEDIFF(MINUTE, v.arrived_at, v.triaged_at)) AS avg_wait_to_triage_min,
    AVG(DATEDIFF(MINUTE, v.arrived_at, v.discharged_at)) AS avg_total_los_min
FROM tep_visits v
JOIN departments d ON v.department_id = d.department_id
WHERE v.triaged_at IS NOT NULL
  AND v.discharged_at IS NOT NULL
GROUP BY
    d.dept_name,
    v.triage_level
ORDER BY
    d.dept_name,
    v.triage_level;
    
SELECT
    v.visit_id,
    p.first_name + N' ' + p.last_name AS patient_name,
    d_init.icd_code AS initial_icd,
    d_init.description AS initial_diagnosis,
    d_fin.icd_code AS final_icd,
    d_fin.description AS final_diagnosis,
    v.outcome_category
FROM tep_visits v
JOIN patients p ON v.patient_id = p.patient_id
LEFT JOIN visit_diagnoses vd_init
    ON v.visit_id = vd_init.visit_id AND vd_init.diag_stage = 'INITIAL' AND vd_init.is_primary = 1
LEFT JOIN diagnosis_codes d_init
    ON vd_init.icd_code = d_init.icd_code
LEFT JOIN visit_diagnoses vd_fin
    ON v.visit_id = vd_fin.visit_id AND vd_fin.diag_stage = 'FINAL' AND vd_fin.is_primary = 1
LEFT JOIN diagnosis_codes d_fin
    ON vd_fin.icd_code = d_fin.icd_code
ORDER BY v.visit_id;

SELECT
    v.visit_id,
    p.first_name + N' ' + p.last_name AS patient_name,
    doc.document_xml.value('(/ClinicalDocument/ArrivalMode)[1]', 'NVARCHAR(100)') AS arrival_mode,
    doc.document_xml.value('(/ClinicalDocument/ChiefComplaint)[1]', 'NVARCHAR(300)') AS chief_complaint,
    v.outcome_category
FROM visit_documents doc
JOIN tep_visits v ON doc.visit_id = v.visit_id
JOIN patients p ON v.patient_id = p.patient_id
WHERE doc.document_type = 'INCIDENT_REPORT';