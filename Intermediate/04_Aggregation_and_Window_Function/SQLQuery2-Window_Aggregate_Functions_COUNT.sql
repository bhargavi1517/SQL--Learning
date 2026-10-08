---WINDOW FUNCTIONS AGGREGATE---

--COUNT | SUM | AVG | MIN | MAX

--Aggregate functions--

 -- AVG(Sales)OVER (PARTITION BY ProductID ORDER BY Sales)

 --PARTITION BY AND ORDER BY is optional, Frame is optional
--COUNT(*) :- counts all the rows in a table, regardless of whether any value is NULL


--1. COUNT()
--Returns the number of rows within a window

--Find the total number of orders for each product
--COUNT(*) : Counts all the rows in a table including nulls.
--COUNT(1) Equals to count(*)

--Task : Find total numbers of sales for each Product
--COUNT(Sales) OVER(PARTITION BY Product)
--COUNT(Column) : Counts the number of non-NULL values in the column


--COUNT() - Counts the number of values in a column regardlesss of their data types.
--COUNT(Product) OVER (PARTITION BY Product)

--note: Counts the total number of rows, including duplicates, not the unique values
--Task - Find the total number of orders

SELECT * FROM Sales.Orders
SELECT COUNT(*) TotalOrders
FROM Sales.Orders

--Use CASE- Overall Analysis-> Snapshot of the Entire Data

--SQL Task - Find the Total numbers of Orders Additionally provide details such order id and order date
SELECT 
     OrderID,
	 OrderDate,
	 COUNT(*) OVER() TotalOrders
FROM Sales.Orders

--Task- Find the total orders for each Customers
SELECT 
     OrderID,
	 OrderDate,
	 CustomerId,
	 COUNT(*) OVER() TotalOrders,
	 COUNT(*) OVER( PARTITION BY CustomerID) OrderBYCustomerID
FROM Sales.Orders

--# Use Case : TOTAL PER GROUPS : Group wise analysis to understand patterns within different categories

--Find the total number of customers, additionally provide all customer  details
SELECT * FROM Sales.Customers

SELECT
COUNT(CustomerID) AS totalCustomers
FROM Sales.Customers

SELECT *,
COUNT(*) OVER() TotalCustomers
FROM Sales.Customers
--Gives details also

--Find the total Orders for each customer

SELECT * FROM  Sales.Orders
SELECT OrderID,
       OrderDate,
	   CustomerID,
	   COUNT(*) OVER() TotalOrders,
	   COUNT(*) OVER(PARTITION BY CustomerId) OrdersForEachCustomer
FROM Sales.Orders.

--Find the total number of scores for the customers Additionally provide customer details,
 SELECT * FROM Sales.Customers

SELECT *,
COUNT(*) OVER() TotalCustomers,
SUM(Score) OVER() TotalScores,
SUM(Score) OVER(PARTITION BY Country) Scorebycountry
FROM Sales.Customers

--USE CASE: 3. Data Quality Check: Detecting number of nulls by comparing to  total nmber of rows

--Data Quality issue: Duplicates leads to inaccuracies in analysis COUNT() can be used to identify duplicates
--SQL Task -- Check whether the table 'Orders' contains any duplicate rows

SELECT 
     OrderId,
	 COUNT(*) OVER(PARTITION BY OrderID) checkpk
FROM Sales.Orders

--EXp: Maximum no of rows for each window id = 1

SELECT * FROM  Sales. OrdersArchive
SELECT 
     OrderId,
	 COUNT(*) OVER(PARTITION BY OrderID) checkpk
FROM Sales.OrdersArchive

--#4 USE CASE:- Identify Duplicates - Identify duplicates rows to improve data Quality
SELECT 
* 
FROM (SELECT
            OrderID,
			COUNT(*) OVER(PARTITION BY OrderID) CheckPK
			FROM Sales.OrdersArchive
)t WHERE CheckPK > 1

