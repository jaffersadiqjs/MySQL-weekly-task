-- Enrollment count per course
SELECT e.course_id, COUNT(*) AS enroll_count
FROM enrollments e
GROUP BY e.course_id;

-- Courses with highest dropout (subquery in FROM)
SELECT sub.course_id, sub.dropout_rate
FROM (
  SELECT course_id,
         SUM(CASE WHEN status='dropped' THEN 1 ELSE 0 END)/COUNT(*) AS dropout_rate
  FROM enrollments
  GROUP BY course_id
) AS sub
ORDER BY sub.dropout_rate DESC;

-- Students not enrolled in any course
SELECT s.student_id, s.name
FROM students s
LEFT JOIN enrollments e ON e.student_id = s.student_id
WHERE e.student_id IS NULL;

-- Pass/fail mapping
SELECT student_id, course_id, grade,
       CASE WHEN grade >= 60 THEN 'Pass' ELSE 'Fail' END AS pass_fail
FROM grades;

-- Filter courses by code list
SELECT * FROM courses WHERE course_code IN ('CS101','DS201','ML301');

-- Students completed both Python and SQL (INTERSECT simulation)
SELECT s.student_id, s.name
FROM students s
JOIN enrollments e1 ON e1.student_id = s.student_id
JOIN courses c1 ON c1.course_id = e1.course_id AND c1.title='Python'
JOIN enrollments e2 ON e2.member_id = s.student_id
JOIN courses c2 ON c2.course_id = e2.course_id AND c2.title='SQL';
