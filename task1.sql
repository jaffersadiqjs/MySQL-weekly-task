-- Create tables
CREATE TABLE authors (author_id INT PRIMARY KEY, name VARCHAR(255));
CREATE TABLE books (
  book_id INT PRIMARY KEY, title VARCHAR(255),
  genre VARCHAR(50), author_id INT,
  FOREIGN KEY (author_id) REFERENCES authors(author_id)
);
CREATE TABLE customers (customer_id INT PRIMARY KEY, name VARCHAR(255));
CREATE TABLE orders (
  order_id INT PRIMARY KEY, customer_id INT,
  order_date DATE, total_amount DECIMAL(10,2)
);
CREATE TABLE order_items (
  order_item_id INT PRIMARY KEY, order_id INT,
  book_id INT, quantity INT, price DECIMAL(10,2)
);

-- Retrieve books filtered by genre, joined with author
SELECT DISTINCT b.book_id, b.title, a.name AS author
FROM books b
JOIN authors a ON b.author_id = a.author_id
WHERE b.genre = 'Fiction';

-- Total and average sales per author
SELECT a.author_id, a.name,
       SUM(oi.quantity * oi.price) AS total_sales,
       AVG(oi.quantity * oi.price) AS avg_sales
FROM authors a
JOIN books b ON b.author_id = a.author_id
JOIN order_items oi ON oi.book_id = b.book_id
JOIN orders o ON o.order_id = oi.order_id
GROUP BY a.author_id, a.name;

-- Books never sold (subquery in WHERE)
SELECT b.book_id, b.title
FROM books b
WHERE NOT EXISTS (
  SELECT 1 FROM order_items oi WHERE oi.book_id = b.book_id
);

-- Sales performance classification
SELECT b.book_id, b.title,
       SUM(oi.quantity * oi.price) AS revenue,
       CASE
         WHEN SUM(oi.quantity * oi.price) < 1000 THEN 'Low'
         WHEN SUM(oi.quantity * oi.price) BETWEEN 1000 AND 5000 THEN 'Medium'
         ELSE 'High'
       END AS performance
FROM books b
LEFT JOIN order_items oi ON oi.book_id = b.book_id
GROUP BY b.book_id, b.title
ORDER BY revenue DESC, b.title;

-- Physical vs eBook sales union
SELECT oi.order_id, oi.book_id, oi.quantity, oi.price, 'physical' AS format
FROM order_items oi
JOIN books b ON b.book_id = oi.book_id
-- assume physical flag
WHERE b.format = 'physical'
UNION ALL
SELECT oi.order_id, oi.book_id, oi.quantity, oi.price, 'ebook'
FROM order_items oi
JOIN books b ON b.book_id = oi.book_id
WHERE b.format = 'ebook';
