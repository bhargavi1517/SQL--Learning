--Window Analytical Functions ---
--Accesss a value from other Row--

--What are value functions ?
--To Compare Sales-> Current and Next Month 

--Windows Analytical Functions-- 
--VALUE FUNCTIONS---


--FIRST_VALUE | LAST-VALUE | LEAD | LAG --

--LEAD: Returns the value from subsequent Row
--Access a vlaue from the next row within a window
--Ex: LEAD(Sales, 2, 0) OVER(ORDER BY OrderDate)
--LEAD(Epr, offset, default)
--Expr : All Types of Data types
--Partition clause : optional,
--Order by : Required 
--Frame Clause : Not allowed




--EX : LEAD(Sales) OVER (ORDER BY Month)
--Find Sales of the Next Month-> Find the Sales of two months ahead  


--LAG: Access a value from previous row within a window
--LAG(Sales, 2, 0) OVER(ORDER BY OrderDate)
--LAG(Expr, offset, default)
--Expr : All Types of Data types
--Partition clause : optional,
--Order by : Required 
--Frame Clause : Not allowed


--Ex: LAG(Sales) OVER ( ORDER BY Month)
--Find the Sales  of Previous Month



-- MIN / MAX USECASE ---

-- (MOM) Month-overmonth analysis

--SQL Task : Analyze the month performance by finding the percentage change in sales between the current and previous month)
--use case - time series Analysis 
-- the process of analyzing the  data  to understand Patterns, Trends and Behavious over Time


--Year-Over-Year (YOY)
--Analyze the overall growth or decline of the business's performance over time 

--Month-over-month (Mom)
--Analyze short Term trends and discover patterns in Seasonality
--Analyze the month-over-month performance by finding the percentage change in sales between the current  and previous months 


SELECT 
     OrderId,
	 OrderDate,
	 Sales
FROM Sales.Orders

--step : MONTH : Extract and return the month from the given date 

SELECT 
	 MONTH(OrderDate) OrderMonth,
	 SUM(Sales) CurrentMonthSales,
	 LAG(SUM(Sales)) OVER(ORDER BY Month(OrderDate)) PreviousMonthSales
FROM Sales.Orders
Group By MONTH(OrderDate)

--step 3:

SELECT *,
CurrentMonthSales - PreviousMonthSales AS MOM_Change,
ROUND(CAST ((CurrentMonthSales - PreviousMonthSales) AS FLOAT) / PreviousMonthSales * 100, 1) AS MoM_Perc

FROM(

SELECT 
	 MONTH(OrderDate) OrderMonth,
	 SUM(Sales) CurrentMonthSales,
	 LAG(SUM(Sales)) OVER(ORDER BY Month(OrderDate)) PreviousMonthSales
FROM Sales.Orders
Group By MONTH(OrderDate)

)t


--In Order to Analyze customer Loyalty - rank customer based on the average days between their order
--Customer Retention Analysis--
SELECT
    CustomerId,
    AVG(DayUntilNextOrder) AS AvgDay,
    RANK() OVER (ORDER BY AVG(DayUntilNextOrder)) AS Ranking
FROM (
    SELECT
        OrderId,
        CustomerId,
        OrderDate AS CurrentOrder,
        LEAD(OrderDate) OVER (PARTITION BY CustomerId ORDER BY OrderDate) AS NextOrder,
        DATEDIFF(DAY, OrderDate,
                 LEAD(OrderDate) OVER (PARTITION BY CustomerId ORDER BY OrderDate)) AS DayUntilNextOrder
    FROM Sales.Orders
) t
GROUP BY CustomerId;





--FIRST_VALUE(Expr)
--Access a value from the first row within a window
--Expr : All Types of Data types
--Partition clause : optional,
--Order by : Required 
--Frame Clause : optional

--LAST_VALUE(Expr)
--Access a value from the last row within window
--Expr : All Types of Data types
--Partition clause : optional,
--Order by : Required 
--Frame Clause : should be used

--Find the lowest and highest sales for each product

SELECT
    OrderID,
    ProductID,
    Sales,
    FIRST_VALUE(Sales) OVER (PARTITION BY ProductID ORDER BY Sales) AS LowestSales,
    LAST_VALUE(Sales) OVER (
        PARTITION BY ProductID
        ORDER BY Sales
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
    ) AS HighestSales
FROM Sales.Orders;



