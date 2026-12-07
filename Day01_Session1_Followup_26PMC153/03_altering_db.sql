/*
--------------------------------------------------
Course       : MCA Sem 2
Session      : Day 01 - MySQL Basics
Topic        : Managing and Querying the college database
Purpose      : Altering Table Structure
Author       : Sreebhavya
Date         : 04-12-2026
--------------------------------------------------
*/

use college_db;

-- Add a column
ALTER TABLE student 
ADD phone_number VARCHAR(15);
-- Display output 
SELECT * FROM student;

-- Modify a column
ALTER TABLE student 
MODIFY student_name VARCHAR(100);
-- Display output 
SELECT * FROM student;

-- Drop a column
ALTER TABLE department 
DROP COLUMN building;
-- Display output 
SELECT * FROM department;