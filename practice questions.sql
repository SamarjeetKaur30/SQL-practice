CREATE DATABASE practice;
USE practice;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(50),
    grade CHAR(1),
    marks INT
);

INSERT INTO students VALUES
(1, 'Alice', 'A', 90),
(2, 'Bob', 'B', 75),
(3, 'Charlie', 'A', 88),
(4, 'Daisy', 'C', 60),
(5, 'Ethan', 'B', 77),
(6, 'Fiona', 'D', 35),
(7, 'George', 'A', 91);

SELECT full_name, marks 
FROM students
WHERE marks > 80;

SELECT student_id, full_name, grade
FROM students
WHERE grade = 'A';

SELECT full_name
FROM students
WHERE full_name LIKE 'A%';

SELECT COUNT(*), MAX(marks), MIN(marks)
FROM students;

SELECT grade, COUNT(full_name)
FROM students
GROUP BY grade;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    department_id INT,
    salary INT,
    manager_id INT
);

INSERT INTO employees VALUES
(101, 'Adam', 1, 50000, NULL),
(102, 'Bella', 1, 45000, 101),
(103, 'Chris', 2, 60000, NULL),
(104, 'Dana', 2, 47000, 103),
(105, 'Eva', 3, 52000, NULL),
(106, 'Frank', 3, 50000, 105);

SELECT * 
FROM employees
WHERE salary > 50000;

SELECT *
FROM employees
WHERE manager_id IS NULL;

SELECT employee_name, MAX(salary) AS max_salary
FROM employees
GROUP BY employee_name
ORDER BY max_salary DESC
LIMIT 3;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);

INSERT INTO departments VALUES
(1, 'HR'),
(2, 'Engineering'),
(3, 'Finance');

SELECT department_name
FROM departments
ORDER BY department_name ASC;

SELECT department_name, COUNT(employee_name)
FROM employees
JOIN departments
ON employees.department_id = departments.department_id
GROUP BY department_name; 

SELECT employee_name, department_name
FROM employees
JOIN departments
ON employees.department_id = departments.department_id; 






