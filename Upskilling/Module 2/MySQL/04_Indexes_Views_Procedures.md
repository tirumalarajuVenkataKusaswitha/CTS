# Indexes, Views and Procedures

## Index

Improves search speed.

CREATE INDEX idx_name
ON Student(name);

------------------------------------------------

## View

Virtual Table

CREATE VIEW StudentView
AS
SELECT id,name
FROM Student;

------------------------------------------------

SELECT * FROM StudentView;

------------------------------------------------

## Stored Procedure

CREATE PROCEDURE GetStudents()

BEGIN

SELECT * FROM Student;

END;

------------------------------------------------

CALL GetStudents();

------------------------------------------------

## Advantages

Reusable
Secure
Faster Execution

------------------------------------------------

## Trigger

CREATE TRIGGER trg_insert

BEFORE INSERT

ON Student

FOR EACH ROW

SET NEW.age=18;