--Logical Operators--

-- 'AND' - All conditions must be True--
--Retrieve all customers who are from USA and have a score greater than 500 --

SELECT * FROM customers
WHERE country = 'USA'
AND
score > 500

-- 'or' - Atleast one conditions must be True--
--Retrieve all customers who are either from USA or have score > than 500--
SELECT * FROM customers
WHERE country = 'USA'
OR
score > 500

-- 'NOT' (Reverse) Excludes matching values(Rows)--
--Retrieve all customers with a score not less than 500
SELECT *
FROM customers
WHERE NOT score < 500

-- 'BETWEEN' - Checks if a value is within a particular range --
-- Retrieve all customers whose score falss in the range between 100 and 500
SELECT *
FROM customers
WHERE score BETWEEN 100 AND 500

SELECT *
FROM customers
WHERE score >= 100 AND score <= 500






