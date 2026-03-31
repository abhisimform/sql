SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS ROLE_PERMISSIONS;
DROP TABLE IF EXISTS PERMISSIONS;
DROP TABLE IF EXISTS INVOICES;
DROP TABLE IF EXISTS REVIEWS;
DROP TABLE IF EXISTS RETURNS;
DROP TABLE IF EXISTS SHIPMENTS;
DROP TABLE IF EXISTS PAYMENTS;
DROP TABLE IF EXISTS ORDER_ITEMS;
DROP TABLE IF EXISTS ORDERS;
DROP TABLE IF EXISTS COUPONS;
DROP TABLE IF EXISTS INVENTORY;
DROP TABLE IF EXISTS PRODUCTS;
DROP TABLE IF EXISTS WAREHOUSES;
DROP TABLE IF EXISTS SUPPLIERS;
DROP TABLE IF EXISTS CATEGORIES;
DROP TABLE IF EXISTS CUSTOMER_ADDRESSES;
DROP TABLE IF EXISTS CUSTOMERS;
DROP TABLE IF EXISTS EMPLOYEE_PROJECTS;
DROP TABLE IF EXISTS PROJECTS;
DROP TABLE IF EXISTS LEAVES;
DROP TABLE IF EXISTS ATTENDANCE;
DROP TABLE IF EXISTS EMPLOYEE_DETAILS;
DROP TABLE IF EXISTS EMPLOYEES;
DROP TABLE IF EXISTS ROLES;
DROP TABLE IF EXISTS DEPARTMENTS;

SET FOREIGN_KEY_CHECKS = 1;

-- ====================================================================================

CREATE TABLE DEPARTMENTS (
  id INT PRIMARY KEY,
  name VARCHAR(100),
  location VARCHAR(100),
  budget DECIMAL(12,2),
  created_at DATE
);

CREATE TABLE ROLES (
  id INT PRIMARY KEY,
  name VARCHAR(100),
  level VARCHAR(10),
  base_salary DECIMAL(10,2),
  created_at DATE
);

CREATE TABLE EMPLOYEES (
  id INT PRIMARY KEY,
  name VARCHAR(100),
  age INT,
  gender VARCHAR(10),
  city VARCHAR(100),
  salary DECIMAL(10,2),
  email VARCHAR(100),
  phone VARCHAR(20),
  dept_id INT,
  role_id INT,
  manager_id INT,
  hire_date DATE,
  status VARCHAR(20),
  created_at DATE,

  FOREIGN KEY (dept_id) REFERENCES DEPARTMENTS(id),
  FOREIGN KEY (role_id) REFERENCES ROLES(id),
  FOREIGN KEY (manager_id) REFERENCES EMPLOYEES(id)
);

CREATE TABLE EMPLOYEE_DETAILS (
  id INT PRIMARY KEY,
  employee_id INT UNIQUE,
  pan_no VARCHAR(20),
  aadhaar_last4 VARCHAR(4),
  marital_status VARCHAR(20),
  blood_group VARCHAR(5),
  emergency_contact VARCHAR(20),
  created_at DATE,

  FOREIGN KEY (employee_id) REFERENCES EMPLOYEES(id)
);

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

CREATE TABLE LEAVES (
  id INT PRIMARY KEY,
  employee_id INT,
  leave_type VARCHAR(50),
  start_date DATE,
  end_date DATE,
  total_days INT,
  status VARCHAR(20),
  applied_at DATE,

  FOREIGN KEY (employee_id) REFERENCES EMPLOYEES(id)
);

CREATE TABLE PROJECTS (
  id INT PRIMARY KEY,
  name VARCHAR(100),
  dept_id INT,
  start_date DATE,
  end_date DATE,
  budget DECIMAL(12,2),
  status VARCHAR(20),
  created_at DATE,

  FOREIGN KEY (dept_id) REFERENCES DEPARTMENTS(id)
);

