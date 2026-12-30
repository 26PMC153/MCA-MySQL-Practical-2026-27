
-- Activity 18: NOT operator

USE college_db;

-- 1. Students who do not belong to MCA

SELECT * FROM Students
WHERE NOT Department = 'MCA';

-- 2. Registrations that are not Cancelled

SELECT * FROM Registrations
WHERE NOT Status = 'Cancelled';

-- 3. Students whose CGPA is not between 6.0 and 8.0

SELECT * FROM Students
WHERE CGPA NOT BETWEEN 6.0 AND 8.0;

-- 4. Students who are not from Kottayam or Idukki

SELECT * FROM Students
WHERE City NOT IN ('Kottayam', 'Idukki');

-- 5. Programmes whose fees are not between 3000 and 8000

SELECT * FROM TrainingPrograms
WHERE Fee NOT BETWEEN 3000 AND 8000;
