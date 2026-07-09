-- 1. All Employees
SELECT * FROM Employees;

-- 2. Distinct Departments
SELECT DISTINCT department
FROM Employees;

-- 3. Employees Salary > 50000
SELECT *
FROM Employees
WHERE salary > 50000;

-- 4. Highest Salary
SELECT MAX(salary)
FROM Employees;

-- 5. Lowest Salary
SELECT MIN(salary)
FROM Employees;

-- 6. Average Salary
SELECT AVG(salary)
FROM Employees;

-- 7. Total Salary
SELECT SUM(salary)
FROM Employees;

-- 8. Count Employees
SELECT COUNT(*)
FROM Employees;

-- 9. Employees Starting A
SELECT *
FROM Employees
WHERE name LIKE 'A%';

-- 10. Employees Ending N
SELECT *
FROM Employees
WHERE name LIKE '%N';

--------------------------------------------------
-- MOST ASKED INTERVIEW QUESTIONS
--------------------------------------------------

-- 11. Second Highest Salary

SELECT MAX(salary)

FROM Employees

WHERE salary <

(
SELECT MAX(salary)
FROM Employees
);

--------------------------------------------------

-- 12. Third Highest Salary

SELECT salary

FROM Employees

ORDER BY salary DESC

LIMIT 1 OFFSET 2;

--------------------------------------------------

-- 13. Nth Highest Salary

SELECT DISTINCT salary

FROM Employees

ORDER BY salary DESC

LIMIT 1 OFFSET N-1;

--------------------------------------------------

-- 14. Duplicate Records

SELECT name,
COUNT(*)

FROM Employees

GROUP BY name

HAVING COUNT(*) > 1;

--------------------------------------------------

-- 15. Remove Duplicates

DELETE e1

FROM Employees e1,
Employees e2

WHERE e1.id > e2.id

AND e1.name=e2.name;

--------------------------------------------------

-- 16. Employees Above Avg Salary

SELECT *

FROM Employees

WHERE salary >

(
SELECT AVG(salary)
FROM Employees
);

--------------------------------------------------

-- 17. Department Wise Avg Salary

SELECT department,
AVG(salary)

FROM Employees

GROUP BY department;

--------------------------------------------------

-- 18. Department Wise Max Salary

SELECT department,
MAX(salary)

FROM Employees

GROUP BY department;

--------------------------------------------------

-- 19. Top 3 Salaries

SELECT DISTINCT salary

FROM Employees

ORDER BY salary DESC

LIMIT 3;

--------------------------------------------------

-- 20. Rank Employees

SELECT name,

RANK()

OVER(
ORDER BY salary DESC
)

FROM Employees;

--------------------------------------------------

-- 21. Dense Rank

SELECT name,

DENSE_RANK()

OVER(
ORDER BY salary DESC
)

FROM Employees;

--------------------------------------------------

-- 22. Running Total

SELECT salary,

SUM(salary)

OVER(
ORDER BY emp_id
)

FROM Employees;

--------------------------------------------------

-- 23. Employees Without Department

SELECT *

FROM Employees e

LEFT JOIN Departments d

ON e.dept_id=d.dept_id

WHERE d.dept_id IS NULL;

--------------------------------------------------

-- 24. Customers Without Orders

SELECT *

FROM Customers c

LEFT JOIN Orders o

ON c.customer_id=o.customer_id

WHERE o.order_id IS NULL;

--------------------------------------------------

-- 25. Employees Earning More Than Manager

SELECT e.name

FROM Employees e

JOIN Employees m

ON e.manager_id=m.emp_id

WHERE e.salary > m.salary;

--------------------------------------------------
-- 26. Self Join
--------------------------------------------------

SELECT e1.name Employee,
e2.name Manager

FROM Employees e1

LEFT JOIN Employees e2

ON e1.manager_id=e2.emp_id;

--------------------------------------------------
-- 27. Cross Join
--------------------------------------------------

SELECT *

FROM Employees

CROSS JOIN Departments;

--------------------------------------------------
-- 28. CTE
--------------------------------------------------

WITH HighSalary AS

(
SELECT *
FROM Employees
WHERE salary > 50000
)

SELECT *
FROM HighSalary;

--------------------------------------------------
-- 29. Recursive CTE
--------------------------------------------------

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

--------------------------------------------------
-- 30. LEAD
--------------------------------------------------

SELECT emp_id,
salary,