CREATE TABLE EMPLOYEE_PROJECTS (
  id INT PRIMARY KEY,
  employee_id INT,
  project_id INT,
  role VARCHAR(50),
  hours_allocated INT,
  assigned_at DATE,

  FOREIGN KEY (employee_id) REFERENCES EMPLOYEES(id),
  FOREIGN KEY (project_id) REFERENCES PROJECTS(id)
);

CREATE TABLE CUSTOMERS (
  id INT PRIMARY KEY,
  name VARCHAR(100),
  email VARCHAR(100),
  phone VARCHAR(20),
  city VARCHAR(100),
  gender VARCHAR(10),
  created_at DATE,
  referred_by_customer_id INT,

  FOREIGN KEY (referred_by_customer_id) REFERENCES CUSTOMERS(id)
);

CREATE TABLE CUSTOMER_ADDRESSES (
  id INT PRIMARY KEY,
  customer_id INT,
  type VARCHAR(20),
  line1 VARCHAR(200),
  city VARCHAR(100),
  state VARCHAR(100),
  pincode VARCHAR(10),
  created_at DATE,

  FOREIGN KEY (customer_id) REFERENCES CUSTOMERS(id)
);

CREATE TABLE CATEGORIES (
  id INT PRIMARY KEY,
  name VARCHAR(100),
  parent_category_id INT,
  created_at DATE,

  FOREIGN KEY (parent_category_id) REFERENCES CATEGORIES(id)
);

CREATE TABLE SUPPLIERS (
  id INT PRIMARY KEY,
  name VARCHAR(100),
  city VARCHAR(100),
  contact_email VARCHAR(100),
  joined_at DATE,
  rating DECIMAL(2,1)
);

CREATE TABLE WAREHOUSES (
  id INT PRIMARY KEY,
  name VARCHAR(100),
  city VARCHAR(100),
  capacity INT,
  created_at DATE
);

CREATE TABLE PRODUCTS (
  id INT PRIMARY KEY,
  name VARCHAR(100),
  sku VARCHAR(50),
  price DECIMAL(10,2),
  cost_price DECIMAL(10,2),
  stock INT,
  category_id INT,
  supplier_id INT,
  launch_date DATE,
  created_at DATE,
  status VARCHAR(20),

  FOREIGN KEY (category_id) REFERENCES CATEGORIES(id),
  FOREIGN KEY (supplier_id) REFERENCES SUPPLIERS(id)
);

CREATE TABLE INVENTORY (
  id INT PRIMARY KEY,
  product_id INT,
  warehouse_id INT,
  quantity INT,
  last_restocked_at DATE,

  FOREIGN KEY (product_id) REFERENCES PRODUCTS(id),
  FOREIGN KEY (warehouse_id) REFERENCES WAREHOUSES(id)
);

CREATE TABLE COUPONS (
  id INT PRIMARY KEY,
  code VARCHAR(50),
  discount_type VARCHAR(20),
  discount_value DECIMAL(10,2),
  min_order_amount DECIMAL(10,2),
  valid_from DATE,
  valid_to DATE,
  status VARCHAR(20),
  created_at DATE
);  

CREATE TABLE ORDERS (
  id INT PRIMARY KEY,
  customer_id INT,
  shipping_address_id INT,
  coupon_id INT,
  order_date DATE,
  status VARCHAR(20),
  total_amount DECIMAL(12,2),
  discount_amount DECIMAL(12,2),
  final_amount DECIMAL(12,2),
  created_at DATE,

  FOREIGN KEY (customer_id) REFERENCES CUSTOMERS(id),
  FOREIGN KEY (shipping_address_id) REFERENCES CUSTOMER_ADDRESSES(id),
  FOREIGN KEY (coupon_id) REFERENCES COUPONS(id)
);

CREATE TABLE ORDER_ITEMS (
  id INT PRIMARY KEY,
  order_id INT,
  product_id INT,
  quantity INT,
  unit_price DECIMAL(10,2),
  total_price DECIMAL(12,2),
  created_at DATE,

  FOREIGN KEY (order_id) REFERENCES ORDERS(id),
  FOREIGN KEY (product_id) REFERENCES PRODUCTS(id)
);

