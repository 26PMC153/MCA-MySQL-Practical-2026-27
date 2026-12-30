
-- Activity 9: DISTINCT

USE college_db;

-- 1. Different departments

SELECT DISTINCT Department
FROM Students;

-- 2. Different cities

SELECT DISTINCT City
FROM Students;

-- 3. Different registration statuses

SELECT DISTINCT Status
FROM Registrations;

-- 4. Different semesters

SELECT DISTINCT Semester
FROM Students;

-- 5. Unique combinations of department and city

SELECT DISTINCT Department, City
FROM Students;

-- 6. Different training programmes
-- in which students have registered

SELECT DISTINCT p.ProgramName
FROM TrainingPrograms p
JOIN Registrations r
ON p.ProgramID = r.ProgramID;
