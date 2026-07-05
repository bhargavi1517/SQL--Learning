--comparison Operators '='--
--Retrieve all customers from Germany--
-- '=' checks if Two values are equal
SELECT * 
FROM customers
WHERE country = 'Germany'

-- '<>' and '!=' Checks if two values are not equal
SELECT * 
FROM customers
WHERE country <> 'Germany'

-- '>' checks if a value is greater than another value
--Retrieve all Customers with a score greater than 500--
Select *
FROM customers
WHERE score > 500

-- '>=' greater than or eqal to--
--Retrieve all customers with a score of 500 or more--
SELECT *
FROM customers
WHERE score >= 500

--Checks  value is less '<' than --
-- Retrieve all customers with a score less than 500--
SELECT *
FROM customers
WHERE score < 500

--Checks  value is less '<=' than --
-- Retrieve all customers with a score less than OR equal 500--
SELECT *
FROM customers
WHERE score <= 500
