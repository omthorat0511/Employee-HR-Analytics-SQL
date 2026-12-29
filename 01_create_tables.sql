-- Employee HR Analytics Project
-- Database: MySQL

CREATE DATABASE hr_analytics;

USE hr_analytics;

-- 1. Departments Table
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);

-- 2. Employees Table
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    gender VARCHAR(10),
    age INT,
    department_id INT,
    job_role VARCHAR(50),
    hire_date DATE,
    experience INT,
    status VARCHAR(20),
    FOREIGN KEY (department_id)
    REFERENCES departments(department_id)
);

-- 3. Salaries Table
CREATE TABLE salaries (
    employee_id INT PRIMARY KEY,
    monthly_salary DECIMAL(10,2),
    bonus DECIMAL(10,2),
    FOREIGN KEY (employee_id)
    REFERENCES employees(employee_id)
);

-- 4. Performance Table
CREATE TABLE performance (
    employee_id INT PRIMARY KEY,
    performance_rating DECIMAL(3,1),
    FOREIGN KEY (employee_id)
    REFERENCES employees(employee_id)
);

-- Check Tables
SHOW TABLES;
