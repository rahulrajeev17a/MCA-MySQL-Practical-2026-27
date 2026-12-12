
# Session 1 – Scenario-Based Exercise

## CityCare Hospital Database

**Name:** Rahul Rajeev  
**Register Number:** 26PMC143

## Objective

To design and implement a relational database for
CityCare Hospital using appropriate data types,
relationships and SQL constraints.

## Software Used

- MySQL Community Server
- MySQL Workbench
- Git and GitHub

## Problem Statement

CityCare Hospital currently uses paper files and
spreadsheets to maintain hospital records. This
causes difficulties in record management and
appointment scheduling.

The proposed database manages departments, doctors,
patients and appointments in an organized manner.

## Practical Activities

1. Create the citycare_db database.
2. Identify the four main entities.
3. Create tables using appropriate data types.
4. Establish relationships using foreign keys.
5. Implement suitable database constraints.
6. Verify table structures using SHOW TABLES and DESCRIBE.
7. Insert two sample records into each table.
8. Test database constraints using invalid records.

## Tables Created

| Table | Description |
|---|---|
| `department` | Stores department names and floor numbers. |
| `doctor` | Stores doctor details, registration numbers, specialization and department information. |
| `patient` | Stores patient details, date of birth, phone number and blood group. |
| `appointment` | Stores appointment date, time, doctor, patient and status. |

## Relationships

| Relationship | Cardinality |
|---|---|
| Department - Doctor | One-to-Many |
| Doctor - Appointment | One-to-Many |
| Patient - Appointment | One-to-Many |

## Constraints Implemented

| Constraint | Purpose |
|---|---|
| PRIMARY KEY | Uniquely identifies each record. |
| AUTO_INCREMENT | Automatically generates unique IDs. |
| NOT NULL | Prevents NULL values in mandatory fields. |
| UNIQUE | Prevents duplicate values. |
| FOREIGN KEY | Maintains relationships between tables. |
| CHECK | Restricts blood groups and appointment status. |
| DEFAULT | Automatically sets appointment status to Scheduled. |

## Data Population

Two sample records are provided for each table
to test the database structure and relationships.

| Table | Number of Sample Records |
|---|---|
| department | 2 |
| doctor | 2 |
| patient | 2 |
| appointment | 2 |

## Constraint Testing

### Experiment 1 – Foreign Key Violation

**Test:** Insert a doctor with a department ID
that does not exist.

**Expected Error Code:** 1452

**Reason:** The specified department ID is not
available in the department table.

### Experiment 2 – CHECK Constraint Violation

**Test:** Insert a patient with an invalid
blood group, C+.

**Expected Error Code:** 3819

**Reason:** The blood group does not satisfy
the CHECK constraint.

### Experiment 3 – UNIQUE Constraint Violation

**Test:** Insert a patient with an existing
phone number.

**Expected Error Code:** 1062

**Reason:** The phone number must be unique.

### Experiment 4 – NOT NULL Constraint Violation

**Test:** Insert a doctor with a NULL name.

**Expected Error Code:** 1048

**Reason:** The doctor_name column does not
allow NULL values.

## Constraint Testing Summary

| Experiment | Constraint | Expected Error Code |
|---|---|---|
| Invalid department ID | FOREIGN KEY | 1452 |
| Invalid blood group | CHECK | 3819 |
| Duplicate phone number | UNIQUE | 1062 |
| NULL doctor name | NOT NULL | 1048 |

## Concepts Learned

- Scenario-based database design
- Entity identification
- Selection of appropriate data types
- CREATE DATABASE
- CREATE TABLE
- SHOW TABLES
- DESCRIBE
- INSERT INTO
- SELECT
- PRIMARY KEY
- FOREIGN KEY
- NOT NULL
- UNIQUE
- CHECK
- DEFAULT
- AUTO_INCREMENT
- One-to-many relationships
- Referential integrity
- Constraint testing

## Learning Outcome

Understood how to convert a real-world hospital
scenario into a relational database, establish
relationships between tables and implement
appropriate constraints to maintain data accuracy,
consistency and referential integrity.
