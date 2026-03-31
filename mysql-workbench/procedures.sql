USE test;

-- =============================================================================
-- ========================= ALL TYPES OF PROCEDURES ===========================
-- =============================================================================
DROP PROCEDURE IF EXISTS get_city_in;

DELIMITER $$

CREATE PROCEDURE get_city_in(IN Param1 VARCHAR(50))
BEGIN
    SELECT *
    FROM EMPLOYEES
    WHERE city = Param1;
END$$

DELIMITER ;

-- Set the input value for the city
SET @city = 'Ahmedabad';
SELECT @city;

-- Call the stored procedure with the input value
CALL get_city_in(@city);
-- =============================================================================
DROP PROCEDURE IF EXISTS get_city_out;

DELIMITER $$

CREATE PROCEDURE get_city_out(IN Param1 VARCHAR(50), OUT Param2 VARCHAR(50))
BEGIN
    SELECT name INTO Param2 
    FROM EMPLOYEES 
    WHERE age = 28 LIMIT 1;
END$$

DELIMITER ;

-- Set the input and output variable
SET @city = 'Ahmedabad';
SET @test = '';
SELECT @city;

-- Call the procedure
CALL get_city_out(@city, @test);

-- The output variable will now hold the result
SELECT @test;
-- =============================================================================
DROP PROCEDURE IF EXISTS get_city_inout;

DELIMITER $$

CREATE PROCEDURE get_city_inout(INOUT Param1 VARCHAR(50))
BEGIN
    -- Query to find employee by city (optional)
    SELECT *
    FROM EMPLOYEES
    WHERE city = Param1;
    
    -- Modify the INOUT parameter (it will update the variable passed)
    SET Param1 = 'Abc';
END$$

DELIMITER ;

-- Set the input value for the city
SET @city = 'Ahmedabad';
SELECT @city;

-- Call the stored procedure
CALL get_city_inout(@city);

-- The INOUT parameter will be modified, so @city will be 'Abc' after the call
SELECT @city;
-- =============================================================================
DROP PROCEDURE IF EXISTS get_city_inout_mixed;

DELIMITER $$

CREATE PROCEDURE get_city_inout_mixed(IN Param1 VARCHAR(50), OUT Param2 VARCHAR(50))
BEGIN
    -- Select a name from EMPLOYEES where the city matches
    SELECT name INTO Param2 
    FROM EMPLOYEES 
    WHERE city = Param1 LIMIT 1;
    
    -- Set the OUT parameter to a string indicating success
    SET Param2 = CONCAT('Found: ', Param2);
END$$

DELIMITER ;

-- Set input and output variable
SET @city = 'Ahmedabad';
SET @result = '';
SELECT @city;

-- Call the procedure
CALL get_city_inout_mixed(@city, @result);

-- The result will be the name prefixed by "Found: "
SELECT @result;
-- =============================================================================
DROP PROCEDURE IF EXISTS get_city_all_types;

DELIMITER $$

CREATE PROCEDURE get_city_all_types(IN Param1 VARCHAR(50), OUT Param2 VARCHAR(50), INOUT Param3 VARCHAR(50))
BEGIN
    -- Find the employee based on the city (IN parameter)
    SELECT name INTO Param2
    FROM EMPLOYEES 
    WHERE city = Param1 LIMIT 1;
    
    -- Modify the INOUT parameter value
    SET Param3 = CONCAT('Updated: ', Param3);
    
    -- Output message for completion
    SELECT 'Procedure Completed';
END$$

DELIMITER ;

-- Set input, output, and INOUT variables
SET @city = 'Ahmedabad';
SET @output = '';
SET @inout = 'Initial Value';
SELECT @city;

-- Call the procedure
CALL get_city_all_types(@city, @output, @inout);

-- Check the output and INOUT parameter results
SELECT @output;  -- Output should show the employee name
SELECT @inout;   -- INOUT will be modified to show the updated value
-- =============================================================================







