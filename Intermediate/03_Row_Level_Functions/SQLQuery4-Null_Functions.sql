--WHAT ARE NULLS?
--NULL means Nothing, unknown!
--NULL is not equal to anything!

--NULL FUNCTION
--NULL -> value
--ISNULL
--COALESCE

--Value -> NULL
--using NULLIF

--Just Check 
--IS NULL -> BOOl ans: TRUE
--IS NOT NULL -> FALSE


--1.ISNULL : Repalces Nulls with specific Value.

--SYNTAX: ISNULL(value, replacement_value)
--ex: ISNULL(Shipping_Address, 'unknown')

--ex: ISNULL(Shipping_Address, Billing_Address)


--ISNULL(ShippingAddress, 'N/A')
--ISNULL(ShippingAddress, BillingAddress) 
--if here shipping address is null then it will give values from billing address
--if both null then -> null


---COALESCE()
--Returns the first non-null value from the list

--syntax: COALESCE(value1, value2, value3,.....)
--COALESCE(Shipping_Address, 'unknown')
--COALESCE(Shipping_Address, Billing_Address)
--COALESCE(Shipping_Address, Billing_Address, 'unknown')
--COALESCE(value1, value2, 'N/A') if both values does not satisfy
--1st proprity -> 1st value

--ISNULL VS CAOLESCE

--ISNULL
--Limited to two values
--Faster
--SQL Server : ISNULL
--Oracle : NVL
--MySQL : IFNULL

--COALESCE
--Unlimited values
--lil slow
--Available in all Databases

--USECASE--Handling nulls

--Data Aggregations: Handle the null before doing data Aggregations

--SQL TASK : Find the Average scores of the customers
SELECT 
CustomerID,
Score,
COALESCE(Score, 0) Score2,
AVG(Score) OVER () AvgScores,
AVG(COALESCE(Score, 0)) OVER() AvgScores2
FROM Sales.Customers

--Handle the NULL before doing Mathematical operations

--NULL + 5 -> NULL
--this is critical i.e we have to handle it.

--TASK: Display the full name of the customers in a single field
--by merging their first and last names,
-- and add 10 bonus points to each customer's score.

SELECT 
CustomerId,
FirstName,
LastName,
FirstName + ' ' + COALESCE( LastName, '') AS FullName,
Score,
COALESCE(Score,0) + 10 AS ScoreWithBonus
FROM Sales.Customers

--Handles the NULL before JOINING Tables--

--Handles the Null before SORTING values
--SORT the customers from the Lowest to Highest Scores,
--With nulss apperaing last
SELECT
CustomerID,
Score

FROM Sales.Customers
ORDER BY CASE WHEN Score IS NULL THEN 1 ELSE 0 END, Score

--1. Replace null with extremly big no

--NULLIF()
--Compares two expressions returns
--NULL , if they are equal.
--First Value, if they are not equal

--SYNTAX
--NULLIF(value1, value2)
--NULLIF(ShippingAddress, 'unknown')
--NULLIF(ShippingAdress, BillingAddress)

--USECASE OF NULLIF: 
--Preventing the error of dividing by zero

--SQL TASK : Find the Sales price for each order by dividing the sales by the quantity
SELECT 
OrderID,
Sales,
Quantity,
Sales / NULLIF(Quantity, 0) AS Price
FROM Sales.Orders

--IS NULL : Returns TRUE if value IS NULL, otherwise it returns FALSE

--IS NOT NULL: Returns TRUE if the value is not null otherwise false

--SYNTAX: Value IS NULL 
--Value IS NOT NULL

--USE CASE searching for missing data

--TASK--: Identify customers who have no scores
SELECT
*
FROM Sales.Customers
WHERE Score IS NULL

--TASK--: Identify customers who have  scores
SELECT
*
FROM Sales.Customers
WHERE Score IS NOT NULL

--use case: Finding the Unmatched rows between two tables
--LEFT ANTI JOIN: ALL Rows from left without matching rows from right
--RIGHT ANTI JOIN: All rows from right without matching ones from left

--TASK: List all the details for customers who have not placed any orders
SELECT 
c. * ,
o.OrderID
FROM Sales.Customers c
LEFT JOIN Sales.Orders o
ON c.CustomerID = o.CustomerID
WHERE o.CustomerID IS NULL