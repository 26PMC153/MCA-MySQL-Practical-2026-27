
-- Activity 7: Simple SELECT statements

USE college_db;

-- 1. Display all students

SELECT * FROM Students;

-- 2. Display all training programmes

SELECT * FROM TrainingPrograms;

-- 3. Display all registrations

SELECT * FROM Registrations;

-- 4. Display student name, department and CGPA

SELECT StudentName, Department, CGPA
FROM Students;

-- 5. Display programme name and fee

SELECT ProgramName, Fee
FROM TrainingPrograms;

-- 6. Display registration details

SELECT StudentID, ProgramID, Status
FROM Registrations;

-- 7. Display student names and CGPA using aliases

SELECT StudentName AS Name,
       CGPA AS Grade
FROM Students;
