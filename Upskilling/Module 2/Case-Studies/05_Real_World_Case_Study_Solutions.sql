-- Customer Total Balance

SELECT customer_id,
SUM(balance)

FROM Accounts

GROUP BY customer_id;

--------------------------------------------------

-- Monthly Revenue

SELECT MONTH(order_date),
SUM(amount)

FROM Orders

GROUP BY MONTH(order_date);

--------------------------------------------------

-- Most Busy Doctor

SELECT doctor_id,
COUNT(*)

FROM Appointments

GROUP BY doctor_id

ORDER BY COUNT(*) DESC

LIMIT 1;

--------------------------------------------------

-- Course Enrollment

SELECT course_id,
COUNT(*)

FROM Enrollment

GROUP BY course_id;

--------------------------------------------------

-- Top Customer

SELECT customer_id,
SUM(amount)

FROM Orders

GROUP BY customer_id

ORDER BY SUM(amount) DESC

LIMIT 1;