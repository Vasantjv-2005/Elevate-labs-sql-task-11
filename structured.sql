CREATE DATABASE IF NOT EXISTS intern_training_db;
USE intern_training_db;

-------------------------------------------------
-- STUDENTS TABLE (TASK 2–5)
-------------------------------------------------

DROP TABLE IF EXISTS students_v2;

CREATE TABLE students_v2 (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    dob DATE NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    age INT,
    mobile VARCHAR(15)
);

INSERT INTO students_v2 (name,email,dob,age,mobile) VALUES
('Vasant','vasant@gmail.com','2004-08-12',21,NULL),
('Rahul Sharma','rahulsharma@gmail.com','2003-05-10',22,NULL),
('Ananya Reddy','ananyareddy@gmail.com','2002-09-15',23,'9123456780'),
('Vikram Singh','vikramsingh@gmail.com','2004-01-22',21,NULL),
('Sneha Patel','snehapatel@gmail.com','2001-12-03',24,NULL),
('Aman Khan','amankhan@gmail.com','2003-07-18',22,NULL);

-------------------------------------------------
-- DEPARTMENTS TABLE (TASK 7)
-------------------------------------------------

DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);

INSERT INTO departments (department_name) VALUES
('CSE'),
('ECE'),
('MECH');

-------------------------------------------------
-- EMPLOYEES TABLE WITH FOREIGN KEY (TASK 6–11)
-------------------------------------------------

DROP TABLE IF EXISTS employees_fk;

CREATE TABLE employees_fk (
    emp_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100),
    email VARCHAR(150) UNIQUE,
    salary DECIMAL(10,2),
    department_id INT,
    join_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
        ON DELETE CASCADE
);

INSERT INTO employees_fk (full_name,email,salary,department_id,join_date,status) VALUES
('Sunny','sunny@gmail.com',50000,1,'2024-06-01','Active'),
('Aman','aman@gmail.com',52000,1,'2024-03-20','Active'),
('Neha','neha@gmail.com',48000,2,'2023-07-12','Active'),
('Priya Nair','priya@gmail.com',42000,3,'2023-04-25','Active'),
('Kiran Rao','kiran@gmail.com',66000,1,'2021-08-30','Active');

-------------------------------------------------
-- INDEXES (TASK 11)
-------------------------------------------------

CREATE INDEX idx_salary ON employees_fk(salary);
CREATE INDEX idx_department ON employees_fk(department_id);
CREATE INDEX idx_dept_salary ON employees_fk(department_id, salary);

-------------------------------------------------
-- VIEW (TASK 10)
-------------------------------------------------

DROP VIEW IF EXISTS employee_department_view;

CREATE VIEW employee_department_view AS
SELECT
    e.emp_id,
    e.full_name,
    e.email,
    e.salary,
    d.department_name
FROM employees_fk e
INNER JOIN departments d
ON e.department_id = d.department_id;
