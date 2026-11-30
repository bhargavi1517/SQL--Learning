--What is SUBQUERY ?--
--SubQuery is Query inside another Query

--Dependancy--
--Non Correlated subquery-- independent 
--Correlated Subquery --Dependent on Main Query

--Result Types--

--1.Scalar SubQuery
--2.Row SubQuery
--3. Table SubQuery

--Locations |  Clauses

--1. SELECT | 2. FROM | 3. JOIN | 4. WHERE : Logical Operators | Comparison Operators


--RESULT TYPES SUBQUERY--

--1.Scalar Subquery -> Returns Single Value

--2.Row Subquery -> Returns Multiple Rows and Single Column

--3.Table Subquery -> Returns Multiple Rows and Multiple Columns

--Locations |  Clauses--

--1.FROM Clause
--SELECT col1, col2, ....
--FROM ( SELECT column FROM table1 WHERE condition) AS alias

--Find the product that have a price higher than the avg price of all products--

SELECT 
* 
FROM

--Subquery

----Locations |  Clauses--
--1. FROM 
SELECT 
*
FROM
    (SELECT
	ProductID,
	Price,
	AVG(Price) OVER() AvgPrice
	FROM Sales.Products) t

WHERE Price > AvgPrice

--Rank the Customers based on their Total amount of sales

SELECT
*,
RANK() OVER( ORDER BY TotalSales DESC) CustomerRank
FROM

 ( SELECT 
  CustomerID,
  SUM(Sales) TotalSales
  FROM Sales.Orders
  GROUP BY CustomerID)t


--2. Subquery in SELECT CLAUSE

--Used to aggregate data side by side with the main query's data allowing for direct comparison
--SELECT
 --  col1,
 --  (SELECT col FROM table1 WHERE condition) AS alias
--FROM table1

--Result of this Query must be Scalar Query--
--Show the product IDs, Product names, prices and the total number of orders

SELECT 
     ProductID,
     Product,
     Price,
--Subquery
(SELECT COUNT(*)  TotalOrders FROM Sales.Orders) AS TotalOrders
FROM Sales.Products


--3. SUBQUERY in JOIN--
--Used to prepare the data (filtering or aggregation) before joining it with other tables.

--Show all the customer details and find the total orders of each customer

SELECT * FROM Sales.Customers c
LEFT JOIN (

SELECT CustomerID,
COUNT(*) TotalOrders
FROM Sales.Orders
GROUP BY CustomerID) o
ON c.CustomerID = o.CustomerID

--4.Subquery in WHERE Clause

--Comparison operators: used to filter data by comparing two value
--using where clause

--SELECT col1, col2,...
--FROM table1
--WHERE column = (SELECT column FROM Table2 WHERE condition)

--Rule : Only Scalar subqueries are allowed to  be used

--Task: Find the products that have price higher than the average price of all products

--Main
SELECT 
ProductID,
Price
FROM Sales.Products
WHERE Price > (SELECT AVG(Price) FROM Sales.Products)

SELECT 
ProductID,
Price,
 (SELECT AVG(Price) FROM Sales.Products) as avgPrice
FROM Sales.Products
WHERE Price > (SELECT AVG(Price) FROM Sales.Products)
--FILTERING IS BASED ONE SINGLE VALUE---

--Logical operators

--in | any | all | Exists
--FILTERING BASED ON MULTIPLE VALUES--

--Checks whether a value matches any value from a list

--SELECT col1, col2,...
--FROM table1
--WHERE column IN (SELECT column FROM Table2 WHERE condition)
--Can have list of multiple values

--Show the detsils of orders made by customers in Germany 

SELECT * FROM Sales.Orders
WHERE CustomerID IN (SELECT CustomerID FROM Sales.Customers
WHERE Country = 'Germany')


--Show the details of orders made by customers who dont come from Germany

--SELECT col1, col2,...
--FROM table1
--WHERE column != (SELECT column FROM Table2 WHERE condition)

--ANY | ALL Subquery

--ANY: Checks if a value matches ANY value within a list.
--Used to check if a value is true for AT LEAST one of the values in a list

--SELECT column1, column2,....
--FROM table1
--WHERE column < Any (SELECT column FROM table1 WHERE condition)

--SELECT column1, column2,....
--FROM table1
--WHERE column < ALL (SELECT column FROM table1 WHERE condition)

--Find female employees whose salaries are greater than the salaries of any male employees

SELECT 
EmployeeID,
FirstName,
Gender,
Salary
FROM Sales.Employees
WHERE Gender = 'F'
AND Salary > ANY (SELECT Salary FROM Sales.Employees WHERE Gender = 'M')



SELECT 
Salary,
FirstName
FROM Sales.Employees
WHERE Gender = 'M'


--ALL operator: Chhecks if a value matches ALL Values within a list 
--Find female employees whose salaries are greater than the salaries of all male employees

SELECT 
EmployeeID,
FirstName,
Gender,
Salary
FROM Sales.Employees
WHERE Gender = 'F'
AND Salary > ALL (SELECT Salary FROM Sales.Employees WHERE Gender = 'M')


--NON CORRELATED | CORRELATED SUBQUERIES--

--Dependacy between : NON CORRELATED | CORRELATED SUBQUERIES--

--Non Correlated subquery: A Subquery that can run independently from Main Query
--Correlated : A SubQuery that relays on values from Main Query

--SUBQUERY USING SELECT CLAUSE: CORRELATED SUBQUERY


--Show all customersdetails and fimd the total orders each customer 

SELECT *,
(SELECT COUNT(*) FROM Sales.Orders o WHERE o.CustomerID = c.CustomerID) TotalSales 
FROM Sales.Customers c

--Non - Correlated SubQuery
--Definition: SubQuery is Independent on the main Query
--Execution:  Executed once and its result is used by the main Query
--Can be Executed on its own 
--Easier to use
--Performance : Executed only once leads to Better Performance
--Usage : Static Comparisons , Filtering with Constants

-- Correlated SubQuery
--Definition: SubQuery is dependent on the main Query
--Execution:  Executed for each row processed by the main Query
--Can't be Executed on its own 
--Harder to read and more complex
--Performance : Executed multiple times leads to bad Performance
--Usage : Row by Row comparisons, Dynamic, Filtering

--Logical Operator : Exists: Check if a subquery returns any rows

--Syntax: 
--SELECT col1, col2,..
--FROM table2
--WHERE Exists (SELECT 1 FROM Table 1 WHERE Table1.ID = Table2.ID)

--Show the details of orders made by customers in Germany

SELECT * FROM Sales.Orders o 
WHERE EXISTS (SELECT * FROM Sales.Customers c WHERE Country = 'Germany' AND o.CustomerID = c.CustomerID)

--Show the details of orders made by customers not in Germany

SELECT * FROM Sales.Orders o 
WHERE NOT EXISTS (SELECT * FROM Sales.Customers c WHERE Country = 'Germany' AND o.CustomerID = c.CustomerID)


--USE CASES OF SUBQUERY :

--Create Temporary Result Set
--Prepare Data Before Joining Tables
--Dyanamic and Complex Filtering
--Check the Existence of Rows From another Table (EXISTS)
--Row By Row Comparison Correlated Subquery