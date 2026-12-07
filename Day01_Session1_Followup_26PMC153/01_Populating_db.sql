/*
--------------------------------------------------
Course       : MCA Sem 2
Session      : Day 01 - MySQL Basics
Topic        : Managing and Querying the college database
Purpose      : Populating the database
Author       : Sreebhavya
Date         : 04-12-2026
--------------------------------------------------
*/

USE college_db;

-- insert new department and building to department table 
INSERT INTO department(department_name, building)
VALUES
('Science', 'Block C'),
('Arts', 'Block D');

-- insert new students 
INSERT INTO student(student_name, email, age, admission_date, department_id)
VALUES
('Priya Sharma', 'priya@gmail.com', 19, '2026-06-15', 1),
('Rahul Nair', 'rahul@gmail.com', 22, '2025-06-01', 2),
('Amit Singh', 'amit@gmail.com', 18, '2026-06-20', 3),
('Meera Joseph', 'meera@gmail.com', 20, '2026-07-10', 1);

-- insert new courses
INSERT INTO course(course_name, course_code, course_duration, course_fee, course_status)
VALUES
('BSc Computer Science', 'CS101', 3, 45000.00, 'Active'),
('BCom', 'CM101', 3, 30000.00, 'Active'),
('BA English', 'EN101', 3, 25000.00, 'Inactive');

SELECT * from department;
SELECT * from student;
SELECT * from course;