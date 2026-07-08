--Advanced Joins--

--LEFT ANTI JOIN--
--Returns Rows from left that has no match in right

--SELECT * FROM A
--LEFT JOIN B
--ON A.Key = B.key
--WHERE B.key IS NULL

--Get all customers who haven't place any order

SELECT * FROM customers AS c
SELECT * FROM orders AS o

SELECT * FROM customers AS c
LEFT JOIN orders AS o
ON c.id = o.customer_id
WHERE o.customer_id IS NULL

--Use Case : To Check existence, Fitlter

--RIGHT ANTI JOIN--
--Returns Rows from Right that has no match in Left

--SELECT * from A
--RIGHT JOIN B
--ON A.Key = B.key
--WHERE A.Key IS NULL

--Get all orders without matching customers
SELECT * FROM customers AS c
SELECT * FROM orders AS o

SELECT * FROM customers AS c
RIGHT JOIN orders AS o
ON c.id = o.customer_id
WHERE c.id IS NULL

-- OR using LEFT JOIN
SELECT * FROM orders AS o
LEFT JOIN customers AS c
ON c.id = o.customer_id
WHERE c.id IS NULL

--FULL ANTI JOIN

--Returns Only Rows that don't match in either tables

--SELECT * FROM A
--FULL JOIN B
--ON A.key = B.key
--WHERE B.Key IS NULL
--OR 
--A.key IS NULL

--Find Customers without orders and orders without customers
SELECT * FROM customers AS c
SELECT * FROM orders AS o

SELECT * FROM  customers AS c
FULL JOIN orders AS o
ON c.id = o.customer_id
WHERE o.customer_id IS NULL
OR c.id IS NULL

--CROSS JOIN
--Combines every Row Fromleft with Every Row from right . ALL posssible combinations

SELECT * FROM customers
CROSS JOIN orders