SHOW TABLES;
SHOW FULL TABLES;

SHOW PROCEDURE STATUS;
SHOW PROCEDURE STATUS WHERE Db = 'test';

-- Show trigger
SHOW TRIGGERS FROM test;

SHOW TABLES -- List all tables in the current database.
SHOW FULL TABLES -- Show tables and their types (Table or View).
SHOW COLUMNS FROM EMPLOYEES -- List columns of a specific table.
SHOW CREATE TABLE -- Show the CREATE TABLE statement.

SHOW PROCEDURE STATUS -- List all stored procedures.
SHOW PROCEDURE STATUS WHERE Db = 'test' -- List all stored procedures in db

SHOW FUNCTION STATUS -- List all stored functions.

SHOW TRIGGERS -- List all triggers.

SHOW VARIABLES -- Show server variables and their values.
SHOW VARIABLES LIKE 'v%';

SHOW STATUS -- Display status variables for the server.

SHOW GRANTS FOR 'username' -- Show user privileges.

SHOW PROCESSLIST -- View active connections to the server.

SHOW MASTER STATUS -- Show the master replication status.
SHOW SLAVE STATUS -- Show the slave replication status.

















--  ==========================================================================================================================================================
--  Get All Orders for a User
DELIMITER $$

CREATE PROCEDURE get_user_orders(IN ParamUserID INT)
BEGIN
    SELECT o.order_id, o.order_date, oi.product_id, p.product_name, oi.quantity, p.price, (oi.quantity * p.price) AS total_price
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN products p ON oi.product_id = p.product_id
    WHERE o.user_id = ParamUserID;
END$$

DELIMITER ;

CALL get_user_orders(1);

-- Update Product Stock After an Order
DELIMITER $$

CREATE PROCEDURE update_product_stock(IN ParamOrderID INT)
BEGIN
    DECLARE productID INT;
    DECLARE quantity INT;
    
    -- Cursor to loop through each order item for the given order
    DECLARE order_cursor CURSOR FOR
        SELECT product_id, quantity
        FROM order_items
        WHERE order_id = ParamOrderID;
        
    -- Open the cursor
    OPEN order_cursor;
    
    -- Loop through each product in the order
    FETCH order_cursor INTO productID, quantity;
    
    -- Update stock for each product
    WHILE (ROW_COUNT() > 0) DO
        UPDATE products
        SET stock = stock - quantity
        WHERE product_id = productID;
        
        -- Fetch next item from cursor
        FETCH order_cursor INTO productID, quantity;
    END WHILE;
    
    -- Close the cursor
    CLOSE order_cursor;
END$$

DELIMITER ;

CALL update_product_stock(1);

-- ==========================================================================================================================================================
-- Get Products Based on Stock Availability
DELIMITER $$

CREATE PROCEDURE get_low_stock_products(IN ParamStockLimit INT)
BEGIN
    SELECT product_name, stock
    FROM products
    WHERE stock <= ParamStockLimit
    ORDER BY stock ASC;
END$$

DELIMITER ;

CALL get_low_stock_products(10);

-- ==========================================================================================================================================================
-- Get Total Revenue from an Order

DELIMITER $$

CREATE PROCEDURE get_order_revenue(IN ParamOrderID INT)
BEGIN
    SELECT o.order_id, SUM(oi.quantity * p.price) AS total_revenue
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN products p ON oi.product_id = p.product_id
    WHERE o.order_id = ParamOrderID
    GROUP BY o.order_id;
END$$

DELIMITER ;

CALL get_order_revenue(1);

-- ==========================================================================================================================================================
-- Get Users Who Have Not Ordered Anything

DELIMITER $$

CREATE PROCEDURE get_users_with_no_orders()
BEGIN
    SELECT u.user_id, u.name, u.email, u.city
    FROM users u
    LEFT JOIN orders o ON u.user_id = o.user_id
    WHERE o.order_id IS NULL;
END$$

DELIMITER ;

CALL get_users_with_no_orders();
