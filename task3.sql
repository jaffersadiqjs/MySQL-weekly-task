-- Left join all patients
SELECT p.patient_id, p.name, a.appointment_id, a.appointment_date
FROM patients p
LEFT JOIN appointments a ON a.patient_id = p.patient_id
  AND a.appointment_date BETWEEN '2025-01-01' AND '2025-03-31';

-- Visits per department
SELECT d.department_id, d.name, COUNT(a.appointment_id) AS visit_count
FROM departments d
LEFT JOIN appointments a ON a.department_id = d.department_id
GROUP BY d.department_id, d.name;

-- FULL OUTER JOIN simulation via UNION of left and right
SELECT a.*, d.department_id, d.name
FROM appointments a
LEFT JOIN departments d ON a.department_id = d.department_id
UNION
SELECT NULL AS appointment_id, NULL AS patient_id, NULL AS appointment_date,
       d.department_id, d.name
FROM departments d
LEFT JOIN appointments a ON a.department_id = d.department_id
WHERE a.appointment_id IS NULL;

-- Daily appointment summary (subquery in FROM)
SELECT daily.appointment_date, daily.count_per_day
FROM (
  SELECT appointment_date, COUNT(*) AS count_per_day
  FROM appointments
  GROUP BY appointment_date
) AS daily;

-- Flag emergency vs routine
SELECT appointment_id, patient_id, department_id,
       CASE
         WHEN appointment_type = 'emergency' THEN 'Emergency'
         ELSE 'Routine'
       END AS visit_type
FROM appointments;

-- Combine regular and emergency visits
SELECT * FROM appointments WHERE appointment_type='routine'
UNION ALL
SELECT * FROM appointments WHERE appointment_type='emergency';
