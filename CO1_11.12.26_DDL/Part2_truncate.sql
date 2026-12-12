
-- Q13: Create a copy of department table

CREATE TABLE department_copy AS
SELECT * FROM department;

-- Insert three records.

INSERT INTO department_copy
VALUES
(9001, 'Computer Science', 'Block A'),
(9002, 'Commerce', 'Block B'),
(9003, 'Mathematics', 'Block C');

-- Display records before truncation.

SELECT * FROM department_copy;

-- Remove all records.

TRUNCATE TABLE department_copy;

-- Verify that the table is empty.

SELECT COUNT(*) AS total_records
FROM department_copy;

-- Expected output:
-- total_records = 0


-- Q14: Difference between TRUNCATE and DELETE

-- TRUNCATE:
-- 1. Faster because it removes all rows at once.
-- 2. Cannot use WHERE clause.
-- 3. Resets AUTO_INCREMENT.
-- 4. Cannot normally be rolled back.

-- DELETE:
-- 1. Removes records individually.
-- 2. Supports WHERE clause.
-- 3. Does not automatically reset AUTO_INCREMENT.
-- 4. Can be rolled back using a transaction
--    when using InnoDB.


-- Q15: Test TRUNCATE on department

TRUNCATE TABLE department;

-- Expected error:
-- ERROR 1701 (42000):
-- Cannot truncate a table referenced in a foreign key constraint.

-- Explanation:
-- student.department_id references department.department_id.
-- Therefore, MySQL prevents truncating the parent table.

-- Safe workaround:
-- First, handle the dependent student records.
-- Remove or update the foreign key constraint if necessary.
-- Then truncate the department table.
-- Recreate the foreign key after ensuring valid relationships.
