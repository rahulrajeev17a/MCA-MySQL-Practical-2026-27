/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 01 - MySQL Basics
Topic        : Database Creation
Purpose      : Creates a database named college_db
Author       : Rahul Rajeev
Date         : 02-12-2026
--------------------------------------------------
*/

-- Create the database
CREATE DATABASE IF NOT EXISTS college_db;

-- Select the database
USE college_db;

-- Display the currently selected database
SELECT DATABASE();
