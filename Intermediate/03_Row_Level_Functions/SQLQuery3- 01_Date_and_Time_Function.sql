--Date and Time Functions--

SELECT
OrderId,
ShipDate,
OrderDate,
CreationTime
FROM Sales.Orders

--DATETIME & Values--

--Date column from a Table
--Hardcoded Constant String value
--GATEDATE() function: Returns the current date & time at the moment when the Query is Executed.

--Date and Time functions  has 4 Categories to do Query:

--1.Part Extraction:  DAY(), MONTH(), YEAR(), DATEPART(), DATENAME(), DATETRUNC(), EOMONTH().
--2.Format&Casting: FORMAT(), CONVERT(), CAST().
--3.Calculations: DATEADD(), DATEDIFF().
--4.Validation: ISDATE()

--1.Part Extraction:  DAY(), MONTH(), YEAR(), DATEPART(), DATENAME(), DATETRUNC(), EOMONTH().

--1.DAY(): Returns the day from a date
--Output:  INT

SELECT
OrderId,
CreationTime,
DAY(CreationTime) day
FROM Sales.Orders

--2.YEAR(): Returns the year from a date
--Output:  INT

SELECT
OrderId,
CreationTime,
YEAR(CreationTime) year
FROM Sales.Orders

--3.MONTH(): Returns the month from a date
--Output:  INT

SELECT
OrderId,
CreationTime,
YEAR(CreationTime) year
FROM Sales.Orders


--4.DATEPART(): Returns the specific part of date
--SYNTAX: DATEPART(part, Date)
SELECT
OrderId,
ShipDate,
OrderDate,
CreationTime,
DATEPART(MONTH, CreationTime) AS month,
DATEPART(MINUTE, CreationTime) AS minute,
DATEPART(SECOND, CreationTime) AS secs,
DATEPART(WEEK, CreationTime) AS week

FROM Sales.Orders

--5.DATENAME() : Returns the name of a spcific part of DATE
--OUTPUT - STRING.

--SYNTAX: string

SELECT
OrderId,
ShipDate,
OrderDate,
CreationTime,
DATENAME(MONTH, CreationTime) AS month,
DATENAME(MINUTE, CreationTime) AS minute,
DATENAME(SECOND, CreationTime) AS secs,
DATENAME(WEEK, CreationTime) AS week,
DATENAME(WEEKDAY, CreationTime) AS weekday,
DATENAME(YEAR, CreationTime) AS yrs
FROM Sales.Orders

--USE CASE: Report Sales_by_month

--6.DATETRUNC()-- Truncates the dates to the specific Part.
--OUTPUT : DATETIE

SELECT
OrderId,
ShipDate,
OrderDate,
CreationTime,
DATETRUNC(YEAR, CreationTime) AS yrs_trunc,
DATETRUNC(MONTH, CreationTime) AS month,
DATENAME(DAY, CreationTime) AS weekday,
DATETRUNC(MINUTE, CreationTime) AS minute,
DATETRUNC(SECOND, CreationTime) AS secs,
DATETRUNC(WEEK, CreationTime) AS week
FROM Sales.Orders

--7. EOMONTH()-- End Of Month

SELECT 
OrderID,
CreationTime,
EOMONTH(CreationTime) End_of_month
FROM Sales.Orders

--PART EXTRACTION USE CASE:
--DATA AGGREGATION
--DATA FILTERING