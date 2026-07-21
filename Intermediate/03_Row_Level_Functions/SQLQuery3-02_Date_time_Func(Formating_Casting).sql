--FORMAT & CASTING--

--2025-08-20  18:55:45--
--YYYY-MM-dd   HH:mm:ss  --International Standart


--What are Formating and Casting?--
--Changing the format of a value from one to another changing how the data looks.

--formating:
--FOR DATE:
--2025-08-20 ->FORMANT -> MM/dd/YY 

--2025-08-20 -> CONVERT-> STYLE: 6 : 20 Aug 2025
--                       STYLE: 112 : 20250820

--Casting:

--String: '123' -> 123 Number
--Date -> string
--string -> date

--1.FORMAT: changes time  and date value

--SYNTAX : FORMAT(value, format [, culturel])
--EX: FORMAT(OrderDate, 'dd/MM/yyyy')

SELECT
OrderID,
CreationTime,
FORMAT(CreationTime, 'MM-dd-yyyy') USA_Format,
FORMAT(CreationTime, 'dd-MM-yyyy') Europe_Format,
FORMAT(CreationTime, 'dd') dd,
FORMAT(CreationTime, 'ddd') ddd,
FORMAT(CreationTime, 'dddd') dddd,
FORMAT(CreationTime, 'MM') mm,
FORMAT(CreationTime, 'MMM') mmm
FROM Sales.Orders

--Show Creation Time using the following format:
--Day Web Jan  Q1 2025 12:34:56 PM

SELECT 
OrderID,
CreationTime,
'DAY '  + FORMAT(CreationTime, 'ddd MMM') +
' Q' + DATENAME(quarter, CreationTime) + '' +
FORMAT(CreationTime, 'yyyy hh:mm:ss tt') CustomeFormat
FROM Sales.Orders

--usecase : data aggregation

SELECT 
FORMAT(OrderDate, 'MMM yy') OrderDate,
COUNT(*) 
FROM Sales.Orders
GROUP BY FORMAT(OrderDate, 'MMM yy')

--Data Standarization.


--2.CONVERT()
-- Converts date or time value to a different data type & formats the value

--SYNTAX: CONVERT(data_type, value [, style])
--CONVERT(INT, '124') OR CONVERT(VARCHAR, OrderDate, '34')
--style is optional 

SELECT 
CONVERT(INT, '123') AS [String to Int Convert],
CONVERT(DATE, '2025-08-20') AS [String to Date Convert], 
CreationTime,
CONVERT(DATE, CreationTime) AS [Datetime to Date CONVERT]
FROM Sales.Orders

--3.CAST() : Converts one data type to another

--SYNTAX : CAST(value AS data_type)
--ex: CAST('123' AS INT)

SELECT
CAST('123' AS INT) AS [String_to_Int],
CAST(123 AS VARCHAR) AS [Int_to_string],
CreationTime,
CAST(CreationTime AS DATE) AS [Datetime to  Date]
FROM Sales.Orders

--FORMAT() VS CONVERT() VS CAST()--

--CAST: CASTING: Anytype to Anytype & FORMATING: No formating
--CONVERT: CASTING Any type to anytype & FORMATING : Formats only Date & Time
--FORMAT: Any type to only string & Formats Date & Time and Numbers


/* ==============================================================================
   NUMERIC FORMAT SPECIFIERS
===============================================================================*/

