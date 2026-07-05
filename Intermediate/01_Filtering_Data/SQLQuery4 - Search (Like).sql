--LIKE--
--TO search Pattern
--find all customers whose first name starts with 'M'--

SELECT *
FROM customers
WHERE first_name LIKE 'M%'

--Find all customers whose first name ends with 'n'

SELECT *
FROM customers
WHERE first_name LIKE '%n'

--Find all customers whose name containes 'r'

SELECT *
FROM customers
WHERE first_name Like '%r%'

--Find all the customers whose first name has 'r' in the 3rd position

SELECT * 
FROM customers 
WHERE first_name LIKE '__r%'