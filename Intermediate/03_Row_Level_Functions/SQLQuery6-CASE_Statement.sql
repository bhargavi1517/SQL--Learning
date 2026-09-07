--CASE STATEMENTS

--Evaluates a list of conditions and returns a value when the first condition is met.

--CASE
--    WHEN Condition 1 THEN result1
--    WHEN Condition 2 THEN result2
--      .
--      .
--	    .
--ELSE result
--END

--How SQL Executes Case Statement 
--CASE

--    WHEN Sales > 50 THEN 'HIGH'
--END

CASE  
    WHEN Sales > 50 THEN 'HIGH'
	WHEN Sales > 20 THEN 'Medium'
	ELSE 'Low'
END

--use case : Categorizing data
--Data Transformation
--Derive New information
--Create new columns based on Existing

--Categorizing Data 
--Group the data into diff Categories based pn certain conditions

--Task:- Generate a report Showing the Takes Sales for each Category:-
--Hight: if the sales Higher than 50 
--Medium: if the Sales between 20 and 50
--Low: if the sales equal or lower than 20
--Sort the result from Lowest to Highest

SELECT
OrderID,
Sales
FROM 
Sales.Orders

SELECT 
Category,
SUM(Sales) AS TotalSales
FROM (
SELECT 
OrderId,
Sales,
CASE
   WHEN Sales > 50 THEN 'High'
   WHEN Sales > 20 THEN 'Medium'
   ELSE 'Low'
END Category
FROM Sales.Orders
) t
GROUP BY Category
ORDER BY TotalSales DESC

--Rules:- The data Type of the results must be matching


--MAPPING VALUES--

--Transform the valuues from one value to Another
--Retrieve employee details with gender displayed as full text

SELECT
EmployeeID,
FirstName,
LastName,
Gender,
CASE 
    WHEN Gender = 'F' THEN 'Female'
	WHEN Gender = 'M' THEN 'Male'
	ELSE 'Not Available'

END GenderFullText
FROM Sales.Employees


--HANDLING NULLS--
--Find the avg scores of Customers and treat Nulss as 0
--Additionally Provide details such customers ID and LastName

SELECT 
CustomerID,
LastName,
Score,
CASE
   WHEN Score IS NULL THEN 0
   ELSE Score
END ScoreClean,
AVG(Score) OVER() AvgCustomer
FROM Sales.Customers


SELECT 
CustomerID,
LastName,
Score,
CASE
   WHEN Score IS NULL THEN 0
   ELSE Score
END ScoreClean,

AVG(Case
      WHEN Score IS NULL THEN 0
	  ELSE Score
   END) OVER () AvgCustomerClean,
AVG(Score) OVER() AvgCustomer
FROM Sales.Customers

--CONDITIONAL AGGREGATION--

--Apply aggregate functions only on subsets of data that fulfill certain certain conditions.

--Count how manytimes each customer has made order with sales greater than 30

--step: Create flag with binary values (0,1) to mark rows that meet certain criteria
--step: Summarize the Flag

SELECT
     CustomerId,
	 SUM(CASE
	        WHEN Sales > 30 THEN 1
			ELSE 0
	  END) TotalOrdersHighSales,
	  COUNT(*) TotalOrders
FROM Sales.Orders
GROUP BY CustomerId

--CASE STATEMENT-- 
--Evaluates a list of conditions and returns  a value when the first condition is met
--Rules :-The datatype of the result must be matching