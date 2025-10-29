-- Create database
CREATE DATABASE salesPerfReg_db;

USE salesPerfReg_db;

SHOW DATABASES;

-- create sales table
CREATE TABLE sales (
    id INT PRIMARY KEY AUTO_INCREMENT,
    region VARCHAR(50),
    amount DECIMAL(10,2)
);
SELECT * FROM sales;

-- Insert sales data
INSERT INTO sales (region, amount) VALUES
('North', 2000.00),
('North', 1500.00),
('South', 1800.00),
('South', 1700.00),
('East', 2000.00),
('East', 1500.00),
('West', 1000.00),
('West', 900.00);
SELECT * FROM sales;

-- Aggregation – Find the total sales per region
SELECT region, SUM(amount) AS total_sales
FROM sales
GROUP BY region;

-- Apply a window function to rank the regions by their total sales - without CTE - common table expression
SELECT region, total_sales,
       RANK() OVER (ORDER BY total_sales DESC) AS rank_sales, -- if its same it will skip the num
       DENSE_RANK() OVER (ORDER BY total_sales DESC) AS dense_rank_sales, -- no skip
       ROW_NUMBER() OVER (ORDER BY total_sales DESC) AS row_num  -- unique nums
FROM (
    SELECT region, SUM(amount) AS total_sales
    FROM sales
    GROUP BY region
) AS regional_sales;

-- with CTE
-- bcoz of CTE its reusable, readable and cleaner code
WITH regional_sales AS (
    SELECT region, SUM(amount) AS total_sales
    FROM sales
    GROUP BY region
)
SELECT region, total_sales,
       RANK() OVER (ORDER BY total_sales DESC) AS sales_rank
FROM regional_sales;


