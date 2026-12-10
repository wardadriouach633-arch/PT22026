-- Hospital database (from the E-R diagram: Patient, Doctor, Test)

DROP DATABASE IF EXISTS hospital;
CREATE DATABASE hospital;
USE hospital;

-- Entity: Patient
CREATE TABLE Patient (
    patient_id    INT PRIMARY KEY AUTO_INCREMENT,
    name          VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    gender        VARCHAR(10),
    phone         VARCHAR(20),
    address       VARCHAR(200)
);

-- Entity: Doctor
CREATE TABLE Doctor (
    doctor_id      INT PRIMARY KEY AUTO_INCREMENT,
    name           VARCHAR(100) NOT NULL,
    specialization VARCHAR(100),
    phone          VARCHAR(20)
);

-- Relationship Treats (Patient M:N Doctor) -> its own table
CREATE TABLE Treats (
    patient_id INT,
    doctor_id  INT,
    PRIMARY KEY (patient_id, doctor_id),
    FOREIGN KEY (patient_id) REFERENCES Patient(patient_id),
    FOREIGN KEY (doctor_id)  REFERENCES Doctor(doctor_id)
);

-- Entity: Test (the log of tests and examinations)
-- Undergoes (Patient 1:N Test) -> patient_id in Test
-- Conducts  (Doctor  1:N Test) -> doctor_id in Test
CREATE TABLE Test (
    test_id    INT PRIMARY KEY AUTO_INCREMENT,
    test_name  VARCHAR(100) NOT NULL,
    test_date  DATE,
    result     VARCHAR(200),
    patient_id INT NOT NULL,
    doctor_id  INT NOT NULL,
    FOREIGN KEY (patient_id) REFERENCES Patient(patient_id),
    FOREIGN KEY (doctor_id)  REFERENCES Doctor(doctor_id)
);

-- Sample data to check it works
INSERT INTO Patient (name, date_of_birth, gender, phone, address) VALUES
('Ali Hassan', '1990-05-12', 'Male',   '1234567', 'Kunming'),
('Mina Chen',  '1985-09-30', 'Female', '7654321', 'Dali');

INSERT INTO Doctor (name, specialization, phone) VALUES
('Dr. Wang', 'Cardiology', '1111111'),
('Dr. Li',   'General',    '2222222');

INSERT INTO Treats (patient_id, doctor_id) VALUES (1,1), (1,2), (2,2);

INSERT INTO Test (test_name, test_date, result, patient_id, doctor_id) VALUES
('Blood test', '2026-12-01', 'Normal', 1, 2),
('ECG',        '2026-12-03', 'Normal', 1, 1),
('X-ray',      '2026-12-05', 'Clear',  2, 2);

-- Query: the test log of each patient with the doctor who conducted it
SELECT p.name AS patient, t.test_name, t.test_date, t.result, d.name AS doctor
FROM Test t
JOIN Patient p ON p.patient_id = t.patient_id
JOIN Doctor  d ON d.doctor_id  = t.doctor_id
ORDER BY p.name, t.test_date;
