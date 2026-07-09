# Subqueries and CTEs

## Subquery

Query inside another query.

------------------------------------------------

Highest Salary Employee

SELECT *

FROM Employees

WHERE salary =

(
SELECT MAX(salary)
FROM Employees
);

------------------------------------------------

## Employees Above Average Salary

SELECT *

FROM Employees

WHERE salary >

(
SELECT AVG(salary)
FROM Employees
);

------------------------------------------------

## Correlated Subquery

SELECT *

FROM Employees e

WHERE salary >

(
SELECT AVG(salary)

FROM Employees

WHERE department=e.department
);

------------------------------------------------

## EXISTS

SELECT *

FROM Customers c

WHERE EXISTS

(
SELECT *

FROM Orders o

WHERE c.customer_id=o.customer_id
);

------------------------------------------------

## CTE

Common Table Expression

WITH EmployeeCTE AS

(
SELECT *
FROM Employees
WHERE salary > 50000
)

SELECT *
FROM EmployeeCTE;

------------------------------------------------

## Multiple CTEs

WITH DeptSalary AS

(
SELECT department,
AVG(salary) avg_sal

FROM Employees

GROUP BY department
)

SELECT *
FROM DeptSalary;

------------------------------------------------

## Recursive CTE

WITH RECURSIVE Numbers AS

(
SELECT 1 num

UNION ALL

SELECT num+1

FROM Numbers

WHERE num < 10
)

SELECT *
FROM Numbers;