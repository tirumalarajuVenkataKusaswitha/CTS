# DML, DCL and TCL

## DML Commands

INSERT

INSERT INTO Student
VALUES(1,'Kushi',21);

------------------------------------------------

UPDATE

UPDATE Student
SET age=22
WHERE id=1;

------------------------------------------------

DELETE

DELETE FROM Student
WHERE id=1;

------------------------------------------------

SELECT

SELECT * FROM Student;

------------------------------------------------

## DCL Commands

GRANT

GRANT SELECT
ON Student
TO user1;

------------------------------------------------

REVOKE

REVOKE SELECT
ON Student
FROM user1;

------------------------------------------------

## TCL Commands

START TRANSACTION;

UPDATE Account
SET balance=balance-1000
WHERE id=1;

UPDATE Account
SET balance=balance+1000
WHERE id=2;

COMMIT;

------------------------------------------------

ROLLBACK;

Undo changes.