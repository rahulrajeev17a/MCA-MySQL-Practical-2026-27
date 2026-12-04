/*
--------------------------------------------------
Course   : MySQL Practical
Session  : Day 01 - MySQL Basics
Topic    : Department Table Creation
Purpose  : Stores college department information
Author   : Rahul Rajeev
--------------------------------------------------
*/

-- Select the database
USE college_db;

-- Create Department table
CREATE TABLE department
(
    department_id INT PRIMARY KEY AUTO_INCREMENT,

    department_name VARCHAR(50) NOT NULL UNIQUE,

    building VARCHAR(50) DEFAULT 'Main Block'
);

-- Display the table structure
DESCRIBE department;