LEAD(salary)
OVER(ORDER BY salary)

AS NextSalary

FROM Employees;

--------------------------------------------------
-- 31. LAG
--------------------------------------------------

SELECT emp_id,
salary,

LAG(salary)
OVER(ORDER BY salary)

AS PreviousSalary

FROM Employees;

--------------------------------------------------
-- 32. NTILE
--------------------------------------------------

SELECT name,

NTILE(4)

OVER(ORDER BY salary)

AS Quartile

FROM Employees;

--------------------------------------------------
-- 33. ROW_NUMBER
--------------------------------------------------

SELECT *,

ROW_NUMBER()

OVER(ORDER BY salary DESC)

AS RowNum

FROM Employees;

--------------------------------------------------
-- 34. Employees Joined This Year
--------------------------------------------------

SELECT *

FROM Employees

WHERE YEAR(join_date)=YEAR(CURDATE());

--------------------------------------------------
-- 35. Employees Joined Last Month
--------------------------------------------------

SELECT *

FROM Employees

WHERE MONTH(join_date)=MONTH(CURDATE())-1;

--------------------------------------------------
-- 36. Current Date
--------------------------------------------------

SELECT CURDATE();

--------------------------------------------------
-- 37. Current Timestamp
--------------------------------------------------

SELECT NOW();

--------------------------------------------------
-- 38. Days Between Dates
--------------------------------------------------

SELECT DATEDIFF(
'2026-12-31',
'2026-01-01'
);

--------------------------------------------------
-- 39. Extract Year
--------------------------------------------------

SELECT YEAR(join_date)
FROM Employees;

--------------------------------------------------
-- 40. Extract Month
--------------------------------------------------

SELECT MONTH(join_date)
FROM Employees;

--------------------------------------------------
-- 41. Monthly Sales
--------------------------------------------------

SELECT MONTH(order_date),
SUM(amount)

FROM Orders

GROUP BY MONTH(order_date);

--------------------------------------------------
-- 42. Yearly Revenue
--------------------------------------------------

SELECT YEAR(order_date),
SUM(amount)

FROM Orders

GROUP BY YEAR(order_date);

--------------------------------------------------
-- 43. Daily Revenue
--------------------------------------------------

SELECT order_date,
SUM(amount)

FROM Orders

GROUP BY order_date;

--------------------------------------------------
-- 44. Top Customer
--------------------------------------------------

SELECT customer_id,
SUM(amount) total

FROM Orders

GROUP BY customer_id

ORDER BY total DESC

LIMIT 1;

--------------------------------------------------
-- 45. Top 5 Customers
--------------------------------------------------

SELECT customer_id,
SUM(amount)

FROM Orders

GROUP BY customer_id

ORDER BY SUM(amount) DESC

LIMIT 5;

--------------------------------------------------
-- 46. Most Ordered Product
--------------------------------------------------

SELECT product_id,
COUNT(*)

FROM OrderItems

GROUP BY product_id

ORDER BY COUNT(*) DESC

LIMIT 1;

--------------------------------------------------
-- 47. Least Ordered Product
--------------------------------------------------

SELECT product_id,
COUNT(*)

FROM OrderItems

GROUP BY product_id

ORDER BY COUNT(*) ASC

LIMIT 1;

--------------------------------------------------
-- 48. Product Revenue
--------------------------------------------------

SELECT product_id,
SUM(amount)

FROM OrderItems

GROUP BY product_id;

--------------------------------------------------
-- 49. Category Wise Sales
--------------------------------------------------

SELECT category,
SUM(amount)

FROM Products

GROUP BY category;

--------------------------------------------------
-- 50. Customers With More Than 5 Orders
--------------------------------------------------

SELECT customer_id,
COUNT(*)

FROM Orders

GROUP BY customer_id

HAVING COUNT(*) > 5;

--------------------------------------------------
-- 51. Consecutive Records
--------------------------------------------------

SELECT *

FROM Logs l1

JOIN Logs l2

ON l1.id+1=l2.id

AND l1.value=l2.value;

--------------------------------------------------
-- 52. Missing IDs
--------------------------------------------------

SELECT t1.id+1

FROM Employees t1

LEFT JOIN Employees t2

ON t1.id+1=t2.id

WHERE t2.id IS NULL;

--------------------------------------------------
-- 53. Gap Detection
--------------------------------------------------

SELECT id

FROM Employees

