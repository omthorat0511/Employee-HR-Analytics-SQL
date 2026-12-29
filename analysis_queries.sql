-- Employee HR Analytics Project
-- Employee Data Analysis Using SQL

USE hr_analytics;

-- 1. Total Number of Employees

SELECT COUNT(*) AS total_employees
FROM employees;

-- 2. Active Employees

SELECT COUNT(*) AS active_employees
FROM employees
WHERE status = 'Active';

-- 3. Resigned Employees

SELECT COUNT(*) AS resigned_employees
FROM employees
WHERE status = 'Resigned';

-- 4. Department Wise Employee Count

SELECT
    d.department_name,
    COUNT(e.employee_id) AS total_employees
FROM employees e
JOIN departments d
ON e.department_id = d.department_id
GROUP BY d.department_name;

-- 5. Average Employee Salary

SELECT AVG(monthly_salary) AS average_salary
FROM salaries;

-- 6. Highest Paid Employee

SELECT
    e.employee_name,
    s.monthly_salary
FROM employees e
JOIN salaries s
ON e.employee_id = s.employee_id
ORDER BY s.monthly_salary DESC
LIMIT 1;

-- 7. Employees Earning More Than 50000

SELECT
    e.employee_name,
    s.monthly_salary
FROM employees e
JOIN salaries s
ON e.employee_id = s.employee_id
WHERE s.monthly_salary > 50000;

-- 8. Department Wise Average Salary

SELECT
    d.department_name,
    AVG(s.monthly_salary) AS average_salary
FROM employees e
JOIN departments d
ON e.department_id = d.department_id
JOIN salaries s
ON e.employee_id = s.employee_id
GROUP BY d.department_name;

-- 9. Employee Performance Analysis

SELECT
    e.employee_name,
    p.performance_rating
FROM employees e
JOIN performance p
ON e.employee_id = p.employee_id
ORDER BY p.performance_rating DESC;

-- 10. Employee Attrition Rate

SELECT
    ROUND(
        SUM(CASE
            WHEN status = 'Resigned' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS attrition_rate
FROM employees;

-- 11. Gender Wise Employee Count

SELECT
    gender,
    COUNT(*) AS total_employees
FROM employees
GROUP BY gender;

-- 12. Employees With More Than 5 Years Experience

SELECT
    employee_name,
    experience
FROM employees
WHERE experience > 5;
