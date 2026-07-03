CREATE DATABASE BrightSmiles;
GO

USE BrightSmiles;
GO


CREATE TABLE Patients(
    PatientId INT PRIMARY KEY IDENTITY(1,1),
    FullName VARCHAR(100),
    Gender VARCHAR(10),
    Phone VARCHAR(20),
    Address VARCHAR(200),
    DateBirth DATE
);


CREATE TABLE Dentists(
    DentistId INT PRIMARY KEY IDENTITY(1,1),
    FullName VARCHAR(100),
    Specialization VARCHAR(100),
    Phone VARCHAR(20),
    Email VARCHAR(100)
);


CREATE TABLE Appointments(
    AppointmentId INT PRIMARY KEY IDENTITY(1,1),
    PatientId INT,
    DentistId INT,
    AppointmentDate DATETIME,
    Status VARCHAR(20),

    FOREIGN KEY (PatientId) REFERENCES Patients(PatientId),
    FOREIGN KEY (DentistId) REFERENCES Dentists(DentistId)
);


CREATE TABLE Treatments(
    TreatmentId INT PRIMARY KEY IDENTITY(1,1),
    AppointmentId INT,
    TreatmentName VARCHAR(100),
    Description VARCHAR(200),
    Cost DECIMAL(10,2),

    FOREIGN KEY (AppointmentId) REFERENCES Appointments(AppointmentId)
);

CREATE TABLE Payments(
    PaymentId INT PRIMARY KEY IDENTITY(1,1),
    PatientId INT,
    TreatmentId INT,
    Amount DECIMAL(10,2),
    PaymentDate DATE,
    PaymentMethod VARCHAR(50),

    FOREIGN KEY (PatientId) REFERENCES Patients(PatientId),
    FOREIGN KEY (TreatmentId) REFERENCES Treatments(TreatmentId)
);

CREATE TABLE Users(
    UserId INT PRIMARY KEY IDENTITY(1,1),
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    Password VARCHAR(100) NOT NULL,
    Role VARCHAR(20) NOT NULL CHECK (Role IN ('Admin', 'User'))
);

CREATE TABLE Admins(
    AdminId INT PRIMARY KEY IDENTITY(1,1),
    UserId INT NOT NULL UNIQUE,
    AdminTitle VARCHAR(100) DEFAULT 'System Admin',

    FOREIGN KEY (UserId) REFERENCES Users(UserId)
);

INSERT INTO Patients (FullName, Gender, Phone, Address, DateBirth)
VALUES 
('Ibrahim Ali', 'Male', '615123456', 'Mogadishu', '2002-05-10'),
('Amina Hassan', 'Female', '617987654', 'Hodan', '2000-11-22'),
('Yusuf Mohamed', 'Male', '615334455', 'Wadajir', '1998-03-15');


INSERT INTO Dentists (FullName, Specialization, Phone, Email)
VALUES
('Dr Ahmed Ali', 'Orthodontist', '611223344', 'ahmed@gmail.com'),
('Dr Sahra Noor', 'General Dentist', '612334455', 'sahra@gmail.com');

INSERT INTO Appointments (PatientId, DentistId, AppointmentDate, Status)
VALUES
(1, 1, '2026-06-25 10:00:00', 'Scheduled'),
(2, 2, '2026-06-26 12:00:00', 'Completed'),
(3, 1, '2026-06-27 09:30:00', 'Scheduled');

INSERT INTO Treatments (AppointmentId, TreatmentName, Description, Cost)
VALUES
(1, 'Teeth Cleaning', 'Basic cleaning of teeth', 50.00),
(2, 'Filling', 'Cavity filling treatment', 80.00),
(3, 'Extraction', 'Tooth removal', 100.00);

INSERT INTO Payments (PatientId, TreatmentId, Amount, PaymentDate, PaymentMethod)
VALUES
(1, 1, 50.00, '2026-06-25', 'Cash'),
(2, 2, 80.00, '2026-06-26', 'Mobile Money'),
(3, 3, 100.00, '2026-06-27', 'Card');

INSERT INTO Users (FullName, Email, Password, Role)
VALUES
('BrightSmiles Admin', 'admin@brightsmiles.com', 'Admin@123', 'Admin'),
('Ibrahim Ali', 'ibrahim@brightclean.com', 'user123', 'User');

INSERT INTO Admins (UserId, AdminTitle)
VALUES
(1, 'System Admin');
