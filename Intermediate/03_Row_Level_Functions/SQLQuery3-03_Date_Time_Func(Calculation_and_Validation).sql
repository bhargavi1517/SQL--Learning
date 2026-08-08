--Functions Used to Calculate the Date--
--1.DATEADD
--2.DATEDIFF

--1.DATEADD : Adds or Subtracts a specific time interval from a date

--Date : 2025-08-20 -> +3(years) -> new date ->  2028-08-20
--+2 months -> new date -> 2025-10-20 same for days 

--SYNTAX: DATEADD(part, interval, date)

--here, part : part where you want to make changes ex: year, day, month
--interval means the diff you want to add or subtract
--date: in which date you want to make changes

SELECT 
 * FROM Sales.Orders

 SELECT 
 OrderID,
 OrderDate,
 DATEADD(month, 3, OrderDate) AS ThreeMonthsLater,
 DATEADD(year, 2, OrderDate) AS ThreeYearsLater
 FROM Sales.Orders



--2.DATEDIFF : Allows us find the difference between two Dates

--Ex IF we have OrderDate 2025-08-20 -> using DATEDIFF() -> Shipping Date 2026-02-01 
--Difference betwen order and ship date : Year : 1, Month : 3 and Day : 68

--SYNTAX: DATEDIFF(part, start_date, end_date)
--Ex:  DATEDIFF(year, start_date, end_date)

--Calculate the age of employees
SELECT
EmployeeID,
BirthDate,
DATEDIFF (Year, BirthDate, GETDATE()) Age
FROM Sales.Employees

--Find the average shipping duration in days for each month--

SELECT 
OrderID,
OrderDate,
ShipDate
FROM Sales.Orders

SELECT 
OrderID,
OrderDate,
ShipDate,
DATEDIFF(day, OrderDate, ShipDate) Day2Ship
FROM Sales.Orders

SELECT
MONTH(OrderDate) AS OrderDate,
AVG(DATEDIFF(day, OrderDate, ShipDate)) AvgShip

FROM Sales.Orders
GROUP BY MONTH (OrderDate)


--Time Gap Analysis--
--Find the number of Days Between each order and the previous order--
--LAG() - Access a value from the Previous Row

SELECT
OrderID,
OrderDate
FROM Sales.Orders

SELECT 
OrderID,
OrderDate CurrentOrderDate,
LAG(OrderDate) OVER (ORDER BY OrderDate) PreviousOrderDate,
DATEDIFF(day, LAG(OrderDate) OVER (ORDER BY OrderDate), OrderDate) NrOfDays
FROM Sales.Orders


--VALIDATION---
--ISDATE--

--Checks if a value is a date 
--Returns 1 if a the string value is a valid

--SYNTAX: ISDATE(Value)
--ISDATE('2025-08-20')
--ISDATE(2025)

SELECT
ISDATE('123') DateCheck1,
ISDATE('2025-08-20') DateCheck2,
ISDATE('20-08-2025') DateCheck3,
ISDATE('2004') DateCheck4,
ISDATE('08') DateCheck5
