
-- Activity 17: OR operator

USE college_db;

-- 1. Students belonging to MCA or MBA

SELECT * FROM Students
WHERE Department = 'MCA'
OR Department = 'MBA';

-- 2. Students from Kottayam or Idukki

SELECT * FROM Students
WHERE City = 'Kottayam'
OR City = 'Idukki';

-- 3. CGPA above 8.5 or semester 4

SELECT * FROM Students
WHERE CGPA > 8.5
OR Semester = 4;

-- 4. Registrations with Registered or Completed status

SELECT * FROM Registrations
WHERE Status = 'Registered'
OR Status = 'Completed';
