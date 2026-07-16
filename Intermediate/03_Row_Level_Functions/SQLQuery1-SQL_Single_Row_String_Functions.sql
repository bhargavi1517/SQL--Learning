--SQL : ROW Level Functions---

--SQL Functions--

--1. Single Row Functions:

--String Functions
--Numeric Functions
--Date-Time Functions
--Null Functions

--TYPE 1 : Single Row Functions : String Functions

--STRING FUNCTIONS further divided into :
--MANIPULATION--
--1.CONCAT()
--2.UPPER & LOWER
--3.TRIM()
--4.REPLACE()

--CALCULATION--
--1.LEN()

--STRING EXTRACTION--
--1.LEFT() & RIGHT()
--2 SUBSTRING

--STRING FUNCTION used FOR MANIPULATION --

--1.CONCAT 
--Combines multiple Strings into one value

--Show  a list of Customer's First names together with their country in one column--

SELECT * FROM customers
 
SELECT 
      first_name,
	  country,
CONCAT(first_name, ' ', country) AS name_country
FROM customers

--2.UPPER & LOWER

--Converts Everything to upper case
--Converts Everything to Lower Case

--SQL task: Transform the Customer's First_name to Lowercase

SELECT 
      first_name,
	  country,
CONCAT(first_name, ' ', country) AS name_country,
LOWER(first_name) AS low_name,

UPPER(country) AS up_country
FROM customers

--3.TRIM- Removes Leading and Trailing spaces

--Find Customers whose First name contains leading or trailing spaces--

SELECT 
      first_name
FROM  customers
WHERE First_name != TRIM(first_name)

SELECT 
      first_name,
	  LEN(first_name) AS len_name,
	  LEN(TRIM(first_name)) AS trim_name
FROM customers	  

--4. REPLACE To replace a value or a char 
SELECT
'123-456-678' AS phone,
REPLACE('123-456-678', '-', '/') AS clean_phone

--Replace File Existence from txt to csv

SELECT
'report.txt' AS old_filename,
REPLACE('report.txt', 'txt', 'CSV') AS new_filename



--CALCULATIONS: String function used to Calculate 
--1.LEN()
--Calculate the length of each customer's first name

SELECT 
     first_name,
	 LEN(first_name) AS len_name
FROM customers

--String Functions for String Extraction---

--1. LEFT & RIGHT:
--LEFT: Exctracts specific no if characters from the start Left side.
--RIGHT: Exctracts specific no if characters from the end Right side.

--SYNTAX: LEFT(value, no of chars)
--SYNTAX: RIGHT(value, no of chars)

--Retrieve the first two characters of each first_name

SELECT 
   first_name,
LEFT(first_name, 2) AS firs_2_char
FROM customers


--Retrieve the last two characters of each first_name

SELECT 
   first_name,
RIGHT(first_name, 2) AS last_2_char
FROM customers

--For any extra spaces
SELECT 
   first_name,
   RIGHT(TRIM(first_name), 2)AS last_2_char
FROM customers

--2. SUBSTRING

--SYNTAX: SUBSTRING(Value, start, Length)

--Retrieve a list of customers first name after removing the first character

SELECT 
   first_name,
SUBSTRING(first_name, 2, LEN(first_name)) AS last_2_char
FROM customers

--use TRIM -> For removing any extra spaces , gives better result

SELECT 
   first_name,
SUBSTRING(TRIM(first_name), 2, LEN(first_name)) AS last_2_char
FROM customers