WHERE id+1 NOT IN

(
SELECT id
FROM Employees
);

--------------------------------------------------
-- 54. Running Average
--------------------------------------------------

SELECT emp_id,
salary,

AVG(salary)

OVER(
ORDER BY emp_id
)

FROM Employees;

--------------------------------------------------
-- 55. Rolling Sum
--------------------------------------------------

SELECT emp_id,
salary,

SUM(salary)

OVER(
ORDER BY emp_id
ROWS BETWEEN 2 PRECEDING
AND CURRENT ROW
)

FROM Employees;

--------------------------------------------------
-- 56. Percentage Contribution
--------------------------------------------------

SELECT department,
SUM(salary)*100/

(
SELECT SUM(salary)
FROM Employees
)

AS Percentage

FROM Employees

GROUP BY department;

--------------------------------------------------
-- 57. Median Salary
--------------------------------------------------

SELECT AVG(salary)

FROM

(
SELECT salary

FROM Employees

ORDER BY salary

LIMIT 2 -
(MOD(
(SELECT COUNT(*)
FROM Employees),2))

OFFSET

((SELECT COUNT(*)
FROM Employees)-1)/2

) x;

--------------------------------------------------
-- 58. Mode Salary
--------------------------------------------------

SELECT salary

FROM Employees

GROUP BY salary

ORDER BY COUNT(*) DESC

LIMIT 1;

--------------------------------------------------
-- 59. Highest Salary Department Wise
--------------------------------------------------

SELECT department,
MAX(salary)

FROM Employees

GROUP BY department;

--------------------------------------------------
-- 60. Lowest Salary Department Wise
--------------------------------------------------

SELECT department,
MIN(salary)

FROM Employees

GROUP BY department;

--------------------------------------------------
-- 61. Bank Total Deposits
--------------------------------------------------

SELECT SUM(amount)

FROM Transactions

WHERE type='Deposit';

--------------------------------------------------
-- 62. Bank Total Withdrawals
--------------------------------------------------

SELECT SUM(amount)

FROM Transactions

WHERE type='Withdrawal';

--------------------------------------------------
-- 63. Customer Account Balance
--------------------------------------------------

SELECT customer_id,
SUM(amount)

FROM Transactions

GROUP BY customer_id;

--------------------------------------------------
-- 64. Top Account Balance
--------------------------------------------------

SELECT customer_id,
SUM(amount)

FROM Transactions

GROUP BY customer_id

ORDER BY SUM(amount) DESC

LIMIT 1;

--------------------------------------------------
-- 65. Loan Customers
--------------------------------------------------

SELECT DISTINCT customer_id

FROM Loans;

--------------------------------------------------
-- 66. Doctors Count
--------------------------------------------------

SELECT COUNT(*)
FROM Doctors;

--------------------------------------------------
-- 67. Patients Count
--------------------------------------------------

SELECT COUNT(*)
FROM Patients;

--------------------------------------------------
-- 68. Doctor Wise Appointments
--------------------------------------------------

SELECT doctor_id,
COUNT(*)

FROM Appointments

GROUP BY doctor_id;

--------------------------------------------------
-- 69. Most Busy Doctor
--------------------------------------------------

SELECT doctor_id,
COUNT(*)

FROM Appointments

GROUP BY doctor_id

ORDER BY COUNT(*) DESC

LIMIT 1;

--------------------------------------------------
-- 70. Today's Appointments
--------------------------------------------------

SELECT *

FROM Appointments

WHERE appointment_date=
CURDATE();

--------------------------------------------------
-- 71. Student Count
--------------------------------------------------

SELECT COUNT(*)
FROM Students;

--------------------------------------------------
-- 72. Course Wise Students
--------------------------------------------------

SELECT course_id,
COUNT(*)

FROM Enrollments

GROUP BY course_id;

--------------------------------------------------
-- 73. Top Course
--------------------------------------------------

SELECT course_id,
COUNT(*)

FROM Enrollments

GROUP BY course_id

ORDER BY COUNT(*) DESC

LIMIT 1;

--------------------------------------------------
-- 74. Average Marks
--------------------------------------------------

SELECT AVG(marks)
FROM Students;

--------------------------------------------------
-- 75. Topper Student
--------------------------------------------------

SELECT *

FROM Students

ORDER BY marks DESC

LIMIT 1;

--------------------------------------------------
-- 76. Bottom Student
--------------------------------------------------

