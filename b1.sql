DROP DATABASE IF EXISTS RikkeiClinicDB;
CREATE DATABASE RikkeiClinicDB;
USE RikkeiClinicDB;

CREATE TABLE Patients (
    patient_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    phone VARCHAR(15),
    date_of_birth DATE
);

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    position VARCHAR(50),
    salary DECIMAL(18,2)
);

CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATETIME,
    status VARCHAR(20),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Employees(employee_id)
);

INSERT INTO Patients VALUES
(1,'Nguyen Van An','0901111222','1990-05-15'),
(2,'Tran Thi Binh','0912222333','1985-08-20');

INSERT INTO Employees VALUES
(101,'Dr. Hoang Minh','Doctor',20000),
(102,'Dr. Lan Anh','Doctor',25000);

INSERT INTO Appointments VALUES
(104,1,101,'2026-06-10 08:30:00','Pending'),
(105,2,102,'2026-05-01 09:00:00','Completed');

DELIMITER //

CREATE TRIGGER PreventPastAppointments
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    IF OLD.appointment_date < NOW() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Khong the doi lich trong qua khu';
    END IF;
END //

DELIMITER ;

UPDATE Appointments
SET appointment_date = '2025-01-10 08:00:00'
WHERE appointment_id = 104;

DROP TRIGGER IF EXISTS PreventPastAppointments;

DELIMITER //

CREATE TRIGGER PreventPastAppointments
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    IF NEW.appointment_date < NOW() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Khong the doi lich trong qua khu';
    END IF;
END //

DELIMITER ;

UPDATE Appointments
SET appointment_date = '2025-01-10 08:00:00'
WHERE appointment_id = 104;

UPDATE Appointments
SET appointment_date = '2027-07-15 09:30:00'
WHERE appointment_id = 104;

SELECT * FROM Appointments;