
-- Activity 13: ALL operator

USE college_db;

-- 1. Students whose CGPA is greater than
-- ALL students in the BCA department

SELECT * FROM Students
WHERE CGPA > ALL (
    SELECT CGPA
    FROM Students
    WHERE Department = 'BCA'
);

-- 2. Registrations whose score is greater than
-- ALL scores in programme 201

SELECT * FROM Registrations
WHERE Score > ALL (
    SELECT Score
    FROM Registrations
    WHERE ProgramID = 201
    AND Score IS NOT NULL
);

-- 3. Programmes whose fees are greater than
-- ALL programmes conducted by John

SELECT * FROM TrainingPrograms
WHERE Fee > ALL (
    SELECT Fee
    FROM TrainingPrograms
    WHERE Trainer = 'John'
);