SELECT *

FROM Students

ORDER BY marks ASC

LIMIT 1;

--------------------------------------------------
-- 77. Students Above Average
--------------------------------------------------

SELECT *

FROM Students

WHERE marks >

(
SELECT AVG(marks)
FROM Students
);

--------------------------------------------------
-- 78. Employees Per Department
--------------------------------------------------

SELECT department,
COUNT(*)

FROM Employees

GROUP BY department;

--------------------------------------------------
-- 79. Department With Most Employees
--------------------------------------------------

SELECT department,
COUNT(*)

FROM Employees

GROUP BY department

ORDER BY COUNT(*) DESC

LIMIT 1;

--------------------------------------------------
-- 80. Employees Without Manager
--------------------------------------------------

SELECT *

FROM Employees

WHERE manager_id IS NULL;

--------------------------------------------------
-- 81. First Order Date
--------------------------------------------------

SELECT MIN(order_date)
FROM Orders;

--------------------------------------------------
-- 82. Last Order Date
--------------------------------------------------

SELECT MAX(order_date)
FROM Orders;

--------------------------------------------------
-- 83. Revenue Per Customer
--------------------------------------------------

SELECT customer_id,
SUM(amount)

FROM Orders

GROUP BY customer_id;

--------------------------------------------------
-- 84. Product Count
--------------------------------------------------

SELECT COUNT(*)
FROM Products;

--------------------------------------------------
-- 85. Out Of Stock Products
--------------------------------------------------

SELECT *

FROM Products

WHERE stock=0;

--------------------------------------------------
-- 86. Product With Maximum Price
--------------------------------------------------

SELECT *

FROM Products

ORDER BY price DESC

LIMIT 1;

--------------------------------------------------
-- 87. Product With Minimum Price
--------------------------------------------------

SELECT *

FROM Products

ORDER BY price ASC

LIMIT 1;

--------------------------------------------------
-- 88. Duplicate Emails
--------------------------------------------------

SELECT email,
COUNT(*)

FROM Employees

GROUP BY email

HAVING COUNT(*) > 1;

--------------------------------------------------
-- 89. Customers With No Orders
--------------------------------------------------

SELECT *

FROM Customers c

LEFT JOIN Orders o

ON c.customer_id=o.customer_id

WHERE o.customer_id IS NULL;

--------------------------------------------------
-- 90. Orders Without Payments
--------------------------------------------------

SELECT *

FROM Orders o

LEFT JOIN Payments p

ON o.order_id=p.order_id

WHERE p.order_id IS NULL;

--------------------------------------------------
-- 91. Highest Revenue Month
--------------------------------------------------

SELECT MONTH(order_date),
SUM(amount)

FROM Orders

GROUP BY MONTH(order_date)

ORDER BY SUM(amount) DESC

LIMIT 1;

--------------------------------------------------
-- 92. Employee Experience
--------------------------------------------------

SELECT name,

TIMESTAMPDIFF(
YEAR,
join_date,
CURDATE()
)

AS Experience

FROM Employees;

--------------------------------------------------
-- 93. Employees Joined Before 2020
--------------------------------------------------

SELECT *

FROM Employees

WHERE YEAR(join_date)<2020;

--------------------------------------------------
-- 94. Count By Gender
--------------------------------------------------

SELECT gender,
COUNT(*)

FROM Employees

GROUP BY gender;

--------------------------------------------------
-- 95. Average Age
--------------------------------------------------

SELECT AVG(age)
FROM Employees;

--------------------------------------------------
-- 96. Youngest Employee
--------------------------------------------------

SELECT *

FROM Employees

ORDER BY age ASC

LIMIT 1;

--------------------------------------------------
-- 97. Oldest Employee
--------------------------------------------------

SELECT *

FROM Employees

ORDER BY age DESC

LIMIT 1;

--------------------------------------------------
-- 98. Salary Difference
--------------------------------------------------

SELECT

MAX(salary)-MIN(salary)

AS Difference

FROM Employees;

--------------------------------------------------
-- 99. Department Salary Budget
--------------------------------------------------

SELECT department,
SUM(salary)

FROM Employees

GROUP BY department;

--------------------------------------------------
-- 100. Complete Employee Report
--------------------------------------------------

SELECT e.emp_id,
e.name,
e.salary,
d.department_name

FROM Employees e

LEFT JOIN Departments d

ON e.dept_id=d.dept_id;