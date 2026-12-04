/*
Course  : MySQL Practical
Session : Session 1 - Follow-up Exercise
Topic   : Managing and Querying the College Database
Author  : Rahul Rajeev
Register Number : 26PMC143
Purpose : Practice DML, ALTER TABLE and SELECT queries.
*/

USE college_db;

-- Verify existing tables
SHOW TABLES;

SELECT * FROM department;
SELECT * FROM student;
SELECT * FROM course;
-- Part A: Populating the database

-- A1. Insert additional departments
INSERT INTO department (department_name, building)
VALUES
('Science', 'Block C'),
('Arts', 'Block D');

-- Verify departments
SELECT * FROM department;

-- A2. Insert additional student
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Priya Sharma', 'priya@gmail.com', 19, '2026-06-15', 1),
('Rahul Nair', 'rahul@gmail.com', 22, '2025-06-01', 2),
('Meera Joseph', 'meera@gmail.com', 20, '2026-07-10', 1),
('Amit Singh', 'amit@gmail.com', 18, '2026-06-20', 3);

-- Verify students
SELECT * FROM student;

 -- A3. Insert courses

INSERT INTO course
(course_name, course_code, duration, fee, status)
VALUES
('BSc Computer Science', 'CS101', 3, 45000.00, 'Active'),
('BCom', 'CM101', 3, 30000.00, 'Active'),
('BA English', 'EN101', 3, 25000.00, 'Inactive');

-- Verify courses
SELECT * FROM course;

-- Part B: Modifying data

-- Exercise 1: Update a single record

UPDATE student
SET department_id = 2
WHERE email = 'arun@gmail.com';

-- Verify updated record
SELECT * FROM student
WHERE email = 'arun@gmail.com';

-- Exercise 2: Increase course fees by 10%

SET SQL_SAFE_UPDATES = 0;

UPDATE course
SET fee = fee * 1.10;

SET SQL_SAFE_UPDATES = 1;

-- Verify updated fees
SELECT * FROM course;

-- Exercise 3: Delete a student record

DELETE FROM student
WHERE email = 'amit@gmail.com';

-- Verify remaining students
SELECT * FROM student;

-- Exercise 4: Test foreign key constraint

-- Check whether students belong to Science
SELECT * FROM student
WHERE department_id = 3;

-- Attempt to delete Science department
DELETE FROM department
WHERE department_id = 3;

-- Verify departments
SELECT * FROM department;

-- Part C: Altering table structure

-- Exercise 5: Add a new column

ALTER TABLE student
ADD COLUMN phone_number VARCHAR(15);

-- Verify table structure
DESCRIBE student;

-- Exercise 6: Modify a column

ALTER TABLE student
MODIFY COLUMN student_name VARCHAR(100) NOT NULL;

-- Verify table structure
DESCRIBE student;

-- Exercise 7: Drop a column

ALTER TABLE department
DROP COLUMN building;

-- Verify table structure
DESCRIBE department;

-- Part D: Querying data

-- Exercise 8: Filtering using AND

SELECT * FROM student
WHERE age > 20 AND department_id = 1;

-- Exercise 9: Pattern matching

SELECT * FROM student
WHERE email LIKE '%@gmail.com';

-- Exercise 10: Sorting records

SELECT * FROM student
ORDER BY admission_date DESC;

-- Exercise 11(a): Count students

SELECT COUNT(*) AS total_students
FROM student;

-- Exercise 11(b): Calculate average age

SELECT AVG(age) AS average_age
FROM student;

-- Exercise 12: Grouping records

SELECT department_id, COUNT(*) AS student_count
FROM student
GROUP BY department_id;

-- Exercise 13: Joining tables

SELECT student.student_name,
       student.email,
       department.department_name
FROM student
INNER JOIN department
ON student.department_id = department.department_id;

