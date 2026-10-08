--Aggregate Window Function--

--SUM--
--Returns sum of values within a window

--SYNTAX:
--SUM(Sales) OVER(PARTITION BY Product)
--Sum accepts only numbers

--Task
--find the total sales across all orders and
-- find the total sales for each product
--Adiitionally, Provide details such as orderID, and Order Date


SELECT* FROM Sales.Orders

SELECT
     OrderID,
	 OrderDate,
	 Sales,
	 ProductID,
	 SUM(Sales) Over() TotalSales,
	 SUM(Sales) OVER(PARTITION BY ProductID) SalesByProduct
FROM Sales.Orders


--Find the percentage contribution of each product sales to the total sales

--SELECT
--     OrderID,
--	 Sales,
--	 ProductID,
--	 SUM(Sales) Over() TotalSales,
--	 ROUND(CAST(Sales AS float) | SUM(Sales) OVER()* 100 PercentageOfTotal

--FROM Sales.Orders

--AVG-- Window Function: Returns the avg of values within a window

--SYNTAX: AVG(Sales) OVER(PARTITION BY Product)

--Task: find the avg sales across all orders and Find the avg Sales for each Product
--Additionally provide details such orderId, order date
SELECT 
     OrderID,
	 OrderDate,
	 Sales,
	 AVG(Sales) OVER() AvgSales,
	 AVG(Sales) OVER(PARTITION BY ProductID) SalesByProduct
FROM Sales.Orders
-


SELECT * FROM Sales.Customers

--Find the average Scores of customers , Additionally provide details such customerID and LastName

SELECT
     CustomerId,
	 LastName,
	 Score,
	 AVG(Score) OVER() AvgScore
FROM Sales.Customers

--COALESCE Replaces NULLS with Specified value
SELECT
     CustomerId,
	 LastName,
	 Score,
	 COALESCE(Score, 0) CustomerScore,
	 AVG(Score) OVER() AvgScore,
	 AVG(COALESCE(Score, 0)) OVER() AvgScoreWithoutNull
FROM Sales.Customers

--Find all orders where sales are higher than the avg sales across all orders
SELECT * FROM Sales.Orders

SELECT * 
FROM(
SELECT 
     OrderID,
	 ProductID,
	 Sales,
	 AVG(Sales) OVER() AvgSales
FROM Sales.Orders
)t WHERE Sales > AvgSales


