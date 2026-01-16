-- ORDER BY is used to sort data

--ex:

-- Retrieve all customers sorted by age in ascending order
SELECT * FROM customers ORDER BY age ASC;

-- Retrieve all orders sorted by amount in descending order
SELECT * FROM orders ORDER BY amount DESC;
-- Retrieve all customers sorted by country (ascending) and then by age (descending)
SELECT * FROM customers ORDER BY country ASC, age DESC; -- for string values it will be sorted in alphabetical order

