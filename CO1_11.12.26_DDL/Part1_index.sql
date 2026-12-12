USE college_db;

SHOW TABLES;

DESCRIBE student;
DESCRIBE department;
DESCRIBE course;


-- Q1: Create index on student_name

CREATE INDEX idx_student_name
ON student(student_name);

SHOW INDEX FROM student;



-- Q2: Create unique index on course_code

-- First, test inserting duplicate course codes.
-- The manual requires course_code to be UNIQUE.
-- Therefore, the duplicate INSERT should fail.

INSERT INTO course
(course_name, course_code, duration, fee)
VALUES
('Python', 'CS101', 6, 5000);

INSERT INTO course
(course_name, course_code, duration, fee)
VALUES
('Java', 'CS101', 6, 6000);

-- Expected error:
-- Duplicate entry 'CS101' for key 'course_code'

-- Create the requested unique index.
CREATE UNIQUE INDEX idx_course_code
ON course(course_code);

SHOW INDEX FROM course;

-- Q3: Create composite index

CREATE INDEX idx_dept_status
ON student(department_id, status);

SHOW INDEX FROM student;

-- Explanation:
-- A composite index improves searching when a query
-- uses both department_id and status columns.


-- Q4: Drop student_name index

DROP INDEX idx_student_name
ON student;

SHOW INDEX FROM student;

-- Verify idx_student_name is no longer displayed.


-- Q5: PRIMARY KEY vs UNIQUE INDEX

-- PRIMARY KEY:
-- 1. Only one PRIMARY KEY is allowed per table.
-- 2. NULL values are not allowed.
--
-- UNIQUE INDEX:
-- 1. Multiple UNIQUE indexes are allowed per table.
-- 2. Multiple NULL values are allowed in MySQL.
