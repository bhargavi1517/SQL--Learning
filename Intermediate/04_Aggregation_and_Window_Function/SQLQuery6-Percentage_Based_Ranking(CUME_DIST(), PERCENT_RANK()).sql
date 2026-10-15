--PERCENTAGE BASED RANKING--

--1.CUME_DIST 
--2.PERCENT_RANK

--PERCENTAGE BASED RANKING : Continuous Values: 0 to 1--

--CUME_DIST: Formula: Position Nr/Number of Rows

--PERCENT_RANK: Formula: Position Nr - 1/Number of Rows - 1

--1.CUME_DIST: Ranking Window Function: Cumulative Distribution Calculates the distribution of data points within Window.
--SYNTAX: CUME_DIST() OVER (ORDER BY Sales DESC)
--Inclusive (The current row is included


--TIE RULE: The position of the last occurence of the same value--


--2. PERCENT_RANK: Calculates the Relative position of each Row
--SYNTAX: PERCENT_RANK() OVER (ORDER BY Sales DESC)
--Exclusive (The Current Row is Excluded

--Percent_Rank = Position Nr -1/ Number of Rows-1
--Tie Rule: The position of the first occurence of the same value

--SQL TASK : Find the products that fall within the highest 40% of prices

SELECT *,
CONCAT(DistRank * 100, '%')
FROM (
SELECT
     Product,
	 Price,
	 CUME_DIST() OVER (ORDER BY Price DESC) DistRank
FROM Sales.Products
)t 
WHERE DistRank <= 0.4


SELECT *,
CONCAT(DistRank * 100, '%')
FROM (
SELECT
     Product,
	 Price,
	 PERCENT_RANK() OVER (ORDER BY Price DESC) DistRank
FROM Sales.Products
)t 
WHERE DistRank <= 0.4
