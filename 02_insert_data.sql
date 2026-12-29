-- Employee HR Analytics Project
-- Insert Sample Data

USE hr_analytics;

-- 1. Insert Departments

INSERT INTO departments VALUES
(1, 'IT'),
(2, 'HR'),
(3, 'Finance'),
(4, 'Marketing'),
(5, 'Sales');

-- 2. Insert Employees

INSERT INTO employees VALUES
(101, 'Rahul', 'Male', 25, 1, 'Developer', '2022-01-10', 3, 'Active'),
(102, 'Priya', 'Female', 28, 2, 'HR Manager', '2020-05-15', 6, 'Active'),
(103, 'Amit', 'Male', 32, 3, 'Accountant', '2019-03-12', 8, 'Active'),
(104, 'Sneha', 'Female', 24, 4, 'Analyst', '2023-07-20', 2, 'Active'),
(105, 'Karan', 'Male', 30, 5, 'Sales Executive', '2021-09-05', 5, 'Resigned'),
(106, 'Neha', 'Female', 27, 1, 'Developer', '2021-11-18', 5, 'Active'),
(107, 'Vikas', 'Male', 35, 3, 'Finance Manager', '2018-06-22', 10, 'Active'),
(108, 'Pooja', 'Female', 29, 5, 'Sales Manager', '2020-02-14', 7, 'Resigned');

-- 3. Insert Salary Details

INSERT INTO salaries VALUES
(101, 45000, 5000),
(102, 65000, 8000),
(103, 50000, 6000),
(104, 35000, 3000),
(105, 40000, 4000),
(106, 48000, 5000),
(107, 75000, 10000),
(108, 60000, 7000);

-- 4. Insert Performance Details

INSERT INTO performance VALUES
(101, 4.2),
(102, 4.5),
(103, 3.8),
(104, 4.0),
(105, 3.2),
(106, 4.4),
(107, 4.7),
(108, 3.5);

-- Check Employee Data

SELECT * FROM employees;
SELECT * FROM departments;
SELECT * FROM salaries;
SELECT * FROM performance;
