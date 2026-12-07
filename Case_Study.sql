				-- CASE STUDY 1 : Library Management System --
#skills used : Create, Read, Update, Delete operations and simple join.

create database library;
use library;

-- Members table
CREATE TABLE members (
member_id INT PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(50) NOT NULL,
join_date DATE NOT NULL);

-- Books table
CREATE TABLE books (
book_id INT PRIMARY KEY AUTO_INCREMENT,
title VARCHAR(50) NOT NULL,
author VARCHAR(50) NOT NULL,
genre VARCHAR(30),
published_year INT);

-- Issues table (links members and books)
CREATE TABLE issues (
issue_id INT PRIMARY KEY AUTO_INCREMENT,
member_id INT,
book_id INT,
issue_date DATE NOT NULL,
return_date DATE,
FOREIGN KEY (member_id) REFERENCES members(member_id),
FOREIGN KEY (book_id) REFERENCES books(book_id));

-- Insert members
INSERT INTO members (name, join_date) VALUES
('Alice Johnson', '2023-01-10'),
('Bob Smith', '2022-06-15'),
('Charlie Davis', '2024-02-20'),
('Diana Evans', '2021-11-05'),
('Eve Franklin', '2023-09-30');

-- Insert books
INSERT INTO books (title, author, genre, published_year) VALUES
('To Kill a Mockingbird', 'Harper Lee', 'Fiction', 1960),
('1984', 'George Orwell', 'Dystopian', 1949),
('The Great Gatsby', 'F. Scott Fitzgerald', 'Fiction', 1925),
('Pride and Prejudice', 'Jane Austen', 'Romance', 1813),
('The Catcher in the Rye', 'J.D. Salinger', 'Fiction', 1951),
('Harry Potter and the Sorcerer\'s Stone', 'J.K. Rowling', 'Fantasy', 1997),
('The Hobbit', 'J.R.R. Tolkien', 'Fantasy', 1937),
('Sapiens', 'Yuval Noah Harari', 'Non-Fiction', 2011),
('Educated', 'Tara Westover', 'Memoir', 2018),
('Atomic Habits', 'James Clear', 'Self-Help', 2018);

-- Insert issues
INSERT INTO issues (member_id, book_id, issue_date, return_date) VALUES
(1, 1, '2024-03-01', '2024-03-15'),
(2, 2, '2024-04-05', NULL),  -- Not returned
(3, 3, '2024-02-10', '2024-02-25'),
(4, 4, '2024-01-20', NULL),
(1, 5, '2024-05-01', '2024-05-10'),
(5, 6, '2024-03-15', NULL),
(2, 7, '2024-04-20', '2024-05-05'),
(3, 8, '2024-02-28', NULL);

select * from members;
select * from books;
select * from issues;

-- Q1. List all books issued but not returned:
SELECT b.title, m.name, i.issue_date FROM issues i
JOIN books b 
ON i.book_id = b.book_id
JOIN members m 
ON i.member_id = m.member_id
WHERE i.return_date IS NULL;

-- without members names
SELECT b.title, i.issue_date FROM issues i
JOIN books b 
ON i.book_id = b.book_id
WHERE i.return_date IS NULL;


-- Q2. Find members who joined in the last 4 years:
SELECT name, join_date FROM members
WHERE join_date >= DATE_SUB(CURDATE(), INTERVAL 4 YEAR);


-- Q3. Count books per genre:
SELECT genre, COUNT(*) AS book_count FROM books
GROUP BY genre;

SELECT genre, COUNT(*) AS book_count FROM books
GROUP BY genre
having count(*) > 1;   -- genre that have more than 1 books

set sql_safe_updates = 0;

-- Q4. Update a return date
UPDATE issues
SET return_date = '2024-05-15' WHERE issue_id = 2;

-- Q5. Delete an issue
DELETE FROM issues WHERE issue_id = 8;


         -- CASE STUDY 2: Online Shopping Cart (E-commerce Basics) --
# skills : Aggregations, joins, date functions.

CREATE DATABASE ecommerce;
USE ecommerce;

-- Customers table
CREATE TABLE customers (
customer_id INT PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(50) NOT NULL,
email VARCHAR(50) UNIQUE NOT NULL,
city VARCHAR(25));

-- Products table
CREATE TABLE products (
product_id INT PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(50) NOT NULL,
price DECIMAL(10, 2) NOT NULL,
stock INT NOT NULL);

-- Orders table
CREATE TABLE orders (
order_id INT PRIMARY KEY AUTO_INCREMENT,
customer_id INT,
order_date DATE NOT NULL,
total_amount DECIMAL(10, 2) NOT NULL,
FOREIGN KEY (customer_id) REFERENCES customers(customer_id));

-- Order Items table
CREATE TABLE order_items (
item_id INT PRIMARY KEY AUTO_INCREMENT,
order_id INT,
product_id INT,
quantity INT NOT NULL,
price_at_purchase DECIMAL(10, 2) NOT NULL,
FOREIGN KEY (order_id) REFERENCES orders(order_id),
FOREIGN KEY (product_id) REFERENCES products(product_id));

