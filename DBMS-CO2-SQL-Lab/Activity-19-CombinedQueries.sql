
-- Activity 19: Combined logical operators

USE college_db;

-- 1. MCA students with CGPA above 8.0
-- and semester 2 or 4

SELECT * FROM Students
WHERE Department = 'MCA'
AND CGPA > 8.0
AND (Semester = 2 OR Semester = 4);


-- 2. MCA or MBA students with CGPA above 7.5

SELECT * FROM Students
WHERE (Department = 'MCA' OR Department = 'MBA')
AND CGPA > 7.5;


-- 3. Completed with score above 70
-- OR Registered with score above 80

SELECT * FROM Registrations
WHERE (Status = 'Completed' AND Score > 70)
OR (Status = 'Registered' AND Score > 80);


-- 4. Students not from Kottayam
-- and CGPA above 7.0

SELECT * FROM Students
WHERE City <> 'Kottayam'
AND CGPA > 7.0;


-- 5. CGPA between 7.0 and 9.0
-- and department MCA or MBA

SELECT * FROM Students
WHERE CGPA BETWEEN 7.0 AND 9.0
AND (Department = 'MCA' OR Department = 'MBA');
