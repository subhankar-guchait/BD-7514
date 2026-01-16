--Having: Filters groups after aggregation
-- only used with group by or aggregate functions
-- apply filter after grouping is done

-- ex: Retrieve customers who have spent more than $600 in total orders
SELECT customer_id, SUM(amount) AS total_spent
FROM Orders
GROUP BY customer_id
HAVING SUM(amount) > 600;

-- ex: Find items that have been ordered more than 5 times
SELECT item, COUNT(order_id) AS order_count
FROM Orders
GROUP BY item
HAVING COUNT(order_id) > 5;

-- NOTE:
--  WHERE → Row-level filter, applied before grouping, no aggregates.
--  HAVING → Group-level filter, applied after grouping, supports aggregates