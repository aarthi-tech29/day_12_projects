-- Create database
CREATE DATABASE custPurcHist_db;
USE custPurcHist_db;

SHOW DATABASES;

-- Create table
CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE
);
SELECT * FROM orders;

-- Insert table
INSERT INTO orders (customer_id, order_date) VALUES
(1, '2025-01-01'),
(1, '2025-01-10'),
(1, '2025-02-05'),
(2, '2025-03-01'),
(2, '2025-03-15'),
(2, '2025-04-01'),
(3, '2025-05-05'),
(3, '2025-06-01');
SELECT * FROM orders;

--  Finding the most recent order(last order) date for each customer (without GROUP BY) 

SELECT customer_id, order_date,
    MAX(order_date) OVER (PARTITION BY customer_id) AS last_order_date
FROM orders;

-- Find the Difference Between First Two Orders in days
-- Lag() - to compare each order date to the previous order date.
-- DATEDIFF() - This calculates the number of days between the current order and the previous one.
-- 2025-01-10 − 2025-01-01 = 9 days
-- cannot nest a window function inside another window function -ROW_NUMBER() inside the LAG() or WHERE clause fails

SELECT customer_id, order_date,
    LAG(order_date) OVER (PARTITION BY customer_id ORDER BY rn) AS prev_order_date,
    DATEDIFF(order_date, LAG(order_date) OVER (PARTITION BY customer_id ORDER BY rn)) AS days_between
FROM (
    SELECT customer_id, order_date,
        ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY order_date) AS rn
    FROM orders
) AS numbered_orders
WHERE rn <= 2
ORDER BY customer_id, order_date;


-- SELECT customer_id, order_date,
--    LAG(order_date) OVER (PARTITION BY customer_id ORDER BY order_date) AS prev_order_date,
--    DATEDIFF(order_date, LAG(order_date) OVER (PARTITION BY customer_id ORDER BY order_date)) AS days_between
-- FROM orders;


