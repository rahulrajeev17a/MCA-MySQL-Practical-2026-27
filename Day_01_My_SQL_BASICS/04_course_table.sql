/*
--------------------------------------------------
Course   : MySQL Practical
Session  : Day 01 - MySQL Basics
Topic    : Course Table Creation
Purpose  : Stores course information
Author   : Rahul Rajeev
--------------------------------------------------
*/

USE college_db;

CREATE TABLE course
(
    course_id INT PRIMARY KEY AUTO_INCREMENT,

    course_name VARCHAR(100) NOT NULL,

    course_code VARCHAR(20) UNIQUE NOT NULL,

    duration INT CHECK (duration > 0),

    course_fee DECIMAL(10,2) CHECK (course_fee >= 0),

    status VARCHAR(20) DEFAULT 'Active'
);

-- Display table structure
DESCRIBE course;