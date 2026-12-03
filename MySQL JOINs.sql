
CREATE DATABASE IF NOT EXISTS join_practice;

USE join_practice;

-- STEP 1: DROP EXISTING TABLES

DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;


-- STEP 2: CREATE DEPARTMENTS TABLE

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50),
    location VARCHAR(50)
);


-- STEP 3: CREATE EMPLOYEES TABLE

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    department_id INT,
    salary DECIMAL(10,2),
    manager_id INT,

    FOREIGN KEY (department_id)
    REFERENCES departments(department_id),

    FOREIGN KEY (manager_id)
    REFERENCES employees(employee_id)
);


-- STEP 4: INSERT DEPARTMENT DATA

INSERT INTO departments
(department_id, department_name, location)
VALUES
(10, 'IT', 'Noida'),
(20, 'HR', 'Delhi'),
(30, 'Sales', 'Noida'),
(40, 'Finance', 'Delhi'),
(50, 'Marketing', 'Gurugram');


-- STEP 5: INSERT EMPLOYEE DATA

INSERT INTO employees
(employee_id, employee_name, department_id, salary, manager_id)
VALUES
(101, 'Amit', 10, 65000, NULL),
(102, 'Neha', 10, 50000, 101),
(103, 'Ravi', 20, 45000, NULL),
(104, 'Priya', 20, 55000, 103),
(105, 'Karan', 30, 40000, NULL),
(106, 'Simran', NULL, 35000, 101),
(107, 'Anjali', 10, 65000, 101),
(108, 'Vikram', NULL, 42000, NULL);


-- ============================================
-- VERIFY DATA
-- ============================================

SELECT * FROM departments;
SELECT * FROM employees;


-- ============================================
-- Q1. INNER JOIN
-- Employees who belong to a department
-- ============================================

SELECT
    e.employee_name,
    d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id;


-- ============================================
-- Q2. LEFT JOIN
-- Every employee including employees without department
-- ============================================

SELECT
    e.employee_name,
    d.department_name
FROM employees e
LEFT JOIN departments d
ON e.department_id = d.department_id;


-- ============================================
-- Q3. Every department including empty departments
-- ============================================

SELECT
    d.department_name,
    e.employee_name
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id;



-- Q4. Employees without department

SELECT *
FROM employees
WHERE department_id IS NULL;


-- Q5. Departments without employees--

SELECT
    d.department_id,
    d.department_name
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
WHERE e.employee_id IS NULL;



-- Q6. Employees working in Noida

SELECT
    e.employee_name,
    d.department_name,
    d.location
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id
WHERE d.location = 'Noida';



-- Q7. IT employees earning more than 55000


SELECT
    e.employee_name,
    e.salary,
    d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id
WHERE d.department_name = 'IT'
AND e.salary > 55000;


-- Q8. Employee salary highest first


SELECT
    e.employee_name,
    d.department_name,
    e.salary
FROM employees e
LEFT JOIN departments d
ON e.department_id = d.department_id
ORDER BY e.salary DESC;



-- Q9. CROSS JOIN


SELECT
    e.employee_name,
    d.department_name
FROM employees e
CROSS JOIN departments d;



-- Q10. FULL OUTER JOIN SIMULATION


SELECT
    e.employee_id,
    e.employee_name,
    d.department_id,
    d.department_name
FROM employees e
LEFT JOIN departments d
ON e.department_id = d.department_id

UNION ALL

SELECT
    e.employee_id,
    e.employee_name,
    d.department_id,
    d.department_name
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
WHERE e.employee_id IS NULL;



-- Q11. Count employees in each department


SELECT
    d.department_name,
    COUNT(e.employee_id) AS total_employees
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
GROUP BY
    d.department_id,
    d.department_name;



-- Q12. Total salary expense in each department


SELECT
    d.department_name,
    COALESCE(SUM(e.salary), 0) AS total_salary
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
GROUP BY
    d.department_id,
    d.department_name;



-- Q13. Departments with at least two employees


SELECT
    d.department_name,
    COUNT(e.employee_id) AS total_employees
FROM departments d
INNER JOIN employees e
ON d.department_id = e.department_id
GROUP BY
    d.department_id,
    d.department_name
HAVING COUNT(e.employee_id) >= 2;



-- Q14. Average salary of each department


SELECT
    d.department_name,
    AVG(e.salary) AS average_salary
FROM departments d
INNER JOIN employees e
ON d.department_id = e.department_id
GROUP BY
    d.department_id,
    d.department_name;


-- Q15. Highest-paid employee in each department


SELECT
    d.department_name,
    e.employee_name,
    e.salary
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id
WHERE e.salary = (
    SELECT MAX(e2.salary)
    FROM employees e2
    WHERE e2.department_id = e.department_id
);



-- Q16. Employees earning more than department average


SELECT
    e.employee_name,
    d.department_name,
    e.salary
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id
WHERE e.salary > (
    SELECT AVG(e2.salary)
    FROM employees e2
    WHERE e2.department_id = e.department_id
);


-- Q17. Employee and manager names

SELECT
    e.employee_name AS employee,
    m.employee_name AS manager
FROM employees e
LEFT JOIN employees m
ON e.manager_id = m.employee_id;


-- Q18. Employee pairs in same department


SELECT
    e1.employee_name AS employee_1,
    e2.employee_name AS employee_2,
    e1.department_id
FROM employees e1
INNER JOIN employees e2
ON e1.department_id = e2.department_id
AND e1.employee_id < e2.employee_id;


-- Q19. All departments and employees earning over 50000

SELECT
    d.department_name,
    e.employee_name,
    e.salary
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
AND e.salary > 50000;


-- Q20. Managers having at least two direct reports

SELECT
    m.employee_id AS manager_id,
    m.employee_name AS manager_name,
    COUNT(e.employee_id) AS total_reports
FROM employees e
INNER JOIN employees m
ON e.manager_id = m.employee_id
GROUP BY
    m.employee_id,
    m.employee_name
HAVING COUNT(e.employee_id) >= 2;


