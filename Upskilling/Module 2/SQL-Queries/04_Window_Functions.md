# Window Functions

## What Are Window Functions?

Perform calculations across rows
without grouping data.

------------------------------------------------

Sample Table

emp_id | name | salary

------------------------------------------------

## ROW_NUMBER()

Assigns unique numbers.

SELECT name,
salary,

ROW_NUMBER()

OVER(
ORDER BY salary DESC
)

AS RowNum

FROM Employees;

------------------------------------------------

## RANK()

Same rank for ties.

SELECT name,
salary,

RANK()

OVER(
ORDER BY salary DESC
)

AS RankNo

FROM Employees;

------------------------------------------------

## DENSE_RANK()

No gaps in ranking.

SELECT name,
salary,

DENSE_RANK()

OVER(
ORDER BY salary DESC
)

AS DenseRank

FROM Employees;

------------------------------------------------

## PARTITION BY

Department Wise Ranking

SELECT name,
department,
salary,

RANK()

OVER(

PARTITION BY department

ORDER BY salary DESC

)

AS DeptRank

FROM Employees;

------------------------------------------------

## LEAD()

Next row value.

SELECT name,
salary,

LEAD(salary)

OVER(
ORDER BY salary
)

AS NextSalary

FROM Employees;

------------------------------------------------

## LAG()

Previous row value.

SELECT name,
salary,

LAG(salary)

OVER(
ORDER BY salary
)

AS PreviousSalary

FROM Employees;

------------------------------------------------

## Running Total

SELECT emp_id,
salary,

SUM(salary)

OVER(
ORDER BY emp_id
)

AS RunningTotal

FROM Employees;

------------------------------------------------

## NTILE()

Divide into groups.

SELECT name,

NTILE(4)

OVER(
ORDER BY salary
)

AS Quartile

FROM Employees;