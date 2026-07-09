--SET OPERATORS--

--Syntax and Rules-


--SELECT first_name
--       last_name
--FROM   customers

--SET OPERATOR Ex: UNION

--SELECT first_name
--       last_name
--FROM   Employees

--RULE NO : 1

--SET operator can be used almost in all clauses
--WHERE| JOIN| GROUP BY| HAVING

--ORDER BY is Allowed only once at the end of the query to sort the final Result

--RULE NO : 2

--The number of columns in each query must be the same

SELECT 
FirstName,
LastName
FROM Sales.Customers

SELECT 
FirstName,
LastName
FROM Sales.Employees

SELECT 
FirstName,
LastName
FROM Sales.Customers
UNION
SELECT 
FirstName,
LastName
FROM Sales.Employees

--RULE NO : 3

--Data Types of columns in each Query must be compatible
--ex : This gives an error bec data types are not matching
SELECT 
CustomerID,
LastName
FROM Sales.Customers
UNION
SELECT 
FirstName,
LastName
FROM Sales.Employees

SELECT 
CustomerID AS ID,
LastName
FROM Sales.Customers
UNION
SELECT 
EmployeeID,
LastName 
FROM Sales.Employees

--RULE NO 4: COLUMN ALIASES
--The column names in the result set are determined by the column names spacified in the first Query

--1st Query controls naming of the next Query.
SELECT 
CustomerID AS ID,
LastName
FROM Sales.Customers
UNION
SELECT 
EmployeeID,
LastName 
FROM Sales.Employees

--RULE NO: 6
--Even if all rules  are met and SQL shows no Errors, the result may be incorrect.
--Incorrect column selection leads to inaccurate results.


--SET OPERATORS--

--1. UNION : Returns all distinct rows from both Queries.
--Removes duplicate rows from the Result.

--TASK: Combine the data from Employees and Customers into one table.
SELECT 
* 
FROM Sales.Customers;

SELECT 
* 
FROM Sales.Employees;

SELECT
FirstName,
LastName
FROM Sales.Customers
UNION
SELECT
FirstName,
LastName
FROM Sales.Employees

--1. UNION ALL: Returns all  rows from both Queries, including Duplicates.
--Returns ALL , Duplicates also as it is.

--UNION VS UNION ALL
--UNION ALL is generally faster than UNION bec it do not have the additional step of removing Duplicates
--use UNION ALL to find Duplicates and Quality isssues

SELECT
FirstName,
LastName
FROM Sales.Customers
UNION ALL
SELECT
FirstName,
LastName
FROM Sales.Employees

--TASK: Combine the data from employees and customers into one table, including duplicates.
SELECT
FirstName,
LastName
FROM Sales.Customers
UNION ALL 
SELECT
FirstName,
LastName
FROM Sales.Employees


--3. EXCEPT - Also called minus.

--Returns all distinct rows from the first query that are not found in the second query.
--It is the only one where the order of queries affects the final result.

SELECT 
* 
FROM Sales.Customers;

SELECT 
* 
FROM Sales.Employees;

SELECT
FirstName,
LastName
FROM Sales.Customers
EXCEPT
SELECT
FirstName,
LastName
FROM Sales.Employees

--Find the Employees who are not customers at the same time
SELECT 
* 
FROM Sales.Customers;

SELECT 
* 
FROM Sales.Employees;
SELECT
FirstName,
LastName
FROM Sales.Employees
EXCEPT
SELECT
FirstName,
LastName
FROM Sales.Customers

--Order is important here

--4. INTERSECT
--Returns only rows that are common in both Queries

SELECT
FirstName,
LastName
FROM Sales.Customers
INTERSECT
SELECT
FirstName,
LastName
FROM Sales.Employees

--Find the Employees who are customers
SELECT
FirstName,
LastName
FROM Sales.Employees
INTERSECT
SELECT
FirstName,
LastName
FROM Sales.Customers

--SQL TASK : Orders are stored in seperate tables (Orders and OrdersArchive)
--Combine all orders in one report without Duplicates

SELECT *
FROM Sales.Orders
UNION
SELECT * 
FROM Sales.OrdersArchive

SELECT 'Orders' AS SourceTable
      ,
      [OrderID]
      ,[ProductID]
      ,[CustomerID]
      ,[SalesPersonID]
      ,[OrderDate]
      ,[ShipDate]
      ,[OrderStatus]
      ,[ShipAddress]
      ,[BillAddress]
      ,[Quantity]
      ,[Sales]
      ,[CreationTime]
  FROM Sales.Orders
  UNION
  SELECT 'OrdersArchive' AS SourceTable,[OrderID]
      ,[ProductID]
      ,[CustomerID]
      ,[SalesPersonID]
      ,[OrderDate]
      ,[ShipDate]
      ,[OrderStatus]
      ,[ShipAddress]
      ,[BillAddress]
      ,[Quantity]
      ,[Sales]
      ,[CreationTime]
  FROM Sales.OrdersArchive

  --DATA COMPLETENESS CHECK--
  --using EXCEPT

