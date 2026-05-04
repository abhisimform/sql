USE practical;

-- Create the `users` table
CREATE TABLE users (
  id INT PRIMARY KEY,
  name VARCHAR(100),
  email VARCHAR(100),
  phone VARCHAR(20),
  city VARCHAR(100),
  gender VARCHAR(10),
  created_at DATE,
  UNIQUE KEY (email)
);

-- Create the `products` table
CREATE TABLE products (
  id INT PRIMARY KEY,
  name VARCHAR(100),
  sku VARCHAR(50),
  price DECIMAL(10,2),
  cost_price DECIMAL(10,2),
  stock INT,
  launch_date DATE,
  created_at DATE,
  status VARCHAR(20)
);

-- Create the `orders` table with ENUM for status and an added column for expected delivery date
CREATE TABLE orders (
  id INT PRIMARY KEY,
  user_id INT,
  order_date DATE,
  status ENUM('Pending', 'Delivered', 'Shipped', 'Cancelled', 'Returned') NOT NULL,
  total_amount DECIMAL(12,2),
  discount_amount DECIMAL(12,2),
  final_amount DECIMAL(12,2),
  created_at DATE,
  expected_delivery_date DATE,
  FOREIGN KEY (user_id) REFERENCES users(id)
);

-- Create the `order_details` table
CREATE TABLE order_details (
  id INT PRIMARY KEY,
  order_id INT,
  product_id INT,
  quantity INT,
  unit_price DECIMAL(10,2),
  total_price DECIMAL(12,2),
  created_at DATE,
  FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
  FOREIGN KEY (product_id) REFERENCES products(id)
);

-- Add indexes for performance improvement
CREATE INDEX idx_user_id ON orders(user_id);
CREATE INDEX idx_product_id ON order_details(product_id);
CREATE INDEX idx_order_date ON orders(order_date);


SET foreign_key_checks = 0;

-- Drop the `order_details` table
DROP TABLE IF EXISTS order_details;

-- Drop the `orders` table
DROP TABLE IF EXISTS orders;

-- Drop the `products` table
DROP TABLE IF EXISTS products;

-- Drop the `users` table
DROP TABLE IF EXISTS users;

-- Re-enable foreign key checks
SET foreign_key_checks = 1;