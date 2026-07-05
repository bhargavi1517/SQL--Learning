
--Membership Operators--
-- 'in'--
-- 'not in'--
--Retrieve all customers from customers from either Germany Or USA

SELECT *
FROM customers
WHERE country = 'Germany' OR country = 'USA'

SELECT *
FROM customers
WHERE country IN ('Germany' , 'USA')
