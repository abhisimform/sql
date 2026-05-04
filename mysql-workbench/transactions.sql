USE test;

SELECT connection_id();

START TRANSACTION;

SELECT name
FROM CUSTOMERS
WHERE id = 8
FOR UPDATE;


SELECT name
FROM CUSTOMERS
WHERE id = 8;

UPDATE CUSTOMERS SET name = 'Sneha Iyer1' WHERE id = 8;

COMMIT;

LOCK 


SHOW ENGINE INNODB STATUS

























SELECT * FROM CUSTOMERS WHERE id = 5;

START TRANSACTION;

UPDATE CUSTOMERS 
SET city = 'Pune'
WHERE id = 5;

UPDATE CUSTOMERS 
SET referred_by_customer_id = 2
WHERE id = 5;

COMMIT;

SELECT * FROM CUSTOMERS WHERE id = 5;



SELECT * FROM CUSTOMERS WHERE id = 6;
START TRANSACTION;

UPDATE CUSTOMERS
SET city = 'Goa'
WHERE id = 6;

-- OOPS: wrong column (intentional error)
UPDATE CUSTOMERS
SET wrong_column = 'test'
WHERE id = 6;

ROLLBACK;
SELECT * FROM CUSTOMERS WHERE id = 6;



SELECT * FROM CUSTOMERS WHERE id = 8;
START TRANSACTION;

UPDATE CUSTOMERS
SET city = 'Indore'
WHERE id = 8;

SAVEPOINT before_referral;

UPDATE CUSTOMERS
SET referred_by_customer_id = 1
WHERE id = 8;

-- OOPS mistake → undo only second change
ROLLBACK TO before_referral;

COMMIT;
SELECT * FROM CUSTOMERS WHERE id = 8;