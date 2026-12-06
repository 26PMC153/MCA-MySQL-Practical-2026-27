CREATE DATABASE citycare_db;

USE citycare_db;

-- TABLE 1: DEPARTMENT
-- Stores the details of hospital departments.
CREATE TABLE department (
   -- Automatically generated unique department ID
    department_id INT AUTO_INCREMENT PRIMARY KEY,

    -- Department name is mandatory and must be unique
    department_name VARCHAR(100) NOT NULL UNIQUE,

    -- Stores the floor number where the department is located
    floor_number INT NOT NULL
);

-- TABLE 2: DOCTOR
-- Stores doctor details and their department information.

CREATE TABLE doctor (

    -- Automatically generated unique doctor ID
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,

    -- Unique medical registration number of each doctor
    registration_number VARCHAR(30) NOT NULL UNIQUE,
     -- Full name of the doctor; cannot be NULL
    doctor_name VARCHAR(100) NOT NULL,

    -- Specialization of the doctor
    specialization VARCHAR(100) NOT NULL,

    -- Doctor's email address; must be unique
    email VARCHAR(100) NOT NULL UNIQUE,

    -- Department ID connecting the doctor to a department
    department_id INT NOT NULL,

    -- Foreign key establishes the relationship with department table
    FOREIGN KEY (department_id)
    REFERENCES department(department_id)
);

-- TABLE 3: PATIENT
-- Stores patient personal and medical information.

CREATE TABLE patient (

    -- Automatically generated unique patient ID
    patient_id INT AUTO_INCREMENT PRIMARY KEY,

    -- Full name of the patient; mandatory field
    patient_name VARCHAR(100) NOT NULL,

    -- Stores the patient's date of birth
    date_of_birth DATE NOT NULL,

    -- Phone number must be provided and cannot be duplicated
    phone_number VARCHAR(15) NOT NULL UNIQUE,

    -- Stores the patient's blood group
    blood_group VARCHAR(3) NOT NULL,

    -- CHECK constraint allows only standard blood groups
    CHECK (
        blood_group IN
        ('A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-')
    )

);

-- TABLE 4: APPOINTMENT
-- Stores appointment details of patients and doctors.

CREATE TABLE appointment (

    -- Automatically generated unique appointment ID
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,

    -- Stores both appointment date and time
    appointment_datetime DATETIME NOT NULL,

    -- Doctor ID identifies the doctor attending the appointment
    doctor_id INT NOT NULL,

    -- Patient ID identifies the patient attending the appointment
    patient_id INT NOT NULL,

    -- Appointment status defaults to Scheduled
    status VARCHAR(20) NOT NULL DEFAULT 'Scheduled',

    -- Foreign key connects appointment with doctor table
    FOREIGN KEY (doctor_id)
    REFERENCES doctor(doctor_id),

    -- Foreign key connects appointment with patient table
    FOREIGN KEY (patient_id)
    REFERENCES patient(patient_id),

    -- Only the specified appointment statuses are allowed
    CHECK (
        status IN ('Scheduled', 'Completed', 'Cancelled')
    )

);

SHOW TABLES;

DESCRIBE department;
DESCRIBE doctor;
DESCRIBE patient;
DESCRIBE appointment;

INSERT INTO department (department_name, floor_number)
VALUES
('Cardiology', 2),
('Pediatrics', 3);

INSERT INTO doctor
(registration_number, doctor_name, specialization, email, department_id)
VALUES
('MED101', 'Dr. Arun Kumar', 'Cardiologist',
 'arun@gmail.com', 1),

('MED102', 'Dr. Anjali Menon', 'Pediatrician',
 'anjali@gmail.com', 2);
 
 INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Rahul Nair', '1995-05-12', '9876543210', 'A+'),

('Meera Thomas', '2000-08-20', '9876543211', 'O-');

INSERT INTO appointment
(appointment_datetime, doctor_id, patient_id)
VALUES
('2026-12-10 10:00:00', 1, 1),

('2026-12-11 11:30:00', 2, 2);

SELECT * FROM department;

-- Expected error: Foreign key constraint violation
INSERT INTO doctor
(registration_number, doctor_name, specialization, email, department_id)
VALUES
('MED103', 'Dr. Rahul', 'Neurologist',
 'rahul@gmail.com', 99);
 
 -- Expected error: CHECK constraint violation
INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('John Mathew', '1998-04-15', '9876543212', 'C+');

-- Expected error: Duplicate entry for unique phone number
INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Akhil Raj', '1997-06-10', '9876543210', 'B+');

-- Expected error: NOT NULL constraint violation
INSERT INTO doctor
(registration_number, specialization, email, department_id)
VALUES
('MED104', 'Dermatologist', 'doctor104@gmail.com', 1);

SELECT
    doctor.doctor_name,
    doctor.specialization,
    department.department_name
FROM doctor
JOIN department
ON doctor.department_id = department.department_id;

SELECT
    appointment.appointment_id,
    patient.patient_name,
    doctor.doctor_name,
    appointment.appointment_datetime,
    appointment.status
FROM appointment
JOIN patient
ON appointment.patient_id = patient.patient_id
JOIN doctor
ON appointment.doctor_id = doctor.doctor_id;