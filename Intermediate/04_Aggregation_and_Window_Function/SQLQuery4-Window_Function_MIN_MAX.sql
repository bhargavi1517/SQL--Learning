--Aggregate Window Function--
--MIN_MAX--

--MIN--
--Returns the lowest value within the window--

--MAX--
--Returns the highest, vale within the window--

--MIN(Sales) OVER(PARTITION BY Product)
--MAX(Sales) OVER(PARTITION BY Product)

--TASk : Find the highest and lowest sales of all orders
--Find the highest and lowest sales for each Product
--Additionally provide details such orderid, orderdate


SELECT 
      OrderID,
	  ProductId,
	  OrderDate,
	  Sales,
	  MAX(Sales) OVER() MaxSales,
	  MIN(Sales) OVER() MinSales,
	  MAX(Sales) OVER(PARTITION BY ProductID) MaxProductSales,
	  MIN(Sales) OVER(PARTITION BY ProductID) MinProductSales

FROM Sales.Orders

--Show the Employees who have the Highest Salaries--
SELECT * FROM(
SELECT *,
MAX(Salary) OVER() HighestSalary
FROM Sales.Employees
)t WHERE Salary = HighestSalary

--Find the deviation of each sale from both the minimum and maximum sales amounts
SELECT 
      OrderID,
	  ProductId,
	  OrderDate,
	  Sales,
	  MAX(Sales) OVER() MaxSales,
	  MIN(Sales) OVER() MinSales,
	  Sales - MIN(Sales) OVER() DeviationFromMin,
	  Sales - MAX(Sales) OVER() DeviationFromMin

FROM Sales.Orders