USE test;


SHOW COLUMNS FROM CUSTOMERS;

ALTER TABLE CUSTOMERS ADD ID1 INT;
ALTER TABLE CUSTOMERS DROP ID;

SELECT 1000 as aa
   FROM ATTENDANCE a
   WHERE a.employee_id = 1;


SELECT*
FROM EMPLOYEES e
WHERE EXISTS (
   SELECT 1
   FROM ATTENDANCE a
   WHERE a.employee_id = e.id
);

CREATE OR REPLACE VIEW public_employee_info AS
SELECT id, name, (SELECT name FROM DEPARTMENTS d WHERE d.id = e.dept_id) as department FROM EMPLOYEES e;

CREATE OR REPLACE VIEW delivered_orders AS
SELECT id, final_amount, status, created_at
FROM ORDERS
WHERE status = 'Delivered';

CREATE TABLE ATTENDANCE (
  id INT PRIMARY KEY,
  employee_id INT,
  attendance_date DATE,
  check_in TIME,
  check_out TIME,
  status VARCHAR(20),
  work_mode VARCHAR(20),
  created_at DATE,

  FOREIGN KEY (employee_id) REFERENCES EMPLOYEES(id)
);

WITH high_salary AS (
    SELECT id, name, salary
    FROM EMPLOYEES
    WHERE salary > 50000
)
SELECT * FROM delivered_orders, pending_orders, shipped_orders, high_salary;


SELECT *
FROM EMPLOYEES;

SELECT 
    employee_id,
    GROUP_CONCAT(CONCAT(attendance_date, ' - ', status, ' (', IFNULL(check_in, 'N/A'), ' to ', IFNULL(check_out, 'N/A'), ')') ORDER BY attendance_date SEPARATOR '; ') AS attendance_details
FROM 
    ATTENDANCE
GROUP BY 
    employee_id;