SELECT 'N' AS FormatType, FORMAT(1234.56, 'N') AS FormattedValue
UNION ALL
SELECT 'P' AS FormatType, FORMAT(1234.56, 'P') AS FormattedValue
UNION ALL
SELECT 'C' AS FormatType, FORMAT(1234.56, 'C') AS FormattedValue
UNION ALL
SELECT 'E' AS FormatType, FORMAT(1234.56, 'E') AS FormattedValue
UNION ALL
SELECT 'F' AS FormatType, FORMAT(1234.56, 'F') AS FormattedValue
UNION ALL
SELECT 'N0' AS FormatType, FORMAT(1234.56, 'N0') AS FormattedValue
UNION ALL
SELECT 'N1' AS FormatType, FORMAT(1234.56, 'N1') AS FormattedValue
UNION ALL
SELECT 'N2' AS FormatType, FORMAT(1234.56, 'N2') AS FormattedValue
UNION ALL
SELECT 'N_de-DE' AS FormatType, FORMAT(1234.56, 'N', 'de-DE') AS FormattedValue
UNION ALL
SELECT 'N_en-US' AS FormatType, FORMAT(1234.56, 'N', 'en-US') AS FormattedValue;

/* ==============================================================================
   DATE FORMAT SPECIFIERS
===============================================================================*/

SELECT 
    'D' AS FormatType, 
    FORMAT(GETDATE(), 'D') AS FormattedValue,
    'Full date pattern' AS Description
UNION ALL
SELECT 
    'd', 
    FORMAT(GETDATE(), 'd'), 
    'Short date pattern'
UNION ALL
SELECT 
    'dd', 
    FORMAT(GETDATE(), 'dd'), 
    'Day of month with leading zero'
UNION ALL
SELECT 
    'ddd', 
    FORMAT(GETDATE(), 'ddd'), 
    'Abbreviated name of day'
UNION ALL
SELECT 
    'dddd', 
    FORMAT(GETDATE(), 'dddd'), 
    'Full name of day'
UNION ALL
SELECT 
    'M', 
    FORMAT(GETDATE(), 'M'), 
    'Month without leading zero'
UNION ALL
SELECT 
    'MM', 
    FORMAT(GETDATE(), 'MM'), 
    'Month with leading zero'
UNION ALL
SELECT 
    'MMM', 
    FORMAT(GETDATE(), 'MMM'), 
    'Abbreviated name of month'
UNION ALL
SELECT 
    'MMMM', 
    FORMAT(GETDATE(), 'MMMM'), 
    'Full name of month'
UNION ALL
SELECT 
    'yy', 
    FORMAT(GETDATE(), 'yy'), 
    'Two-digit year'
UNION ALL
SELECT 
    'yyyy', 
    FORMAT(GETDATE(), 'yyyy'), 
    'Four-digit year'
UNION ALL
SELECT 
    'hh', 
    FORMAT(GETDATE(), 'hh'), 
    'Hour in 12-hour clock with leading zero'
UNION ALL
SELECT 
    'HH', 
    FORMAT(GETDATE(), 'HH'), 
    'Hour in 24-hour clock with leading zero'
UNION ALL
SELECT 
    'm', 
    FORMAT(GETDATE(), 'm'), 
    'Minutes without leading zero'
UNION ALL
SELECT 
    'mm', 
    FORMAT(GETDATE(), 'mm'), 
    'Minutes with leading zero'
UNION ALL
SELECT 
    's', 
    FORMAT(GETDATE(), 's'), 
    'Seconds without leading zero'
UNION ALL
SELECT 
    'ss', 
    FORMAT(GETDATE(), 'ss'), 
    'Seconds with leading zero'
UNION ALL
SELECT 
    'f', 
    FORMAT(GETDATE(), 'f'), 
    'Tenths of a second'
UNION ALL
SELECT 
    'ff', 
    FORMAT(GETDATE(), 'ff'), 
    'Hundredths of a second'
UNION ALL
SELECT 
    'fff', 
    FORMAT(GETDATE(), 'fff'), 
    'Milliseconds'
UNION ALL
SELECT 
    'T', 
    FORMAT(GETDATE(), 'T'), 
    'Full AM/PM designator'
UNION ALL
SELECT 
    't', 
    FORMAT(GETDATE(), 't'), 
    'Single character AM/PM designator'
UNION ALL
SELECT 
    'tt', 
    FORMAT(GETDATE(), 'tt'), 
    'Two character AM/PM designator';