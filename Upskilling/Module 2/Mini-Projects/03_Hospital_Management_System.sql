CREATE DATABASE HospitalDB;

USE HospitalDB;

CREATE TABLE Doctors(

doctor_id INT PRIMARY KEY,
doctor_name VARCHAR(50)

);

CREATE TABLE Patients(

patient_id INT PRIMARY KEY,
patient_name VARCHAR(50)

);

CREATE TABLE Appointments(

appointment_id INT PRIMARY KEY,

doctor_id INT,

patient_id INT,

appointment_date DATE,

FOREIGN KEY(doctor_id)
REFERENCES Doctors(doctor_id),

FOREIGN KEY(patient_id)
REFERENCES Patients(patient_id)

);