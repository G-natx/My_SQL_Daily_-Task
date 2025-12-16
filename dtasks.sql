USE test_db;

CREATE TABLE sample_table (
  id INT,
  name VARCHAR(50));
SHOW TABLES;
DROP TABLE sample_table;
CREATE TABLE students (student_id INT PRIMARY KEY, first_name VARCHAR (30), lat_name VARCHAR (30));
INSERT INTO students (student_id, first_name, last_name) VALUES (1, 'John', 'maxwell'), (2, 'Save', 'john'), (3, 'Abram', 'Adi');
 SHOW TABLES;
 DROP TABLE students;
 CREATE TABLE students (student_id INT PRIMARY KEY, first_name VARCHAR (30), lat_name VARCHAR (30));
 INSERT INTO students (student_id, first_name, last_name) VALUES (1, 'John', 'maxwell'), (2, 'Save', 'John'), (3, 'Abram', 'Adi');
 
 ALTER TABLE students
ADD COLUMN last_name VARCHAR(30);
 INSERT INTO students (student_id, first_name, last_name) VALUES (1, 'John', 'maxwell'), (2, 'Save', 'John'), (3, 'Abram', 'Adi');
 
 SELECT * FROM students ;
 
 -- DAY 2
 CREATE database school_db;
USE school_db;
CREATE TABLE students (student_id INT PRIMARY KEY,
first_name VARCHAR (50), last_name VARCHAR (50), birth_date DATE);

CREATE TABLE courses (course_id INT PRIMARY KEY,
course_name VARCHAR (100), credits INT );

CREATE TABLE enrollments(enrollment_id INT PRIMARY KEY,
student_id INT, course_id INT,
FOREIGN KEY (student_id) REFERENCES students(student_id),
FOREIGN KEY (course_id) REFERENCES courses(course_id));

SHOW TABLES;

ALTER TABLE students ADD email VARCHAR (50);

INSERT INTO students (student_id, first_name, last_name, birth_date, email)
VALUES (1, 'Cohen', 'Adi', '2001-07-21', 'Cohen@gmail.com');

INSERT INTO courses (course_id, course_name, credits)
VALUES (101, 'economics', 3), (102, 'mathematics', 2);

SHOW TABLES;

INSERT INTO enrollments (enrollment_id, student_id, course_id)
VALUES (1, 1, 101);
SELECT * FROM students;
SELECT * FROM courses;
SELECT * FROM enrollments;

-- DAY 3

CREATE TABLE products (
    product_name VARCHAR(100),
    price DECIMAL(10, 2)
);
DROP TABLE products;
INSERT INTO products (product_name, price)
VALUES
('shampoo', 2500),
('cream', 5000),
('soap', 4500);
SELECT *
FROM products;

SELECT 
    product_name,
    price,
    price - (price * 0.08) AS discount_price
FROM products
WHERE price > 2000;

-- creating employee table
CREATE TABLE employees (
    employee_name VARCHAR(100),
    department VARCHAR(50),
    hire_date DATE
);

-- inserting into employee table
INSERT INTO employees (employee_name, department, hire_date)
VALUES
('John Paul', 'HR', '2020-12-10'),
('Grace Gado', 'Sales', '2021-06-20'),
('Cohen Dogo', 'IT', '2023-09-10');
SELECT * FROM employees;
SELECT 
    employee_name,
    department,
    hire_date
FROM employees
WHERE department = 'Sales'
ORDER BY hire_date;

-- DAY 4

USE salesdb

CREATE TABLE employees (
    name VARCHAR(100),
    email VARCHAR(100),
    salary DECIMAL(10,2),
    phone_number VARCHAR(20),
    state VARCHAR(50)
);
DROP TABLE employees;

-- creating table
CREATE TABLE employee(
    full_name VARCHAR(100),
    email_address VARCHAR(100),
    salary DECIMAL(10,2),
    phone_number VARCHAR(20),
    state_name VARCHAR(50)
);

-- Inserting values to table
INSERT INTO employee (full_name, email_address, salary, phone_number, state_name)
VALUES (
'Amina Yusuf', 'amina@gmail.com', 60000, '08012345678', 'Kaduna'),
('John Okeke', 'john@gmail.com', 45000, '08087654321', 'Lagos'),
('Mary Bello', 'mary@gmail.com', 75000, '08033445566', 'Lagos'),
('Ibrahim Musa', 'ibrahim@gmail.com', 52000, '08099887766', 'Kano');

-- filtering with condition (OR, AND)
SELECT full_name, email_address, phone_number, state_name
FROM employee
WHERE (state_name = 'Kaduna' OR state_name = 'Lagos')
  AND salary > 50000;
  
  -- DAY 5
  
  USE salesdata

CREATE TABLE sales (
    salesperson_name VARCHAR(100),
    sale_amount DECIMAL(10,2)
);

INSERT INTO sales (salesperson_name, sale_amount)
VALUES
('Munirat Abdul', 500),
('Esther John', 200),
('Promise simon', 400),
('Monday livinus', 1500);

SELECT 
    salesperson_name,
    SUM(sale_amount) AS total_sales
FROM sales
GROUP BY salesperson_name;

SELECT 
    salesperson_name,
    SUM(sale_amount) AS total_sales
FROM sales
GROUP BY salesperson_name
HAVING SUM(sale_amount) > 1000;

CREATE TABLE employeees (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    ful_name VARCHAR(100),
    hr_department VARCHAR(50),
    salary INT
);

drop table employeees;

INSERT INTO employeees (ful_name, hr_department, salary)
VALUES
('Grace Gado', 'ICT', 200000),
('Samuel Ade', 'MARKETING', 100000),
('Auwal mubarak', 'FINANCE', 150000),
('Najatu mustafa', 'SUPPLY', 80000);

SHOW COLUMNS FROM employeees;

CREATE VIEW engineering_employees AS
SELECT 
    employee_id,
    ful_name,
    salary
FROM employeees
WHERE hr_department = 'Engineering';

SELECT * FROM  engineering_employees;

-- DAY 7

--  Create Logical Schema for the Project
--- Outline tables and relationships for the final project (e.g., a small inventory or CRM system).

USE logical_schema


CREATE TABLE clients (
    client_id INT AUTO_INCREMENT PRIMARY KEY,
    client_name VARCHAR(100),
    contact_email VARCHAR(100),
    phone_contact VARCHAR(20)
);

CREATE TABLE items (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    item_name VARCHAR(100),
    unit_price DECIMAL,
    stock_quantity INT
);

CREATE TABLE sales_orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    client_id INT,
    item_id INT,
    order_date DATE,
    quantity_ordered INT,
    FOREIGN KEY (client_id) REFERENCES clients(client_id),
    FOREIGN KEY (item_id) REFERENCES items(item_id)
);

LOAD DATA INFILE 'C''C:/CUSTOMER TABLE'
INTO TABLE clients
FIELDS TERMINATED BY ','
LINES TERMINATED BY 'n'
IGNORE 1 ROWS
(client_name, contact_email, phone_contact);
