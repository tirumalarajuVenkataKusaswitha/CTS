# SQL Joins

## Why Joins?

Combine data from multiple tables.

------------------------------------------------

Employees

emp_id | name | dept_id

Departments

dept_id | dept_name

------------------------------------------------

## INNER JOIN

Returns matching rows.

SELECT e.name,
d.dept_name

FROM Employees e

INNER JOIN Departments d

ON e.dept_id=d.dept_id;

------------------------------------------------

## LEFT JOIN

Returns all rows from left table.

SELECT e.name,
d.dept_name

FROM Employees e

LEFT JOIN Departments d

ON e.dept_id=d.dept_id;

------------------------------------------------

## RIGHT JOIN

Returns all rows from right table.

SELECT e.name,
d.dept_name

FROM Employees e

RIGHT JOIN Departments d

ON e.dept_id=d.dept_id;

------------------------------------------------

## FULL OUTER JOIN

Returns all records.

SELECT e.name,
d.dept_name

FROM Employees e

FULL OUTER JOIN Departments d

ON e.dept_id=d.dept_id;

------------------------------------------------

## SELF JOIN

Employee and Manager.

SELECT e.name Employee,
m.name Manager

FROM Employees e

LEFT JOIN Employees m

ON e.manager_id=m.emp_id;

------------------------------------------------

## CROSS JOIN

Cartesian Product.

SELECT *

FROM Employees

CROSS JOIN Departments;

------------------------------------------------

## Interview Questions

Difference between:

INNER JOIN
LEFT JOIN
RIGHT JOIN
FULL JOIN

Must know thoroughly.