CREATE TABLE PAYMENTS (
  id INT PRIMARY KEY,
  order_id INT,
  amount DECIMAL(12,2),
  method VARCHAR(50),
  status VARCHAR(20),
  payment_date DATE,
  transaction_ref VARCHAR(100),
  created_at DATE,

  FOREIGN KEY (order_id) REFERENCES ORDERS(id)
);

CREATE TABLE SHIPMENTS (
  id INT PRIMARY KEY,
  order_id INT UNIQUE,
  warehouse_id INT,
  courier VARCHAR(50),
  tracking_no VARCHAR(50),
  shipped_date DATE,
  expected_delivery_date DATE,
  delivered_date DATE,
  shipping_cost DECIMAL(10,2),
  status VARCHAR(20),
  created_at DATE,

  FOREIGN KEY (order_id) REFERENCES ORDERS(id),
  FOREIGN KEY (warehouse_id) REFERENCES WAREHOUSES(id)
);

CREATE TABLE RETURNS (
  id INT PRIMARY KEY,
  order_item_id INT UNIQUE,
  reason TEXT,
  return_date DATE,
  refund_amount DECIMAL(10,2),
  status VARCHAR(20),
  created_at DATE,

  FOREIGN KEY (order_item_id) REFERENCES ORDER_ITEMS(id)
);

CREATE TABLE REVIEWS (
  id INT PRIMARY KEY,
  customer_id INT,
  product_id INT,
  rating INT,
  comment TEXT,
  review_date DATE,
  created_at DATE,

  FOREIGN KEY (customer_id) REFERENCES CUSTOMERS(id),
  FOREIGN KEY (product_id) REFERENCES PRODUCTS(id)
);

CREATE TABLE INVOICES (
  id INT PRIMARY KEY,
  order_id INT UNIQUE,
  invoice_no VARCHAR(50),
  issue_date DATE,
  due_date DATE,
  subtotal DECIMAL(12,2),
  tax_amount DECIMAL(12,2),
  total_amount DECIMAL(12,2),
  status VARCHAR(20),
  created_at DATE,

  FOREIGN KEY (order_id) REFERENCES ORDERS(id)
);

CREATE TABLE PERMISSIONS (
  id INT PRIMARY KEY,
  name VARCHAR(100),
  module VARCHAR(100),
  created_at DATE
);

CREATE TABLE ROLE_PERMISSIONS (
  id INT PRIMARY KEY,
  role_id INT,
  permission_id INT,
  granted_at DATE,

  FOREIGN KEY (role_id) REFERENCES ROLES(id),
  FOREIGN KEY (permission_id) REFERENCES PERMISSIONS(id)
);


-- Part 1 ====================================================================================

INSERT INTO DEPARTMENTS (id, name, location, budget, created_at) VALUES
(1, 'HR', 'New York', 500000, '2023-01-01'),
(2, 'Engineering', 'San Francisco', 1200000, '2023-01-01'),
(3, 'Sales', 'Chicago', 800000, '2023-01-01'),
(4, 'Finance', 'Boston', 600000, '2023-01-01');

INSERT INTO ROLES (id, name, level, base_salary, created_at) VALUES
(1, 'Manager', 'Senior', 90000, '2023-01-01'),
(2, 'Team Lead', 'Mid', 70000, '2023-01-01'),
(3, 'Developer', 'Junior', 50000, '2023-01-01'),
(4, 'HR Executive', 'Junior', 45000, '2023-01-01');

INSERT INTO CUSTOMERS (id, name, email, phone, city, gender, created_at, referred_by_customer_id) VALUES
(1, 'Alice Johnson', 'alice@example.com', '1234567890', 'New York', 'Female', '2023-01-05', NULL),
(2, 'Bob Smith', 'bob@example.com', '2345678901', 'Chicago', 'Male', '2023-01-06', 1),
(3, 'Carol White', 'carol@example.com', '3456789012', 'San Francisco', 'Female', '2023-01-07', NULL);

