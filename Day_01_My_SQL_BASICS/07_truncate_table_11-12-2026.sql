USE college_db;

-- Q13. Create a copy of the department table

CREATE TABLE department_copy AS
SELECT * FROM department;

-- Insert three additional records

INSERT INTO department_copy
(department_id, department_name)
VALUES
(101, 'Mathematics'),
(102, 'Physics'),
(103, 'Chemistry');

-- Verify records before truncating

SELECT * FROM department_copy;

-- Remove all records from the copied table

TRUNCATE TABLE department_copy;

SELECT COUNT(*) FROM department_copy;


-- Q15. Test TRUNCATE with foreign key

-- Verify foreign key relationship

SHOW CREATE TABLE student;

-- Verify foreign key checks are enabled

SELECT @@FOREIGN_KEY_CHECKS;

-- Expected Error 1701:
-- Cannot truncate a table referenced
-- in a foreign key constraint.

TRUNCATE TABLE department;