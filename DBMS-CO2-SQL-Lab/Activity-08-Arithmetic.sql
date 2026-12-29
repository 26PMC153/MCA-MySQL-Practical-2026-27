
-- Activity 8: Arithmetic operators

USE college_db;

-- 1. Add Rs.500 administrative charge

SELECT ProgramName,
       Fee,
       Fee + 500 AS Revised_Fee
FROM TrainingPrograms;

-- 2. Increase fee by 10%

SELECT ProgramName,
       Fee,
       Fee * 1.10 AS Increased_Fee
FROM TrainingPrograms;

-- 3. Apply 15% discount

SELECT ProgramName,
       Fee,
       Fee * 0.85 AS Discounted_Fee
FROM TrainingPrograms;

-- 4. Multiply CGPA by 10

SELECT StudentName,
       CGPA,
       CGPA * 10 AS Percentage_Equivalent
FROM Students;

-- 5. Difference between CGPA and 8.0

SELECT StudentName,
       CGPA,
       CGPA - 8.0 AS CGPA_Difference
FROM Students;

-- 6. Add 5 bonus marks to score

SELECT RegistrationID,
       Score,
       Score + 5 AS Bonus_Score
FROM Registrations;

-- 7. Deduct Rs.1000 advance payment

SELECT ProgramName,
       Fee,
       Fee - 1000 AS Remaining_Fee
FROM TrainingPrograms;
