
-- Q16: Create temp_test table

CREATE TABLE temp_test (
    id INT PRIMARY KEY,
    note VARCHAR(50)
);

-- Insert one record.

INSERT INTO temp_test
VALUES (1, 'MySQL testing');

-- Display the record.

SELECT * FROM temp_test;

-- Drop the table.

DROP TABLE temp_test;

-- Verify table deletion.

SHOW TABLES;


-- Q17: Drop department_copy only if it exists

DROP TABLE IF EXISTS department_copy;

-- Explanation:
-- IF EXISTS prevents an error when the table
-- does not exist.
-- It is useful when running a script multiple times.


-- Q18: Why DROP TABLE department fails

-- Do not execute this statement:
-- DROP TABLE department;

-- Explanation:
-- The student table has a FOREIGN KEY referencing department.
--
-- Safe steps:
-- 1. Back up important data.
-- 2. Identify the foreign key name using SHOW CREATE TABLE student.
-- 3. Drop the foreign key constraint from student.
-- 4. Drop the department table if it is no longer needed.
-- 5. Recreate the relationship if required.
