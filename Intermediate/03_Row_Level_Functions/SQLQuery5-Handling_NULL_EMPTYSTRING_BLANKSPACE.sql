--NULL : means nothing, unknown!
--EMPTY STRING: string value has zero characters
--BLANK SPACE: '' string value has one or more space characters

WITH Orders AS(
SELECT 1 Id, 'A' Category UNION
SELECT 2, NULL UNION
SELECT 3, '' UNION
SELECT 4, '  '
)
SELECT
*,
DATALENGTH (Category) CategoryLen
FROM Orders

--NULL: Unknown , Data type: Secial Marker, storage:  minmal, Performance: Best, Comparison: IS NULL
--VS
--EMPTY STRING: known, Empty value , Data type: String(0), storage: occupies memory, Performance: fast, Comparison: =''
--VS
--BLANKSPACE: known, space calue , Data type: String(1 or more), storage: occupies memory, Performance: slow, Comparison: = ' '

--HANDLING NULLS:

--DATA POLICY: SET of rules that defines how data should be handled.
--1. Only use NULLS and EMPTY STRINGS but avoid BLANK spaces.
--2.. Only use NULLS and avoid using EMPTY STRINGS and BLANK spaces.
--3. Use the default value 'unknown' and avoid using nulls, empty strings, and blank spaces
--TRIM : Removes unwanted leading and trailing spaces from a string

WITH Orders AS (
SELECT 1 Id, 'A' Category UNION
SELECT 2, NULL UNION
SELECT 3, '' UNION
SELECT 4, '  '
)
SELECT
*,
TRIM(Category) CategoryLen,
DATALENGTH(TRIM(Category)) Policy1
FROM Orders

--2.. Only use NULLS and avoid using EMPTY STRINGS and BLANK spaces.

WITH Orders AS (
SELECT 1 Id, 'A' Category UNION
SELECT 2, NULL UNION
SELECT 3, '' UNION
SELECT 4, '  '
)
SELECT
*,
TRIM(Category) Policy1,
NULLIF(TRIM(Category), '') Policy2
FROM Orders


--3. Use the default value 'unknown' and avoid using nulls, empty strings, and blank spaces

WITH Orders AS (
SELECT 1 Id, 'A' Category UNION
SELECT 2, NULL UNION
SELECT 3, '' UNION
SELECT 4, '  '
)
SELECT
*,
TRIM(Category) Policy1,
NULLIF(TRIM(Category), '') Policy2,
COALESCE(NULLIF(TRIM(Category), ''), 'unknown') Policy3
FROM Orders


--#2 DATA POLICY 2 : USE CASE
--Replacing empty strings and blanks with NULL during data preparation before inserting into a database to optimize strorage and performance.

--#3 Replacing empty strings, blanks, NULL with default value during data preparation before using it in reporting to improve readability and reduce confusion.

--NULL are spcl markers means missing value using nulls can optimize strorage and performance
--Functions :1. To repalce NULL with value use COALESCE | ISNULL 
--2. To replace Value with NULL use NULLIF
--3. To check is theres null or not : IS NULL | IS NOT NULL

-----HANDLE NULLS BEFORE DOING : Data Aggregation, Mathematical Operations, Joining table, Sorting Data, Finding Unmatched data - Left Anti jOin, data policies

