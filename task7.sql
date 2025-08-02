-- Unique customer locations
SELECT DISTINCT location FROM customers;

-- High‑value orders between thresholds
SELECT * FROM orders WHERE total_amount BETWEEN 1000 AND 5000;

-- Customers who never ordered accessories
SELECT c.customer_id, c.name
FROM customers c
WHERE NOT EXISTS (
  SELECT 1 FROM orders o
  JOIN order_items oi ON oi.order_id = o.order_id
  JOIN products p ON p.product_id = oi.product_id
  WHERE o.customer_id = c.customer_id
    AND p.category = 'Accessories'
);

-- Max and Min order values
SELECT MAX(total_amount) AS max_order, MIN(total_amount) AS min_order
FROM orders;

-- Product category mapping
SELECT o.order_id, o.customer_id, p.name AS product, cat.name AS category
FROM order_items oi
JOIN orders o ON o.order_id = oi.order_id
JOIN products p ON p.product_id = oi.product_id
JOIN categories cat ON p.category_id = cat.category_id;

-- Most purchased products
SELECT p.product_id, p.name, SUM(oi.quantity) AS total_sold
FROM order_items oi
JOIN products p ON p.product_id = oi.product_id
GROUP BY p.product_id, p.name
ORDER BY total_sold DESC;

-- Customer VIP labeling
SELECT c.customer_id, c.name,
       CASE
         WHEN SUM(o.total_amount) >= 10000 THEN 'VIP'
         ELSE 'Regular'
       END AS customer_tier
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.name;
