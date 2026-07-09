CREATE DATABASE StudentDB;

USE StudentDB;

CREATE TABLE Department(

dept_id INT PRIMARY KEY,

dept_name VARCHAR(50)

);

CREATE TABLE Student(

student_id INT PRIMARY KEY,

name VARCHAR(50),

age INT,

dept_id INT,

FOREIGN KEY(dept_id)
REFERENCES Department(dept_id)

);

INSERT INTO Department
VALUES
(101,'AIML'),
(102,'CSE'),
(103,'ECE');

INSERT INTO Student
VALUES

(1,'Kushi',21,101),
(2,'Ravi',20,102),
(3,'Priya',22,103);

SELECT *
FROM Student;

SELECT s.student_id,
s.name,
d.dept_name

FROM Student s

INNER JOIN Department d

ON s.dept_id=d.dept_id;

CREATE VIEW StudentDetails
AS

SELECT s.student_id,
s.name,
d.dept_name

FROM Student s

JOIN Department d

ON s.dept_id=d.dept_id;