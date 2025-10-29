-- Create database
CREATE DATABASE empRank_db;
USE empRank_db;

SHOW DATABASES;

-- Create table
CREATE TABLE employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    department VARCHAR(50),
    performance_score INT
);
SELECT * FROM employees;

-- Insert employees data
INSERT INTO employees (name, department, performance_score) VALUES
('Alice', 'Sales', 95),
('Bob', 'Sales', 90),
('Charlie', 'Sales', 95),
('David', 'HR', 88),
('Eve', 'HR', 92),
('Frank', 'HR', 88),
('Grace', 'IT', 80),
('Heidi', 'IT', 85),
('Ivan', 'IT', 85);
SELECT * FROM employees;

-- Rank Employees Within Departments
SELECT employee_id, name, department, performance_score,
    DENSE_RANK() OVER (PARTITION BY department ORDER BY performance_score DESC) AS department_rank
FROM employees
ORDER BY department, department_rank, name;
