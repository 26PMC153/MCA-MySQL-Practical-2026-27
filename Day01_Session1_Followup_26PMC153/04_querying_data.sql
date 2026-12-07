/*
--------------------------------------------------
Course       : MCA Sem 2
Session      : Day 01 - MySQL Basics
Topic        : Managing and Querying the college database
Purpose      : Querying Data
Author       : Sreebhavya
Date         : 04-12-2026
--------------------------------------------------
*/

use college_db;

-- Basic filtering with AND/OR
SELECT * FROM student 
WHERE age >= 20 AND department_id = 1;

-- With LIKE find whose email ends with @gmail.com
SELECT * FROM student 
WHERE email LIKE '%@gmail.com';

-- Sorting by admission_date
SELECT * FROM student 
ORDER BY admission_date DESC;

-- Aggregation (COUNT, AVG)
SELECT COUNT(*) AS total_students 
FROM student;

SELECT AVG(age) AS average_age 
FROM student;

-- Grouping data (GROUP BY)
SELECT department_id, COUNT(*) AS student_count 
FROM student 
GROUP BY department_id;

-- Joining tables (INNER JOIN)
SELECT s.student_name, s.email, d.department_name 
FROM student s 
INNER JOIN department d ON s.department_id = d.department_id;