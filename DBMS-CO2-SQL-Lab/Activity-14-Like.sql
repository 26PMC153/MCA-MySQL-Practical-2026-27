
-- Activity 14: LIKE operator

USE college_db;

-- 1. Names beginning with A

SELECT * FROM Students
WHERE StudentName LIKE 'A%';

-- 2. Names ending with a

SELECT * FROM Students
WHERE StudentName LIKE '%a';

-- 3. Names containing 'an'

SELECT * FROM Students
WHERE StudentName LIKE '%an%';

-- 4. Names having 'a' as second character

SELECT * FROM Students
WHERE StudentName LIKE '_a%';

-- 5. Programme names containing Java

SELECT * FROM TrainingPrograms
WHERE ProgramName LIKE '%Java%';

-- 6. Names containing exactly five characters

SELECT * FROM Students
WHERE StudentName LIKE '_____';
