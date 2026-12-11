--CTE--

---COMMON TABLE EXPRESSION--

--Temporary, named result set (virtual table), that can be used multiple times within your query to simplify and organize complex Query.


--DIFFERENCE BETWEEN : SubQuery: Bottom to Top Vs CTE: Top to Bottom

--CTE Reduces : REDUNDANCY, Provides READABILITY, MODULARITY, REUSABILITY

--CTE TYPES: 

--1.-NON - RECURSIVE 

--SUBTYPES:
--Standalone
--Standalone CTE: Defined and Used independently. Runs independently as it's self contained and does'nt rely on other CTEs or queries.
--steps-> DB -> CTE-> Intermediate Results-> Main Query -> Final

--SYNTAX: 
--WITH CTE-Name AS
--(
--SELECT...
--FROM...
--WHERE..
--)         ->CTE QUERY-Definition
--
--SELECT...
--FROM CTE-Name
--WHERE..       -> Main Query

--TASK: Find the Total Sales Per Customer
WITH CTE_Total_Sales AS
(
SELECT 
      CustomerID,
	  SUM(Sales) AS TotalSales
FROM Sales.Orders
GROUP BY CustomerID
)
--Main Query

SELECT
c.CustomerID,
c.FirstName,
c.LastName,
cts.TotalSales
FROM Sales.Customers c
LEFT JOIN CTE_Total_Sales cts
ON cts.CustomerID = c.CustomerID

--CTE RULE : You cannot ORDERBT directly within the CTE

-- Multiple Standalone CTE
--SYNTAX: 
--WITH CTE-Name1 AS
--(
--SELECT...
--FROM...
--WHERE..
--)    ->CTE QUERY-Definition
--, CTE-Name2 AS
--( 
--SELECT...
--FROM...
--WHERE..
--)       
--
--SELECT...
--FROM CTE-Name1
--JOIN CTE-Name2
--WHERE..       -> Main Query

--TASK:
--STEP1: Find the Total Sales Per Customer(Standalone CTE)
WITH CTE_Total_Sales AS
(
SELECT 
      CustomerID,
	  SUM(Sales) AS TotalSales
FROM Sales.Orders
GROUP BY CustomerID
)
,
CTE_Last_Order AS
(
SELECT
CustomerID,
MAX(OrderDate) AS LastOrder
FROM Sales.Orders
GROUP BY CustomerID
)
--Step2: Find the last order date for each customer
--Main Query
SELECT
c.CustomerID,
c.FirstName,
c.LastName,
cts.TotalSales,
clo.LastOrder
FROM Sales.Customers c
LEFT JOIN CTE_Total_Sales cts
ON cts.CustomerID = c.CustomerID
LEFT JOIN CTE_Last_Order clo
ON clo.CustomerID = c.CustomerID

--Nested: 
--CTE inside another CTE A nested CTE uses the result of another CTE so it can't Run Independenly

--DB -> CTE1-> Intermediate Results-> CTE2-> Final Intermediate Results-> Main Query-> Final Result

--SYNTAX: NESTED-CTE
--WITH CTE-Name1 AS     -> Standalone CTE
--(
--SELECT...
--FROM..
--WHERE..
--)
--, CTE-Name2 AS     -> Nested CTE
--(
--SELECT...
--FROM CTE-Name1
--WHERE
--)
--SELECT..
--FROM CTE-Name2      -> Main  Query
--WHERE..
--
--TASK:STEP 1: Find the Total Sales per Customer.
--STEP 2: Find the last order date per Customer
--STEP3: Rank Customers based on total sales per customer.

WITH CTE_Total_Sales AS
(
SELECT 
      CustomerID,
	  SUM(Sales) AS TotalSales
FROM Sales.Orders
GROUP BY CustomerID
)
,
CTE_Last_Order AS
(
SELECT
CustomerID,
MAX(OrderDate) AS LastOrder
FROM Sales.Orders
GROUP BY CustomerID
)
--Step2: Find the last order date for each customer

--Step3: Rank Customers based on Total Sales Per Customer
,
CTE_Customer_Rank AS
(
SELECT 
CustomerID,
TotalSales,
RANK() OVER (ORDER BY TotalSales DESC) AS CustomerRank
FROM CTE_Total_Sales

)
--STEP4: Segment Customers based on their total Sales(Nested cte)
, CTE_Customer_Segments AS
(
SELECT 
CustomerID,
TotalSales,
CASE WHEN TotalSales > 100 THEN 'HIGH'
     WHEN TotalSales > 50 THEN 'Medium'
	 ELSE 'LOW'
END CustomerSegments
FROM CTE_Total_Sales
)

--Main Query
SELECT
c.CustomerID,
c.FirstName,
c.LastName,
cts.TotalSales,
clo.LastOrder,
ccr.CustomerRank,
ccs.CustomerSegments
FROM Sales.Customers c
LEFT JOIN CTE_Total_Sales cts
ON cts.CustomerID = c.CustomerID
LEFT JOIN CTE_Last_Order clo
ON clo.CustomerID = c.CustomerID
LEFT JOIN CTE_Customer_Rank ccr
ON ccr.CustomerID = c.CustomerID
LEFT JOIN CTE_Customer_Segments ccs
ON ccs.CustomerID = c.CustomerID

--BEST PRACTICES OF CTE--
--Rethink and Refactor your CTEs before starting a new one.
--Don't use more than 5 CTEs in one Query; Otherwise, your code will be hard to understand and maintain.



--2. RECURSIVE CTE
--Self - Referencing Query that repeatedly processes data until a specific condition is met.

--SYNTAX: CTE QUERY
--WITH CTE-Name AS
--(
--SELECT
--FROM
--WHERE   ---> Anchor Query
--UNION ALL

--SELECT..
--FROM CTE-Name       ---> Recursive condition-loops until certain condition is met
--WHERE [Break Condition]
)
--Main Query
--SELECT..
--FROM CTE-Name       
--WHERE 


--Task: Generate a Sequence of Numbers From 1 to 20
--ANCHOR QUERY
WITH Series AS (
   SELECT
   1 AS MyNumber
   UNION ALL


   --RECURSIVE Query
   SELECT
   MyNumber + 1
   FROM Series
   WHERE MyNumber < 20

)
--Main Query
SELECT *
FROM Series
--#OPTION(MAXRECURSION 5000)

--TASK: Show the Employees Heirarchy by displaying each employee's level within the Organization
WITH CTE_Emp_Hierarchy AS
(

--Anchor Query
SELECT
    EmployeeID,
    FirstName,
    ManagerID,
    1 AS Level
FROM Sales.Employees
WHERE ManagerID IS NULL 
UNION ALL 
--Recyrsive Query
SELECT
    e.EmployeeID,
    e.FirstName,
    e.ManagerID,
    Level +1
FROM Sales.Employees AS e
INNER JOIN CTE_Emp_Hierarchy ceh
ON e.ManagerID = ceh.EmployeeID
)

--Main Query
SELECT * FROM CTE_Emp_Hierarchy

--CTE:
--Common Table Expression CTE is Temporary, named result set that can be used multiple times within the Query

--Advantages
--Readability: Breaks down cmplex Queries into smaller Pieces
--Modularity: Pieces are easy to manage develop and self contained
--Reusability: Reduce Redundancy in Query
--Recursive : Iterators and looping in SQL

--Result if CTEs is like Table but cant't be used from Multiple Queries
