--RANKING USING 6 DUFFERENT WINDOW FUNCTIONS
--ROW_NUMBER | RANK | DENSE_RANK | NTILE | CUME_DIST | PERCENT_RANK

--RANKING FUNCTIONS:-TOP/BOTTOM N Analysis
--THERE TWO TYPES 1. INTEGER BASED RANKING 
--ROW_NUMBER(), RANK(), DENSE_RANK(), NTILE()

--2. PERCENTAGE BASED RANKING:Distribution Analysis
--CUME_DIST, PERCENT_RANK()

--RANK FUNCTIONS SYNTAX

--RANK() OVER(PARTITION BY ProductID ORDER BY Sales)
--Expression : Empty, Partition is optional , order by Required, Frame clause not allowed

--1.ROW_NUMBER(): Assign a unique number to each row , it does'nt handle ties(Duplicate Entries)
--Uunique ranking, without gaps but do not handle duplicates ties.

--TASK: Rank the orders based on their sales  from Highest to lowest->

SELECT 
     OrderId,
	 ProductId,
	 Sales,
	 ROW_NUMBER() OVER(ORDER BY Sales DESC) SalesRankRow
FROM Sales.Orders


--USE CASE: 1. TOP-N-Analysis
--Analysis the top performers to do targeted marketing
--Find the Top Highest Sales for each Product 
SELECT * 
FROM(

SELECT 
     OrderId,
	 ProductId,
	 Sales,
	 ROW_NUMBER() OVER (PARTITION BY  ProductID ORDER BY Sales DESC) RankByProduct
FROM Sales.Orders
)t WHERE RankByProduct = 1


--USECASE: 2 BOTTOM-N-Analysis
--Helps analysis the underperformance to manage risk and go to Optimizations
--ex: lowest performance employee, productetc

--TASK: Find the Lowest 2 customers based on their Total Sales
SELECT * 
FROM(
SELECT
    CustomerID,
	SUM(Sales) TotalSales,
	ROW_NUMBER() OVER (ORDER BY SUM(Sales)) RankCustomers
FROM Sales.Orders
GROUP BY CustomerID
)t WHERE RankCustomers < = 2

--NOTE: COLUMN used in Group By must match with Window Function

--USE CASE: 3 GENERATE UNIQUE IDs
--Helps to assign unique identifier for each row to help paginating 

---Assign unique IDs to the Row of 'OrdersArchive' Table
SELECT 
 OrderID, 
 OrderDate,
ROW_NUMBER() OVER(ORDER BY OrderID, OrderDate) UniqueDate
FROM Sales.OrdersArchive

--USE CASE 4: Identify Duplicates
--Identify and remove duplicate rows to improve Data Quality

--SQL Tassk: Identify Duplicate Rows in the table 'Orders Archive' and return a clean result without any Duplicates
SELECT * FROM (
SELECT
ROW_NUMBER() OVER( PARTITION BY OrderID ORDER BY CreationTime DESC) RN,
* 
FROM Sales.OrdersArchive
)t WHERE RN = 1

--2. RANK()
--Assign a rank to each row, It handles Ties , Gaps in Ranking
--Syntax: RANK() OVER(ORDER BY SALES DESC)

--SYNTAX: Rank the orders based on their  sales from highest to lowest 

SELECT 
     OrderId,
	 ProductId,
	 Sales,
	 RANK() OVER(ORDER BY Sales DESC) SalesRankRow
FROM Sales.Orders


--3. DENSE_RANK():
--Assign a rank to each row
--It Handle Ties, Does'nt Leaves Gaps

--Rank the  orders based on their sales from highest to lowest 
SELECT	
     OrderID,
	 ProductId,
	 Sales,
	 DENSE_RANK() OVER( ORDER BY Sales DESC) SalesDenseRank
	 FROM Sales.Orders

--4. NTILE(n)
--Divides the rows into a specified number of approximately equal groups(Buckets)
--NTILE(2) OVER(ORDER BY Sales DESC)
--RULE : Large Group will come First
--BUCKET SIZE = Number of Rows/ No of Buckets

SELECT 
    OrderID, 
	Sales,
	NTILE(1) OVER(ORDER BY Sales DESC) OneBucket,
	NTILE(2) OVER(ORDER BY Sales DESC) TwoBucket,
	NTILE(3) OVER(ORDER BY Sales DESC) ThreeBucket
	FROM Sales.Orders

--Use case : Data Segmentation: Diving dataset into distinct subsets based on certain criteria


--Segment all orders into 3 Categories
--HIGHT, MEDIUM, and LOW Sales


SELECT
*,
CASE WHEN Buckets = 1 THEN 'HIGH'
     WHEN Buckets = 2 THEN 'MEDIUM'
     WHEN Buckets = 3 THEN 'LOW'
END SalesSegmentations
FROM(
SELECT 
    OrderID, 
	Sales,
	NTILE(3) OVER(ORDER BY Sales DESC) Buckets
	FROM Sales.Orders
)t

--USE CASE : EQUALIZING THE DATA: In order to Export the data , divide the orders into 2 Groups
SELECT
NTILE(2) OVER(ORDER BY OrderID) Buckets,
* 
FROM Sales.Orders