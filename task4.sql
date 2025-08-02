-- List students filtered by course name
SELECT DISTINCT s.student_id, s.name
FROM students s
JOIN enrollments e ON e.student_id = s.student_id
JOIN courses c ON c.course_id = e.course_id
WHERE c.title = 'Data Science';

-- Enrolled students with scores and grades
SELECT s.student_id, s.name, e.course_id, g.score,
       CASE
         WHEN g.score >= 90 THEN 'A'
         WHEN g.score >= 80 THEN 'B'
         WHEN g.score >= 70 THEN 'C'
         ELSE 'F'
       END AS grade
FROM students s
JOIN enrollments e ON e.student_id = s.student_id
JOIN grades g ON g.enrollment_id = e.enrollment_id;

-- Average marks per course
SELECT c.course_id, c.title, AVG(g.score) AS avg_score
FROM courses c
JOIN enrollments e ON e.course_id = c.course_id
JOIN grades g ON g.enrollment_id = e.enrollment_id
GROUP BY c.course_id, c.title;

-- Courses with >50 students
SELECT course_id, COUNT(*) AS student_count
FROM enrollments
GROUP BY course_id
HAVING COUNT(*) > 50;

-- Students enrolled in specific course list
SELECT s.student_id, s.name
FROM students s
WHERE s.student_id IN (
  SELECT student_id FROM enrollments WHERE course_id IN (101, 202, 303)
);

-- Top student per course (correlated subquery)
SELECT c.course_id, c.title,
  (SELECT s.student_id
   FROM enrollments e2
   JOIN grades g2 ON g2.enrollment_id = e2.enrollment_id
   WHERE e2.course_id = c.course_id
   ORDER BY g2.score DESC
   LIMIT 1
  ) AS top_student_id
FROM courses c;
