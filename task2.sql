-- Top 3 rented movies per genre (subquery)
SELECT genre, movie_id, title, rent_count FROM (
  SELECT g.genre_name AS genre, m.movie_id, m.title, COUNT(r.rental_id) AS rent_count,
         ROW_NUMBER() OVER (PARTITION BY g.genre_name ORDER BY COUNT(r.rental_id) DESC) AS rn
  FROM rentals r
  JOIN movies m ON m.movie_id = r.movie_id
  JOIN genres g ON m.genre_id = g.genre_id
  GROUP BY g.genre_name, m.movie_id, m.title
) sub WHERE rn <= 3;

-- Search movies by partial title
SELECT * FROM movies WHERE title LIKE '%Matrix%';

-- Revenue per genre
SELECT g.genre_name, SUM(r.price) AS total_revenue
FROM rentals r
JOIN movies m ON m.movie_id = r.movie_id
JOIN genres g ON g.genre_id = m.genre_id
GROUP BY g.genre_name;

-- Unreturned movies
SELECT r.rental_id, r.customer_id, r.movie_id
FROM rentals r
WHERE r.return_date IS NULL;

-- Late returns (CASE)
SELECT r.rental_id, r.customer_id, r.movie_id,
       CASE
         WHEN r.return_date > r.due_date THEN 'Late'
         ELSE 'On time'
       END AS return_status
FROM rentals r;

-- Combine rental and purchase data
SELECT r.rental_id AS transaction_id, r.customer_id, r.movie_id, r.price, 'rental' AS type
FROM rentals r
UNION ALL
SELECT p.purchase_id AS transaction_id, p.customer_id, p.movie_id, p.price, 'purchase' AS type
FROM purchases p;

-- Full customer and rental info
SELECT c.customer_id, c.name, r.rental_id, m.title, r.rental_date, r.return_date
FROM customers c
JOIN rentals r ON r.customer_id = c.customer_id
JOIN movies m ON m.movie_id = r.movie_id;
