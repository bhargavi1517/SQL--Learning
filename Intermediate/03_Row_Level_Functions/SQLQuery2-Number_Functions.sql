SELECT * FROM Sales.Orders

--Numeric Functions---

--1.ROUND()
SELECT 
3.516,
ROUND(3.516, 2) AS round_2,
ROUND(3.515, 1) AS round_2

--2.ABS()- Returns the abosolute positive value of a number, removing any Negative sign,

SELECT -10,
ABS(-10),
ABS(10)
