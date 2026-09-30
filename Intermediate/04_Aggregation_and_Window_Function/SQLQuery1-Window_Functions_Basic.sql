--WINDOW FUNCTION--(Analytical functions)--
--Performs calculation e.g aggregation on a specific subset of data without losing the level of details of rows

--Group By Vs Window function--
--Group By : Returns a single row for each changes the granularity -> performs simple aggregation

--Window function : Returns the result for each row. The granularity stays the same.->aggregation and gives details


--Group By--
--Find the Total Sales Across All Orders--

SELECT Sales FROM Sales.Orders

SELECT
SUM(Sales) TotalSales
FROM Sales.Orders

SELECT * FROM Sales.Orders

--Find the total for each product--

SELECT * FROM Sales.Orders

SELECT 
   ProductID, 
   SUM(Sales) TotalSales

FROM Sales.Orders
GROUP BY ProductID

--Find the total sales for each product, additionally provide details such order id and order date. --

--SELECT 
  -- OrderID,
   --OrderDate,
   --ProductID, 
   --SUM(Sales) TotalSales
--FROM Sales.Orders
--GROUP BY 

--Group by limit: can't do aggregations and provide details at the same time

--Using Window Function---

SELECT OrderID,
       OrderDate,
	   ProductID,
	   SUM(Sales) OVER(PARTITION BY ProductID) TotalSalesByProducts
FROM Sales.Orders

--Over clause: Tells SQL that functions used is a window function. It defines a window or subset of data

--Partition By : Divides the rows into groups, based on the columns.

--Find the Total Sales across all orders 
--Additionally provide details such orderId, OrderDate.

SELECT * FROM Sales.Orders

SELECT 
OrderID,
OrderDate,
SUM(Sales) OVER ()  TotalSales
FROM Sales.Orders


--Find the Total Sales for each Product 
--Additionally provide details such order Id, order date

SELECT 
OrderID,
OrderDate,
ProductID,
SUM(Sales) OVER (PARTITION BY ProductID) TotalSales
FROM Sales.Orders

--Flexibility of window function
--Allows aggregation of data at different granularities within the same Query

--Find the total sales across all orders
--Find the total Sales for each Product
--Find the total sales for each combination of Product and order status.
--Additionally provide details such orderId, orderdate

SELECT
OrderID,
ProductID,
OrderDate,
OrderStatus,
Sales,
SUM(Sales) OVER() TotalSales,
SUM(Sales) OVER (PARTITION BY ProductID) SalesByProducts,
SUM(SALES) OVER (PARTITION BY ProductID, OrderStatus) SalesByProductsAndStatus
FROM Sales.Orders

--Rank each order based on their from highest to lowest
--Additionally provide details such OrderID, OrderDate

SELECT 
     OrderDate,
	 OrderDate,
	 Sales,
	 RANK() OVER(ORDER BY Sales DESC) RankSales
FROM Sales.Orders

--WINDOW FRAME--
-Defines a subset of rows wihin each row that is relevant for each calculation. We define subset of data not all should involve in calculation

--*Rules: Frame clause can only be used together with order By clause.
--Lower value must be before the Higher Value

SELECT 
   OrderID,
   OrderDate,
   OrderStatus,
   Sales,
   SUM(Sales) OVER (PARTITION BY OrderStatus ORDER BY OrderDate ROWS BETWEEN CURRENT ROW AND 2 FOLLOWING) TotalSales
   FROM Sales.Orders

--RULES FOR WINDOW FUNCTIONS--
--1. Window functions can be used only in select and ORDER BY clauses
--2. Nesting Window Functions After WHERE clause. 
--3. SQL Execte window functions After WHERE clause
--4. Window Function can be used together with group by in the same qiery, only if the same columns are used



--Rank customers based on their Total sales

SELECT 
       CustomerID,
       SUM(Sales) TotalSales,
	   RANK() OVER(ORDER BY SUM(Sales) DESC) RankCustomers
	   FROM Sales.Orders
	   GROUP BY CustomerID


--Find the Total Sales for each order Satus, only for two products 101 and 102

SELECT 
   OrderID,
   OrderDate,
   OrderStatus,
   ProductId,
   Sales,
   SUM(Sales) OVER (PARTITION BY OrderStatus ORDER BY OrderDate) TotalSales
   FROM Sales.Orders
   WHERE ProductID IN (101, 102)