-- Insert customers
INSERT INTO customers (name, email, city) VALUES
('John Doe', 'john@example.com', 'New York'),
('Jane Smith', 'jane@example.com', 'Los Angeles'),
('Alice Johnson', 'alice@example.com', 'Chicago'),
('Bob Brown', 'bob@example.com', 'Houston'),
('Charlie Davis', 'charlie@example.com', 'Phoenix');

-- Insert products
INSERT INTO products (name, price, stock) VALUES
('Book A', 19.99, 100),
('Book B', 29.99, 50),
('Book C', 14.99, 200),
('Book D', 24.99, 75),
('Book E', 9.99, 150);

-- Insert orders
INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2024-01-10', 49.98),
(2, '2024-02-15', 29.99),
(3, '2024-03-20', 44.97),
(4, '2024-04-05', 24.99),
(5, '2024-05-01', 39.98);

-- Insert order items
INSERT INTO order_items (order_id, product_id, quantity, price_at_purchase) VALUES
(1, 1, 2, 19.99),
(1, 2, 1, 29.99), 
(2, 2, 1, 29.99),
(3, 3, 3, 14.99),
(4, 4, 1, 24.99),
(5, 5, 4, 9.99),
(3, 1, 1, 19.99),
(5, 1, 1, 19.99);

select * from customers;
select * from products;
select * from orders;
select * from order_items;

-- Q1. Find top 5 customers by total spending:
SELECT c.name, SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.name
ORDER BY total_spent DESC
LIMIT 5;

-- Q2. List products with low stock (<100):
SELECT name, stock FROM products
WHERE stock < 100;

-- Q3. Monthly sales report:
SELECT YEAR(order_date) AS year, MONTH(order_date) AS month, SUM(total_amount) AS revenue
FROM orders
GROUP BY year, month
ORDER BY year, month;

-- Q4. Monthly sales report
SELECT YEAR(order_date) AS year, MONTHNAME(order_date) AS month, SUM(total_amount) AS revenue
FROM orders
GROUP BY year, month
ORDER BY year, month;

-- Q5. Update stock
UPDATE products SET stock = stock - 2 WHERE product_id = 1;


			 -- CASE STUDY 3 : School Management System --
#skill used : Subqueries, HAVING, multiple joins

create database school;
use school;

-- Students table
CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    enrollment_year INT);

-- Teachers table
CREATE TABLE teachers (
    teacher_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    subject_specialty VARCHAR(30));

-- Subjects table
CREATE TABLE subjects (
    subject_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL);

-- Classes table
CREATE TABLE classes (
    class_id INT PRIMARY KEY AUTO_INCREMENT,
    class_name VARCHAR(50) NOT NULL,
    teacher_id INT,
    FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id));

-- Enrollments table
CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    class_id INT,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (class_id) REFERENCES classes(class_id));

-- Grades table
CREATE TABLE grades (
    marks_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    subject_id INT,
    marks DECIMAL(5, 2) NOT NULL,
    exam_date DATE,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (subject_id) REFERENCES subjects(subject_id));

-- Insert students
INSERT INTO students (name, enrollment_year) VALUES
('Student A', 2022),
('Student B', 2023),
('Student C', 2022),
('Student D', 2024),
('Student E', 2023);

-- Insert teachers
INSERT INTO teachers (name, subject_specialty) VALUES
('Teacher X', 'Math'),
('Teacher Y', 'Science'),
('Teacher Z', 'English');

-- Insert subjects
INSERT INTO subjects (name) VALUES
('Math'),
('Science'),
('English');

-- Insert classes
INSERT INTO classes (class_name, teacher_id) VALUES
('Class 101', 1),
('Class 102', 2);

-- Insert enrollments
INSERT INTO enrollments (student_id, class_id) VALUES
(1, 1), (2, 1), (3, 2), (4, 2), (5, 1);

-- Insert grades
INSERT INTO grades (student_id, subject_id, marks, exam_date) VALUES
(1, 1, 85.00, '2024-06-01'),
(1, 2, 90.00, '2024-06-02'),
(2, 1, 70.00, '2024-06-01'),
(2, 3, 45.00, '2024-06-03'),  -- Failed
(3, 2, 95.00, '2024-06-02'),
(4, 1, 60.00, '2024-06-01'),
(5, 3, 88.00, '2024-06-03');

select * from students;
select * from teachers;
select * from subjects;
select * from classes;
select * from enrollments;
select * from grades;

-- Q1. Students with average grade > 85:

select s.name, round(avg(g.marks),2) as avg_marks from students s
join grades g on s.student_id = g.student_id
group by s.name
having avg_marks> 85;


-- Q2. Teachers and number of students:
SELECT t.name, COUNT(e.student_id) AS student_count
FROM teachers t
JOIN classes c ON t.teacher_id = c.teacher_id
JOIN enrollments e on c.class_id = e.class_id
GROUP BY t.name;


