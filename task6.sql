-- Full orders with customer and staff info
SELECT o.order_id, c.name AS customer, s.name AS waiter, o.total_amount
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
JOIN staff s ON s.staff_id = o.waiter_id;

-- Pizza items lookup
SELECT mi.menu_item_id, mi.name, o.order_id
FROM menu_items mi
JOIN order_items oi ON oi.menu_item_id = mi.menu_item_id
JOIN orders o ON o.order_id = oi.order_id
WHERE mi.name LIKE '%Pizza%';

-- Total orders per staff
SELECT s.staff_id, s.name, COUNT(o.order_id) AS orders_count
FROM staff s
JOIN orders o ON o.waiter_id = s.staff_id
GROUP BY s.staff_id, s.name;

-- Customer categorization
SELECT c.customer_id, c.name,
       CASE
         WHEN COUNT(o.order_id) = 1 THEN 'New'
         ELSE 'Returning'
       END AS customer_type
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.name;

-- Customers who ordered more than 5 times
SELECT c.customer_id, c.name
FROM customers c
WHERE c.customer_id IN (
  SELECT customer_id FROM orders GROUP BY customer_id HAVING COUNT(*) > 5
);

-- Dine-in vs delivery
SELECT * FROM orders WHERE order_type='dine-in'
UNION ALL
SELECT * FROM orders WHERE order_type='delivery';
