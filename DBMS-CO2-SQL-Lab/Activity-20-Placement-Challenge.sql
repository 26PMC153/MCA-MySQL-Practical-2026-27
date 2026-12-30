
-- Activity 20: Placement Officer's Report

USE college_db;

-- 1. Display all students belonging to MCA and MBA

SELECT * FROM Students
WHERE Department IN ('MCA', 'MBA');


-- 2. Identify students with CGPA above 8.0

SELECT * FROM Students
WHERE CGPA > 8.0;


-- 3. Students whose CGPA is higher than
-- every student in the BCA department

SELECT * FROM Students
WHERE CGPA > ALL (
    SELECT CGPA
    FROM Students
    WHERE Department = 'BCA'
);


-- 4. Display students from selected cities

SELECT * FROM Students
WHERE City IN ('Kottayam', 'Idukki', 'Ernakulam');


-- 5. Names starting with A and CGPA above 7.0

SELECT * FROM Students
WHERE StudentName LIKE 'A%'
AND CGPA > 7.0;


-- 6. CGPA between 7.0 and 9.0,
-- excluding students from Kottayam

SELECT * FROM Students
WHERE CGPA BETWEEN 7.0 AND 9.0
AND City <> 'Kottayam';


-- 7. Students who completed training
-- and obtained scores above 75

SELECT s.StudentID, s.StudentName,
       r.Status, r.Score
FROM Students s
JOIN Registrations r
ON s.StudentID = r.StudentID
WHERE r.Status = 'Completed'
AND r.Score > 75;


-- 8. Students who have not received training scores

SELECT * FROM Registrations
WHERE Score IS NULL;


-- 9. Calculate training fee after 10% discount

SELECT ProgramName, Fee,
       Fee * 0.90 AS Discounted_Fee
FROM TrainingPrograms;


-- 10. Insert eligible students into ScholarshipStudents

INSERT INTO ScholarshipStudents
(StudentID, StudentName, Department, CGPA)
SELECT s.StudentID, s.StudentName,
       s.Department, s.CGPA
FROM Students s
WHERE s.CGPA >= 8.0
AND NOT EXISTS (
    SELECT 1
    FROM ScholarshipStudents ss
    WHERE ss.StudentID = s.StudentID
);

-- Verify scholarship records

SELECT * FROM ScholarshipStudents;


-- 11. Update selected registration status

UPDATE Registrations
SET Status = 'Completed'
WHERE RegistrationID = 302;

SELECT * FROM Registrations
WHERE RegistrationID = 302;


-- 12. Delete cancelled registrations

DELETE FROM Registrations
WHERE Status = 'Cancelled';

SELECT * FROM Registrations;


-- 13. Demonstrate COMMIT

START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = Fee + 500
WHERE ProgramID = 201;

SELECT * FROM TrainingPrograms
WHERE ProgramID = 201;

COMMIT;

-- Verify committed change

SELECT * FROM TrainingPrograms
WHERE ProgramID = 201;


-- 14. Demonstrate ROLLBACK

START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = 10000
WHERE ProgramID = 204;

-- Display temporary modified fee

SELECT * FROM TrainingPrograms
WHERE ProgramID = 204;

-- Undo the update

ROLLBACK;

-- Verify original fee

SELECT * FROM TrainingPrograms
WHERE ProgramID = 204;
