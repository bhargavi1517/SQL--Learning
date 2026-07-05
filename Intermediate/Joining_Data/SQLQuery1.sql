--SQL JOINS---

--1.NO Join--
--Returns Data from Tables Without Combining--
SELECT * FROM A;
SELECT * FROM B;

--2. INNER JOIN--
--Returns Only Matching Rows From Both table.
--Here Order of Tables Does'nt Matters

--Task : Get all customers along with their orders, but only for customers who have placed an order.

SELECT * FROM customers;
SELECT * FROM orders;

SELECT *
FROM customers 
INNER JOIN orders
ON id = customer_id

SELECT
      id, 
     first_name,
	 customer_id,
	 sales
     FROM customers
	 INNER JOIN orders
	 ON id = customer_id
     
--To avoid column ambuiguity : Add the table name before the column to a avoid confusion in joins with same named columns
--using ALIAS
SELECT
      id, 
     first_name,
	 customer_id,
	 sales
     FROM customers AS c
	 INNER JOIN orders AS o
	 ON c.id = o.customer_id

--3.LEFT JOIN--
--Returns all rows from Left and only matching rows from Right
SELECT * FROM customers;
SELECT * FROM orders;

--SELECT*
--FROM A
--LEFT JOIN B
--ON A.key = B.key

--Task: Get all customers along with their orders including those without orders
SELECT c.id,
       c.first_name,
	   o.customer_id,
	   o.sales
	   FROM customers AS c
	   LEFT JOIN orders AS o
	   ON c.id = o.customer_id

--The order of Tables is Important


--4.RIGHT JOIN--

--Returns All Rows from Right and only matching from Left .
--SELECT *
--FROM A
--RIGHT JOIN B
--ON A.key=B.key

--Task: Get all customers along with their orders including orders without customers
SELECT * FROM customers;
SELECT * FROM orders;

SELECT c.id,
       c.first_name,
	   o.order_id,
	   o.sales
	   FROM customers AS c
	   RIGHT JOIN orders AS o
	   ON c.id = o.customer_id

--5.FULL Join--
--Returns Everything from Tables --
SELECT * FROM customers;
SELECT * FROM orders;

SELECT c.id,
       c.first_name,
	   o.order_id,
	   o.sales
	   FROM customers AS c
	   FULL JOIN orders AS o
	   ON c.id = o.customer_id




	   


