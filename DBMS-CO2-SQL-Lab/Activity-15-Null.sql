
-- Activity 15: NULL conditions

USE college_db;

-- Make city NULL for student 110

UPDATE Students
SET City = NULL
WHERE StudentID = 110;

-- Ensure a registration has NULL score

UPDATE Registrations
SET Score = NULL
WHERE RegistrationID = 302;

-- 1. Students whose city is NULL

SELECT * FROM Students
WHERE City IS NULL;

-- 2. Students whose city is NOT NULL

SELECT * FROM Students
WHERE City IS NOT NULL;

-- 3. Registrations whose score is NULL

SELECT * FROM Registrations
WHERE Score IS NULL;

-- 4. Registrations whose score is NOT NULL

SELECT * FROM Registrations
WHERE Score IS NOT NULL;

-- 5. Students whose CGPA is NULL

SELECT * FROM Students
WHERE CGPA IS NULL;