INSERT INTO CATEGORIES (id, name, parent_category_id, created_at) VALUES
(1, 'Electronics', NULL, '2023-01-01'),
(2, 'Computers', 1, '2023-01-02'),
(3, 'Laptops', 2, '2023-01-03'),
(4, 'Smartphones', 1, '2023-01-04');

INSERT INTO SUPPLIERS (id, name, city, contact_email, joined_at, rating) VALUES
(1, 'TechCorp', 'San Francisco', 'contact@techcorp.com', '2023-01-01', 4.5),
(2, 'GadgetPro', 'New York', 'sales@gadgetpro.com', '2023-01-02', 4.2);

INSERT INTO WAREHOUSES (id, name, city, capacity, created_at) VALUES
(1, 'SF Warehouse', 'San Francisco', 1000, '2023-01-01'),
(2, 'NY Warehouse', 'New York', 800, '2023-01-02');

INSERT INTO PERMISSIONS (id, name, module, created_at) VALUES
(1, 'View Dashboard', 'Dashboard', '2023-01-01'),
(2, 'Edit Employee', 'Employee', '2023-01-01'),
(3, 'Create Order', 'Orders', '2023-01-01');

INSERT INTO COUPONS (id, code, discount_type, discount_value, min_order_amount, valid_from, valid_to, status, created_at) VALUES
(1, 'NEWYEAR10', 'Percentage', 10, 100, '2023-01-01', '2023-12-31', 'Active', '2023-01-01'),
(2, 'FREESHIP', 'Flat', 20, 50, '2023-01-01', '2023-06-30', 'Active', '2023-01-01');


-- Part 2 ====================================================================================

INSERT INTO EMPLOYEES (id, first_name, last_name, email, phone, department_id, role_id, hire_date, salary, manager_id) VALUES
(1, 'John', 'Doe', 'john.doe@example.com', '1111111111', 2, 3, '2023-01-10', 60000, NULL),
(2, 'Jane', 'Smith', 'jane.smith@example.com', '2222222222', 2, 2, '2023-01-12', 75000, 1),
(3, 'Emily', 'Davis', 'emily.davis@example.com', '3333333333', 1, 4, '2023-01-15', 45000, 1),
(4, 'Michael', 'Brown', 'michael.brown@example.com', '4444444444', 3, 1, '2023-01-20', 90000, NULL);

INSERT INTO EMPLOYEE_DETAILS (employee_id, address, city, state, zip, dob, emergency_contact_name, emergency_contact_phone) VALUES
(1, '123 Market St', 'San Francisco', 'CA', '94105', '1990-05-15', 'Alice Doe', '5551112222'),
(2, '456 Elm St', 'San Francisco', 'CA', '94107', '1988-08-22', 'Robert Smith', '5553334444'),
(3, '789 Pine St', 'New York', 'NY', '10001', '1992-02-10', 'Laura Davis', '5555556666'),
(4, '321 Oak St', 'Chicago', 'IL', '60601', '1985-12-30', 'Sarah Brown', '5557778888');

INSERT INTO ATTENDANCE (id, employee_id, attendance_date, status, check_in_time, check_out_time) VALUES
(1, 1, '2023-03-01', 'Present', '09:00:00', '17:00:00'),
(2, 2, '2023-03-01', 'Present', '09:15:00', '17:15:00'),
(3, 3, '2023-03-01', 'Absent', NULL, NULL),
(4, 4, '2023-03-01', 'Present', '08:45:00', '16:45:00');

INSERT INTO LEAVES (id, employee_id, leave_type, start_date, end_date, status, approved_by) VALUES
(1, 1, 'Sick Leave', '2023-03-10', '2023-03-12', 'Approved', 2),
(2, 2, 'Vacation', '2023-04-01', '2023-04-10', 'Pending', 4),
(3, 3, 'Personal', '2023-03-15', '2023-03-16', 'Approved', 1);