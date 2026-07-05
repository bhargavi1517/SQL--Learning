--SQL SELECT QUERY 
--It is used to to retrieve (fetch) data from one or more tables.

--SELECT * FROM table_name
SELECT * FROM customers
SELECT * FROM orders

--SQL clauses are the part of SQL Query. Each clause performs a specific task, such as filtering, sorting, grouping or limiting data.

--Common SQL clauses
--1. SELECT : To choose columns
--Retrieve each customers name, country, and score
SELECT first_name, country , score
FROM customers

--2. WHERE : To filter your data based on condition
--Retrieve customers with a score not_equal to 0
SELECT * 
FROM customers
WHERE score != 0

--Retrieve Customers from Germany
SELECT *
FROM customers
WHERE country = 'Germany'

--3. ORDER BY: To SORT our Data
--ORDER BY : ASC, DESC
--Default is  ASC

--Retrieve all customers and sort the results by the highest score first

SELECT *
FROM customers
ORDER BY score DESC

SELECT *
FROM customers
ORDER BY score ASC

--Nested ORDER BY--
SELECT *
FROM customers
ORDER BY country DESC,
         score ASC

--4.GROUP BY : Combines rows with the same value. 
--Aggregates a  column by another column with aggregate functions.

SELECT country, SUM(score)
FROM customers
GROUP BY country

--find the total score for each country
SELECT country, SUM(score) AS  total_score
FROM customers
GROUP BY country

--find total score and total number of customers for each country
SELECT country, SUM(score) AS total_score, SUM(id) as total_customers
FROM customers 
GROUP BY country

SELECT * FROM customers

--5. HAVING: Filters data after Aggregation.
--can be used only with GROUP BY.
--Filters grouped(Aggregated Data)

SELECT country,
       SUM(score) 
	   FROM customers
	   GROUP BY country
	   HAVING SUM(score)>800


--6. DISTINCT: Removes repeated values (duplicates).
--Each value appears only one.

SELECT * FROM customers

SELECT DISTINCT country
FROM customers

--Top: Shows only specific no of Rows
SELECT TOP 4
*
FROM customers



SELECT TOP 4
*
FROM customers
ORDER BY score DESC