-- Q3. Top 3 students per class by average grade:
SELECT c.class_name, s.name, AVG(g.marks) AS avg_grade
FROM classes c
JOIN enrollments e ON c.class_id = e.class_id
JOIN students s ON e.student_id = s.student_id
JOIN grades g ON s.student_id = g.student_id
GROUP BY c.class_name, s.name
ORDER BY c.class_name, avg_grade DESC
LIMIT 3;

-- Q4. Students who failed in any subject:
SELECT s.name, sub.name AS subject, g.marks
FROM students s
JOIN grades g ON s.student_id = g.student_id
JOIN subjects sub ON g.subject_id = sub.subject_id
WHERE g.marks < 50;

-- Q5. Create view:
CREATE VIEW student_report AS
SELECT s.name, AVG(g.marks) AS avg_grade
FROM students s
JOIN grades g ON s.student_id = g.student_id
GROUP BY s.name;

select * from student_report;


               -- CASE STUDY 4 : Hospital Management System --
#skills used : CASE , WINDOW FUNCTION

create database hospital;
use hospital;

-- Patients table
CREATE TABLE patients (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    dob DATE);

-- Doctors table
CREATE TABLE doctors (
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    specialty VARCHAR(50));

-- Departments table
CREATE TABLE departments (
    dept_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL);

-- Appointments table
CREATE TABLE appointments (
    appt_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    doctor_id INT,
    dept_id INT,
    appt_date DATETIME NOT NULL,
    status ENUM('Scheduled', 'Completed', 'Cancelled') DEFAULT 'Scheduled',
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id),
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id));

-- Treatments table
CREATE TABLE treatments (
    treatment_id INT PRIMARY KEY AUTO_INCREMENT,
    appt_id INT,
    diagnosis VARCHAR(100),
    prescription TEXT,
    FOREIGN KEY (appt_id) REFERENCES appointments(appt_id));
    
-- Insert patients
INSERT INTO patients (name, dob) VALUES
('Patient A', '1990-01-01'),
('Patient B', '1985-05-15'),
('Patient C', '2000-03-20'),
('Patient D', '1975-11-10'),
('Patient E', '1995-07-25');

-- Insert doctors
INSERT INTO doctors (name, specialty) VALUES
('Dr. X', 'Cardiology'),
('Dr. Y', 'Neurology'),
('Dr. Z', 'General');

-- Insert departments
INSERT INTO departments (name) VALUES
('Cardiology'),
('Neurology');

-- Insert appointments
INSERT INTO appointments (patient_id, doctor_id, dept_id, appt_date, status) VALUES
(1, 1, 1, '2025-12-01 10:00:00', 'Completed'),
(2, 2, 2, '2025-12-05 14:00:00', 'Scheduled'),
(1, 1, 1, '2025-11-15 09:00:00', 'Completed'),
(3, 3, 1, '2025-12-10 11:00:00', 'Cancelled'),
(4, 1, 1, '2025-12-20 15:00:00', 'Scheduled'),
(2, 2, 2, '2025-11-25 13:00:00', 'Completed');

-- Insert treatments
INSERT INTO treatments (appt_id, diagnosis, prescription) VALUES
(1, 'Heart issue', 'Medication A'),
(3, 'Follow-up', 'Rest'),
(6, 'Headache', 'Painkiller');

select * from patients;
select * from doctors;
select * from departments;
select * from appointments;
select * from treatments;


-- Q1. Doctors with most appointments in December 2025:
select d.name, count(a.appt_id) as appt_count from doctors d
join appointments a on d.doctor_id = a.doctor_id
where year(a.appt_date) = 2025 and month(a.appt_date) = 12
group by  d.name
order by appt_count desc;


-- Q2. Patients who visited more than 1 time:
SELECT p.name, COUNT(a.appt_id) AS visits FROM patients p
JOIN appointments a ON p.patient_id = a.patient_id
GROUP BY p.name
HAVING visits > 1;


-- Q3. Monthly appointment count per department:
select dep.name, year(a.appt_date) as year, month(a.appt_date) as month, count(a.appt_date) as count
from departments dep
join appointments a on dep.dept_id = a.dept_id
group by dep.name, year, month;


-- Q4. Classify patients as New or Returning (using CASE):
select p.name,
case
	when count(a.appt_id)= 1 then 'New'
    else 'Returning'
end as patient_type
from patients p
join appointments a on p.patient_id = a.patient_id
group by p.name;


-- Q5. Rank doctors by patient load :
select d.name, count(a.appt_id) as patient_load,
dense_rank() over(order by count(a.appt_id) desc) as doctor_rank
from doctors d
join appointments a on d.doctor_id = a.doctor_id
group by d.name;


                  -- Autocommit & Rollback --
create database sales;
use sales;

CREATE TABLE stores (
store_id INT PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(50) NOT NULL,
location VARCHAR(50));

INSERT INTO stores (name, location) VALUES
('Store 1', 'Mumbai'),
('Store 2', 'Delhi'),
('Store 3', 'Bengaluru'),
('Store 4', 'Chennai');

set autocommit = 0;
set sql_safe_updates = 0;

update stores
set location = 'Kolkata'
where store_id = 2;

select * from stores;

rollback;