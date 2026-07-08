--Data Manipulation Language

--1.INSERT 
--2.UPDATE 
--3.DELETE

--1.INSERT
--Inserting Values Manually or Using Another Source Table

SELECT * FROM customers

INSERT INTO customers(id, first_name, country, score)
VALUES (6, 'Bhargavi', 'India', 1000)
SELECT * FROM customers

--Always list columns explicitly for clarity and maintainability

--ORDER : Columns and Values must be in Same order.
--RULE : No of Columns = No of Values

INSERT INTO customers(id, first_name)
VALUES (7 ,'Anna')

--INSERT USING ANOTHER SOURCE TABLE--

--Copy data from source table 'customers' into 'persons'

SELECT * FROM customers
SELECT * FROM persons

INSERT INTO persons (id, person_name, birth_date, email)
SELECT
id, first_name, NULL, 'UNKNOWN'
FROM customers
SELECT * FROM persons


--2.UPDATE--

--Used for changing data of existing row

--UPDATE table_name
--SET column1 = value,
   -- column2 = value
--WHERE <Condition>

--NOTE: always use "WHERE" to avoid updating all rows unintentionally

--Task : Change the score of customer 6 to 0

UPDATE customers
       SET score = 1000
WHERE id = 6

SELECT * FROM customers

--Task: change the score of customer 6 to 0 and update country to "UK"

UPDATE customers
      SET score = 0,
	      country = 'UK'
WHERE id = 6

--3.DELETE--

--Removes existing Data from table

--DELETE FROM table_name
--WHERE <Condition>

--NOTE: always use WHERE to avoid deleting all rows unintentionally

--TASK : Delete all customers with an ID  greater than 5
SELECT * FROM customers

DELETE FROM customers
WHERE id > 5

SELECT * FROM customers

--TRUNCATE
--clears the whole table at once without checking or logging

SELECT * FROM persons
TRUNCATE TABLE persons



