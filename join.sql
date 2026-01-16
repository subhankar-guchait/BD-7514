-- JOIN: JOIN is used to combine rows from two or more tables, based on a related column between them.

--INNER JOIN : Returns only the matching rows from both tables;

SELECT (user_name,email,order_id,item,amount)
from customers
INNER JOIN orders on customers.customer_id = orders.customer_id;

-- LEFT JOIN : Returns all rows from the left table, and matching rows from the right table. If no match, NULLs appear from the right.

SELECT (user_name,email,order_id,item,amount)
from customers
LEFT JOIN orders on customers.customer_id = orders.customer_id;

-- RIGHT JOIN : Returns all rows from the right table, and matching rows from the left table. If no match, NULLs appear from the left.

SELECT (user_name,email,order_id,item,amount)
from customers
RIGHT JOIN orders on customers.customer_id = orders.customer_id;

-- FULL JOIN : Returns all rows when there is a match in either left or right table. If no match, NULLs appear from the non-matching side.

SELECT (user_name,email,order_id,item,amount)
from customers
FULL JOIN orders on customers.customer_id = orders.customer_id;

-- CROSS JOIN: The CROSS JOIN keyword matches ALL records from the "left" table with EACH record from the "right" table.
-- all records from the "right" table will be returned for each record in the "left" table.
-- means all  possible combination of rows from both tables

SELECT (user_name,email,order_id,item,amount)
from customers
CROSS JOIN orders;

--cross join is usefull when i need to generate combinations like generating all possible pairs of products for a recommendation system.