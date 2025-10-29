-- Create database
CREATE DATABASE custChurnAnlys_db;
USE custChurnAnlys_db;

SHOW DATABASES;

-- Create orders table
CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE
);
SELECT * FROM orders;

-- Insert orders data
INSERT INTO orders (customer_id, order_date) VALUES
(1, '2025-01-01'),
(1, '2025-01-10'),
(1, '2025-02-20'),
(2, '2025-03-01'),
(2, '2025-03-15'),
(2, '2025-06-01'),
(3, '2025-05-05'),
(3, '2025-06-01'),
(3, '2025-09-01');
SELECT * FROM orders;

-- Calculate Gaps Between Orders Using LAG()
-- Lag() - to compare each order date to the previous order date.
-- DATEDIFF() - This calculates the number of days between the current order and the previous one.

SELECT customer_id, order_date,
    LAG(order_date) OVER (PARTITION BY customer_id ORDER BY order_date) AS prev_order_date,
    DATEDIFF(order_date, LAG(order_date) OVER (PARTITION BY customer_id ORDER BY order_date)) AS gap_days
FROM orders
ORDER BY customer_id, order_date;

-- Filter Customers with Long Gaps
SELECT customer_id, order_date, prev_order_date, gap_days
FROM (
    SELECT customer_id, order_date,
        LAG(order_date) OVER (PARTITION BY customer_id ORDER BY order_date) AS prev_order_date,
        DATEDIFF(order_date, LAG(order_date) OVER (PARTITION BY customer_id ORDER BY order_date)) AS gap_days
    FROM orders
) AS order_gaps
WHERE gap_days >= 30
ORDER BY customer_id, order_date;


