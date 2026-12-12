-- Select the database
USE college_db;

-- Q16. Create and drop a test table

-- Create a test table
CREATE TABLE IF NOT EXISTS temp_test
(
    id INT PRIMARY KEY,
    note VARCHAR(50)
);

-- Check existing records
SELECT * FROM temp_test;

-- Insert one record
-- Execute only if ID 1 does not already exist.
INSERT INTO temp_test (id, note)
VALUES (1, 'Testing DROP TABLE');

-- Verify inserted record
SELECT * FROM temp_test;

-- Drop the test table
DROP TABLE temp_test;

-- Verify table removal
-- Expected result: temp_test no longer exists.
SHOW TABLES;


-- Q17. Drop department_copy only if it exists

DROP TABLE IF EXISTS department_copy;

-- Verify table removal
-- Expected result: department_copy no longer exists.
SHOW TABLES;
