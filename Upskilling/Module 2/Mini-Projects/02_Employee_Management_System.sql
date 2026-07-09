CREATE DATABASE EmployeeDB;

USE EmployeeDB;

CREATE TABLE Departments(

dept_id INT PRIMARY KEY,
dept_name VARCHAR(50)

);

CREATE TABLE Employees(

emp_id INT PRIMARY KEY,
name VARCHAR(50),
salary DECIMAL(10,2),

dept_id INT,

FOREIGN KEY(dept_id)
REFERENCES Departments(dept_id)

);

INSERT INTO Departments
VALUES
(1,'IT'),
(2,'HR');

INSERT INTO Employees
VALUES
(101,'Kushi',60000,1),
(102,'Ravi',50000,2);