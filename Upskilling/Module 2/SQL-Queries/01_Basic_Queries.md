# Basic SQL Queries

## SELECT

Used to retrieve data.

SELECT * FROM Employees;

SELECT name,salary
FROM Employees;

------------------------------------------------

## WHERE

Filters records.

SELECT *
FROM Employees
WHERE salary > 50000;

SELECT *
FROM Employees
WHERE department='IT';

------------------------------------------------

## DISTINCT

Removes duplicate values.

SELECT DISTINCT department
FROM Employees;

------------------------------------------------

## ORDER BY

Sorts records.

Ascending

SELECT *
FROM Employees
ORDER BY salary ASC;

Descending

SELECT *
FROM Employees
ORDER BY salary DESC;

------------------------------------------------

## LIMIT

Returns limited rows.

SELECT *
FROM Employees
LIMIT 5;

------------------------------------------------

## BETWEEN

SELECT *
FROM Employees
WHERE salary BETWEEN 30000
AND 60000;

------------------------------------------------

## IN

SELECT *
FROM Employees
WHERE department IN
('IT','HR');

------------------------------------------------

## LIKE

Starts With

WHERE name LIKE 'A%'

Ends With

WHERE name LIKE '%a'

Contains

WHERE name LIKE '%an%'

------------------------------------------------

## IS NULL

SELECT *
FROM Employees
WHERE manager_id IS NULL;

------------------------------------------------

## Aggregate Functions

COUNT()

SELECT COUNT(*)
FROM Employees;

SUM()

SELECT SUM(salary)
FROM Employees;

AVG()

SELECT AVG(salary)
FROM Employees;

MAX()

SELECT MAX(salary)
FROM Employees;

MIN()

SELECT MIN(salary)
FROM Employees;

------------------------------------------------

## GROUP BY

SELECT department,
COUNT(*)

FROM Employees

GROUP BY department;

------------------------------------------------

## HAVING

SELECT department,
AVG(salary)

FROM Employees

GROUP BY department

HAVING AVG(salary) > 50000;