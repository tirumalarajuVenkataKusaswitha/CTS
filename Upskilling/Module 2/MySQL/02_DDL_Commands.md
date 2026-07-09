# DDL Commands

DDL = Data Definition Language

------------------------------------------------

CREATE DATABASE

CREATE DATABASE college;

------------------------------------------------

USE DATABASE

USE college;

------------------------------------------------

CREATE TABLE

CREATE TABLE Student(

id INT PRIMARY KEY,
name VARCHAR(50),
age INT

);

------------------------------------------------

ALTER TABLE

ALTER TABLE Student
ADD email VARCHAR(100);

------------------------------------------------

MODIFY COLUMN

ALTER TABLE Student
MODIFY age INT;

------------------------------------------------

DROP COLUMN

ALTER TABLE Student
DROP COLUMN email;

------------------------------------------------

RENAME TABLE

ALTER TABLE Student
RENAME TO Students;

------------------------------------------------

TRUNCATE

TRUNCATE TABLE Students;

Deletes data only.

------------------------------------------------

DROP

DROP TABLE Students;

Deletes structure and data.