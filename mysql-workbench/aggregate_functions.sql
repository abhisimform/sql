USE test;

select *, length(name) as name_length from users where length(name) != 100;

DESC customers

-- gives each row number by their partition type
SELECT name, dept_id, salary,
       RANK() OVER (PARTITION BY dept_id) AS rn
FROM employees
ORDER BY dept_id, rn

SELECT 
    id,
    name,
    (SELECT name 
     FROM departments d 
     WHERE d.id = e.dept_id) AS dept_name,
    salary
FROM employees e;

WITH DeptMapping AS (
SELECT 1 AS dept_id, 
'HR' AS dept_name
UNION ALL SELECT 2, 'IT'
UNION ALL SELECT 3, 'SALES'

)
SELECT 
    e.id, 
    e.name, 
    d.dept_name, 
    e.salary
FROM employees e
LEFT JOIN DeptMapping d ON e.dept_id = d.dept_id;
 

SELECT 
  name,
  dept_id,
  salary,
  AVG(salary) OVER (PARTITION BY dept_id) AS dept_avg
FROM employees
WHERE salary > dept_avg;

SELECT name, UPPER(name) AS upper_name, LOWER(name) AS lower_name
FROM employees;

SELECT name, LENGTH(name) AS len
FROM employees;

SELECT CONCAT(name, ' works in ', dept_id) AS sentence FROM employees;

SELECT name, SUBSTRING(name, 1, 2) AS short_name
FROM employees;

SELECT total_amount ,
       CEIL(total_amount / 7.0) AS ceil_val,
       FLOOR(total_amount  / 7.0) AS floor_val
FROM orders;

SELECT ABS(-45);

SELECT CURRENT_DATE;
SET @c_date = CURRENT_DATE;

-- Postgres
SELECT name, EXTRACT(YEAR FROM hire_date) AS hire_year
FROM employees;

-- MySQL
SELECT name, YEAR(hire_date) AS hire_year
FROM employees;


-- Postgres
SELECT order_id, @c_date - order_date AS days_passed
FROM orders;

-- MySQL
SELECT order_id, DATEDIFF(@c_date, order_date) AS days_passed
FROM orders;


SELECT name, salary, salary * 1.1 AS increased_salary
FROM employees;

SELECT COUNT(*) FROM employees;
SELECT AVG(salary) FROM employees;
SELECT SUM(salary) FROM employees;


SELECT MIN(salary) AS lowest_salary,
       MAX(salary) AS highest_salary
FROM employees;

SELECT dept_id, AVG(salary) AS avg_salary
FROM employees
GROUP BY dept_id;