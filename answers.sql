-- ==========================================
-- WEEK 8 ASSIGNMENT
-- Database Management System (MySQL)
-- Use Case: Clinic Booking System
-- ==========================================

-- 1) Create Database
CREATE DATABASE IF NOT EXISTS clinic_booking;
USE clinic_booking;

-- Drop tables if re-running script
DROP TABLE IF EXISTS AppointmentServices;
DROP TABLE IF EXISTS Appointments;
DROP TABLE IF EXISTS Services;
DROP TABLE IF EXISTS Doctors;
DROP TABLE IF EXISTS Patients;

-- ==========================================
-- 2) Patients Table
-- Stores information about patients
-- ==========================================
CREATE TABLE Patients (
    PatientID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Phone VARCHAR(15) UNIQUE NOT NULL,
    Email VARCHAR(100) UNIQUE,
    DateOfBirth DATE NOT NULL
);

-- ==========================================
-- 3) Doctors Table
-- One doctor can have many appointments (1:N)
-- ==========================================
CREATE TABLE Doctors (
    DoctorID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Specialty VARCHAR(100) NOT NULL,
    Phone VARCHAR(15) UNIQUE NOT NULL
);

-- ==========================================
-- 4) Services Table
-- List of clinic services (consultation, lab test, etc.)
-- Many-to-Many with appointments
-- ==========================================
CREATE TABLE Services (
    ServiceID INT AUTO_INCREMENT PRIMARY KEY,
    ServiceName VARCHAR(100) NOT NULL UNIQUE,
    Cost DECIMAL(10,2) NOT NULL
);

-- ==========================================
-- 5) Appointments Table
-- Links patients to doctors
-- A patient can book many appointments, a doctor can handle many appointments
-- ==========================================
CREATE TABLE Appointments (
    AppointmentID INT AUTO_INCREMENT PRIMARY KEY,
    PatientID INT NOT NULL,
    DoctorID INT NOT NULL,
    AppointmentDate DATETIME NOT NULL,
    Status ENUM('Scheduled', 'Completed', 'Cancelled') DEFAULT 'Scheduled',
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- ==========================================
-- 6) AppointmentServices Table
-- Junction table for Many-to-Many: Appointments <-> Services
-- ==========================================
CREATE TABLE AppointmentServices (
    AppointmentServiceID INT AUTO_INCREMENT PRIMARY KEY,
    AppointmentID INT NOT NULL,
    ServiceID INT NOT NULL,
    Quantity INT DEFAULT 1,
    FOREIGN KEY (AppointmentID) REFERENCES Appointments(AppointmentID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (ServiceID) REFERENCES Services(ServiceID)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- ==========================================
-- 7) Sample Data (optional for testing)
-- ==========================================
INSERT INTO Patients (FirstName, LastName, Phone, Email, DateOfBirth) VALUES
('Alice', 'Brown', '0712345678', 'alice.brown@example.com', '1995-03-12'),
('Bob', 'Smith', '0723456789', 'bob.smith@example.com', '1988-07-24');

INSERT INTO Doctors (FirstName, LastName, Specialty, Phone) VALUES
('Sarah', 'Johnson', 'Pediatrics', '0798765432'),
('David', 'Miller', 'Cardiology', '0787654321');

INSERT INTO Services (ServiceName, Cost) VALUES
('General Consultation', 2000.00),
('Blood Test', 1500.00),
('X-Ray', 3000.00);

INSERT INTO Appointments (PatientID, DoctorID, AppointmentDate, Status) VALUES
(1, 1, '2025-09-20 10:00:00', 'Scheduled'),
(2, 2, '2025-09-21 14:30:00', 'Scheduled');

INSERT INTO AppointmentServices (AppointmentID, ServiceID, Quantity) VALUES
(1, 1, 1),
(1, 2, 1),
(2, 3, 1);

-- ==========================================
-- 8) Verification Queries
-- ==========================================
SELECT * FROM Patients;
SELECT * FROM Doctors;
SELECT * FROM Services;
SELECT * FROM Appointments;
SELECT * FROM AppointmentServices;
