
-- Activity 10: Comparison operators

USE college_db;

-- 1. CGPA greater than 8.0

SELECT * FROM Students
WHERE CGPA > 8.0;

-- 2. CGPA less than 6.0

SELECT * FROM Students
WHERE CGPA < 6.0;

-- 3. CGPA equal to 8.5

SELECT * FROM Students
WHERE CGPA = 8.5;

-- 4. CGPA not equal to 7.0

SELECT * FROM Students
WHERE CGPA <> 7.0;

-- 5. CGPA greater than or equal to 7.0

SELECT * FROM Students
WHERE CGPA >= 7.0;

-- 6. CGPA less than or equal to 6.5

SELECT * FROM Students
WHERE CGPA <= 6.5;

-- 7. Programme fee greater than 5000

SELECT * FROM TrainingPrograms
WHERE Fee > 5000;

-- 8. Registration score less than 50

SELECT * FROM Registrations
WHERE Score < 50;
