INSERT INTO users (name, email, city) VALUES
('Rahul Sharma', 'rahul@gmail.com', 'Ahmedabad'),
('Priya Patel', 'priya@gmail.com', 'Surat'),
('Amit Singh', 'amit@gmail.com', 'Delhi'),
('Neha Verma', 'neha@gmail.com', 'Mumbai');

INSERT INTO products (product_name, price, stock) VALUES
('Laptop', 55000.00, 10),
('Smartphone', 20000.00, 25),
('Headphones', 1500.00, 50),
('Keyboard', 800.00, 40),
('Mouse', 500.00, 60);

INSERT INTO orders (user_id) VALUES
(1),
(2),
(1),
(3);
      
INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),  -- Rahul bought Laptop
(1, 3, 2),  -- Rahul bought Headphones
(2, 2, 1),  -- Priya bought Smartphone
(3, 4, 1),  -- Rahul bought Keyboard
(4, 5, 3);  -- Amit bought Mouse


INSERT INTO courses (course_id, course_name) VALUES
(1, 'Mathematics'),
(2, 'Computer Science'),
(3, 'Physics');

INSERT INTO students VALUES
(101, 'Amit', 20, 'amit@example.com', 1),
(102, 'Priya', 21, 'priya@example.com', 1),
(103, 'Rahul', 22, 'rahul@example.com', 2);

-- This should FAIL because course_id = 999 doesn't exist
INSERT INTO students (student_id, name, age, email, course_id) VALUES
(103, 'Rahul', 22, 'rahul@example.com', 999);

-- This should work (no course assigned)
INSERT INTO students (student_id, name, age, email, course_id) VALUES
(104, 'Sneha', 19, 'sneha@example.com', NULL);

-- Duplicate email (should fail)
INSERT INTO students (student_id, name, age, email, course_id) VALUES
(105, 'Ravi', 23, 'amit@example.com', 1);

DELETE FROM courses WHERE course_id = 1;

-- First create a course not used
INSERT INTO courses VALUES (4, 'Biology');

-- Now delete it
DELETE FROM courses WHERE course_id = 4;

SELECT s.student_id, s.name, c.course_name
FROM students s
JOIN courses c
ON s.course_id = c.course_id;

UPDATE students
SET course_id = 3
WHERE student_id = 101;

SELECT * FROM courses;
SELECT * FROM students;

SELECT c.course_name, COUNT(s.student_id) AS total_students
FROM courses c
LEFT JOIN students s
ON c.course_id = s.course_id
GROUP BY c.course_name;

DELETE FROM courses WHERE course_id = 1;


INSERT INTO students VALUES
(1, 'Amit', 'A', 95),
(2, 'Neha', 'A', 90),
(3, 'Rohit', 'A', 90),   -- tie
(4, 'Simran', 'A', 85),
(5, 'Kunal', 'B', 92),
(6, 'Priya', 'B', 92),   -- tie
(7, 'Ankit', 'B', 88),
(8, 'Sneha', 'B', 80);

INSERT INTO EMPLOYEES 
(id, name, age, gender, city, salary, email, phone, dept_id, role_id, manager_id, hire_date, status, created_at)
VALUES
(1, 'Amit Sharma', 30, 'Male', 'Ahmedabad', 55000.00, 'amit.sharma@example.com', '9876543210', 1, 1, NULL, '2022-01-15', 'Active', '2022-01-15'),
(2, 'Priya Patel', 28, 'Female', 'Surat', 48000.00, 'priya.patel@example.com', '9876543211', 2, 2, 1, '2022-02-10', 'Active', '2022-02-10'),
(3, 'Rahul Mehta', 35, 'Male', 'Vadodara', 72000.00, 'rahul.mehta@example.com', '9876543212', 1, 3, 1, '2021-12-05', 'Active', '2021-12-05'),
(4, 'Sneha Shah', 27, 'Female', 'Mumbai', 50000.00, 'sneha.shah@example.com', '9876543213', 3, 2, 2, '2023-03-12', 'Active', '2023-03-12'),
(5, 'Vikram Singh', 40, 'Male', 'Delhi', 90000.00, 'vikram.singh@example.com', '9876543214', 4, 4, NULL, '2020-07-19', 'Active', '2020-07-19'),
(6, 'Neha Joshi', 29, 'Female', 'Pune', 60000.00, 'neha.joshi@example.com', '9876543215', 2, 2, 2, '2021-09-25', 'Active', '2021-09-25'),
(7, 'Karan Verma', 32, 'Male', 'Jaipur', 65000.00, 'karan.verma@example.com', '9876543216', 1, 3, 3, '2022-05-30', 'Active', '2022-05-30'),
(8, 'Anjali Desai', 26, 'Female', 'Ahmedabad', 47000.00, 'anjali.desai@example.com', '9876543217', 3, 1, 2, '2023-01-18', 'Active', '2023-01-18'),
(9, 'Rohit Kumar', 31, 'Male', 'Bangalore', 75000.00, 'rohit.kumar@example.com', '9876543218', 4, 3, 5, '2021-11-11', 'Active', '2021-11-11'),
(10, 'Pooja Gupta', 33, 'Female', 'Chennai', 68000.00, 'pooja.gupta@example.com', '9876543219', 2, 2, 2, '2022-06-22', 'Active', '2022-06-22'),
(11, 'Arjun Nair', 36, 'Male', 'Kochi', 82000.00, 'arjun.nair@example.com', '9876543220', 4, 4, 5, '2020-03-14', 'Active', '2020-03-14'),
(12, 'Meera Iyer', 25, 'Female', 'Chennai', 45000.00, 'meera.iyer@example.com', '9876543221', 3, 1, 4, '2023-04-01', 'Active', '2023-04-01'),
(13, 'Suresh Reddy', 38, 'Male', 'Hyderabad', 87000.00, 'suresh.reddy@example.com', '9876543222', 1, 4, 3, '2019-08-09', 'Active', '2019-08-09'),
(14, 'Kavita Singh', 29, 'Female', 'Delhi', 61000.00, 'kavita.singh@example.com', '9876543223', 2, 2, 2, '2021-10-20', 'Active', '2021-10-20'),
(15, 'Deepak Yadav', 34, 'Male', 'Lucknow', 70000.00, 'deepak.yadav@example.com', '9876543224', 1, 3, 3, '2022-07-15', 'Active', '2022-07-15'),
(16, 'Ritu Malhotra', 31, 'Female', 'Chandigarh', 64000.00, 'ritu.malhotra@example.com', '9876543225', 3, 2, 4, '2021-05-18', 'Active', '2021-05-18'),
(17, 'Manish Jain', 37, 'Male', 'Indore', 78000.00, 'manish.jain@example.com', '9876543226', 4, 3, 5, '2020-12-01', 'Active', '2020-12-01'),
(18, 'Shreya Bose', 28, 'Female', 'Kolkata', 52000.00, 'shreya.bose@example.com', '9876543227', 2, 1, 2, '2022-09-09', 'Active', '2022-09-09'),
(19, 'Nitin Agarwal', 35, 'Male', 'Noida', 69000.00, 'nitin.agarwal@example.com', '9876543228', 1, 3, 3, '2021-03-25', 'Active', '2021-03-25'),
(20, 'Alka Tiwari', 27, 'Female', 'Bhopal', 48000.00, 'alka.tiwari@example.com', '9876543229', 3, 1, 4, '2023-02-14', 'Active', '2023-02-14');