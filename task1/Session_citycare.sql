/*
Course : MySQL Practical
Session : Session 1 - Scenario-Based Exercise
Topic : CityCare Hospital Database
Author : Rahul Rajeev
Register Number : 26PMC143
Purpose : Design and implement a hospital database
using appropriate data types and constraints.
*/
-- 
-- Create hospital database
CREATE DATABASE IF NOT EXISTS citycare_db;

-- Select the database
USE citycare_db;

-- Verify selected database
SELECT DATABASE();

-- Create department table
-- Department names must be unique.

CREATE TABLE department
(
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    floor_number INT NOT NULL
);

-- Verify table structure
DESCRIBE department;

-- Create doctor table
-- Registration number and email must be unique.
-- Every doctor must belong to an existing department.

CREATE TABLE doctor
(
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    registration_number VARCHAR(30) NOT NULL UNIQUE,
    doctor_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    department_id INT NOT NULL,

    FOREIGN KEY (department_id)
    REFERENCES department(department_id)
);

-- Verify table structure
DESCRIBE doctor;

-- Create patient table
-- Phone numbers must be unique.
-- CHECK allows only standard blood groups.

CREATE TABLE patient
(
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    blood_group VARCHAR(3) NOT NULL,

    CHECK (blood_group IN
    ('A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'))
);

-- Verify table structure
DESCRIBE patient;

-- Create appointment table
-- Connects doctors and patients.
-- Default appointment status is Scheduled.

CREATE TABLE appointment
(
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    doctor_id INT NOT NULL,
    patient_id INT NOT NULL,
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Scheduled',

    FOREIGN KEY (doctor_id)
    REFERENCES doctor(doctor_id),

    FOREIGN KEY (patient_id)
    REFERENCES patient(patient_id),

    CHECK (status IN
    ('Scheduled', 'Completed', 'Cancelled'))
);

-- Verify table structure
DESCRIBE appointment;

-- Display all tables
SHOW TABLES;

-- Verify table structures
DESCRIBE department;
DESCRIBE doctor;
DESCRIBE patient;
DESCRIBE appointment;

-- Insert department records

INSERT INTO department
(department_name, floor_number)
VALUES
('Cardiology', 2),
('Pediatrics', 3);

-- Verify records
SELECT * FROM department;

-- Insert doctor records

INSERT INTO doctor
(registration_number, doctor_name, specialization,
 email, department_id)
VALUES
('REG101', 'Dr. Arun Kumar', 'Cardiologist',
 'arun@example.com', 1),

('REG102', 'Dr. Priya Nair', 'Pediatrician',
 'priya@example.com', 2);

-- Verify records
SELECT * FROM doctor;

-- Insert patient records

INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Rahul Joseph', '2001-05-12', '9000000001', 'A+'),
('Meera Thomas', '2005-08-20', '9000000002', 'O+');

-- Verify records
SELECT * FROM patient;

-- Insert appointment records
-- Status is omitted to test the DEFAULT value.

INSERT INTO appointment
(doctor_id, patient_id, appointment_date, appointment_time)
VALUES
(1, 1, '2026-12-08', '10:00:00'),
(2, 2, '2026-12-08', '11:30:00');

-- Verify records
SELECT * FROM appointment;

-- Experiment 1: Foreign key violation
-- Expected error: Department ID 99 does not exist.

INSERT INTO doctor
(registration_number, doctor_name, specialization,
 email, department_id)
VALUES
('REG103', 'Dr. Anil George', 'Orthopedic',
 'anil@example.com', 99);

 -- Experiment 2: CHECK constraint violation
-- Expected error: C+ is not a valid blood group.

INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Anjali Roy', '2002-04-10', '9000000003', 'C+');

-- Experiment 3: UNIQUE constraint violation
-- Expected error: Phone number already exists.

INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('David Mathew', '2000-03-15', '9000000001', 'B+');

-- Experiment 4: NOT NULL constraint violation
-- Expected error: Doctor name cannot be NULL.

INSERT INTO doctor
(registration_number, doctor_name, specialization,
 email, department_id)
VALUES
('REG104', NULL, 'Cardiologist',
 'doctor4@example.com', 1);
