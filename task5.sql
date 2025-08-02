-- Self join for manager comparisons
SELECT e.employee_id, e.name AS employee, m.employee_id AS manager_id, m.name AS manager
FROM employees e
LEFT JOIN employees m ON e.manager_id = m.employee_id;

-- Average score per department
SELECT d.department_id, d.name, AVG(r.score) AS avg_score
FROM reviews r
JOIN employees e ON r.employee_id = e.employee_id
JOIN departments d ON e.department_id = d.department_id
WHERE r.review_date IS NOT NULL
GROUP BY d.department_id, d.name;

-- Rating conversion
SELECT employee_id, review_id, score,
       CASE
         WHEN score >= 90 THEN 'Excellent'
         WHEN score >= 75 THEN 'Good'
         ELSE 'Average'
       END AS rating
FROM reviews
WHERE review_date IS NOT NULL;

-- Latest review per employee (subquery in SELECT)
SELECT e.employee_id, e.name,
       (SELECT r2.score FROM reviews r2
        WHERE r2.employee_id = e.employee_id
        ORDER BY r2.review_date DESC LIMIT 1
       ) AS latest_score
FROM employees e;

-- Sort by score and department
SELECT e.employee_id, e.name, d.name AS department, r.score
FROM reviews r
JOIN employees e ON e.employee_id = r.employee_id
JOIN departments d ON e.department_id = d.department_id
WHERE r.review_date IS NOT NULL
ORDER BY r.score DESC, d.name;
