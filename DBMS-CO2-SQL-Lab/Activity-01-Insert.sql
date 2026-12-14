
-- CO2: DATABASE SETUP

CREATE DATABASE IF NOT EXISTS college_db;

USE college_db;

-- Table 1: Students

CREATE TABLE IF NOT EXISTS Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(60) NOT NULL,
    Gender VARCHAR(10),
    Department VARCHAR(30),
    Semester INT,
    CGPA DECIMAL(3,2),
    City VARCHAR(50)
);

-- Table 2: Training Programs

CREATE TABLE IF NOT EXISTS TrainingPrograms (
    ProgramID INT PRIMARY KEY,
    ProgramName VARCHAR(100) NOT NULL,
    Trainer VARCHAR(60),
    Fee DECIMAL(10,2),
    Duration INT
);

-- Table 3: Registrations

CREATE TABLE IF NOT EXISTS Registrations (
    RegistrationID INT PRIMARY KEY,
    StudentID INT,
    ProgramID INT,
    RegistrationDate DATE,
    Status VARCHAR(20),
    Score DECIMAL(5,2),
    FOREIGN KEY (StudentID)
        REFERENCES Students(StudentID),
    FOREIGN KEY (ProgramID)
        REFERENCES TrainingPrograms(ProgramID)
);

-- Table 4: ScholarshipStudents

CREATE TABLE IF NOT EXISTS ScholarshipStudents (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(60),
    Department VARCHAR(30),
    CGPA DECIMAL(3,2)
);

-- Verify tables

SHOW TABLES;
