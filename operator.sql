--SQL OPERATOR

-- Equal to : "=" operator
SELECT * FROM customers WHERE customer_id = 2;

-- LESS Than : '<' operator
SELECT * FROM orders WHERE amount < 500.00;

-- GREATER THAN : '>' operator
SELECT * FROM orders WHERE amount > 500.00;

-- Less than or equal to : '<=' operator
SELECT * FROM customers WHERE age <= 30;

-- Greater than or equal to : '>=' operator
SELECT * FROM customers WHERE age >= 30;

-- Not equal to : '!=' or '<>' operator
SELECT * FROM customers WHERE country != 'USA';
SELECT * FROM customers WHERE country <> 'Canada';

-- LIKE operator : used for pattern matching
SELECT * FROM customers WHERE user_name LIKE 'a%'; -- names starting with 'a'
SELECT * FROM customers WHERE email LIKE '%@example.com'; -- emails ending with '@example.com'
SELECT * FROM customers WHERE user_name LIKE '%b%'; -- names containing 'b'
SELECT * FROM customers WHERE user_name LIKE '_o%'; -- names with 'o' as second character
SELECT * FROM customers WHERE user_name LIKE '____'; -- names with exactly 4 characters
SELECT * FROM customers WHERE user_name LIKE 'a%e'; -- names starting with 'a' and ending with 'e'

-- ILIKE operator : case-insensitive pattern matching (PostgreSQL specific)
SELECT * FROM customers WHERE user_name ILIKE 'A%'; -- names starting with 'A' or 'a'

-- AND operator : combines multiple conditions, all must be true
SELECT * FROM customers WHERE country = 'USA' AND age > 30;

-- OR operator : combines multiple conditions, at least one must be true
SELECT * FROM customers WHERE country = 'Canada' OR age < 30;

-- IN operator : checks if a value is within a set of values
SELECT * FROM customers WHERE country IN ('USA', 'Canada');
SELECT * FROM orders WHERE amount IN (150.00, 300.00);

--BETWEEN operator : checks if a value is within a range
SELECT * FROM orders WHERE amount BETWEEN 200.00 AND 800.00;
SELECT * FROM customers WHERE age BETWEEN 25 AND 35;

-- IS NULL operator : checks for NULL values
SELECT * FROM customers WHERE email IS NULL;

-- IS NOT NULL operator : checks for non-NULL values
SELECT * FROM customers WHERE email IS NOT NULL;

-- NOT operator : negates a condition
SELECT * FROM customers WHERE NOT country = 'USA';