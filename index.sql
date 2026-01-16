-- An index  is a tool that helps to speed up the process of finding data in a table.
-- Without an index, PostgreSQL has to look at every row to find what you need, which can be slow for large tables.

-- it has two main types:
-- primary index: created automatically when a primary key is defined. It ensures that the key is unique and helps in quick lookups.
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    user_name VARCHAR(50),
    email VARCHAR(100),
    age INT,
    country VARCHAR(50)
);

-- secondary index: created on other columns to improve search performance for those specific columns.
-- example: create an index on the email column of the customers table to speed up searches based on email addresses. 
CREATE INDEX idx_customers_email ON customers(email);
-- example: create an index on the item column of the orders table to speed up searches based on item names.
CREATE INDEX idx_orders_item ON orders(item);
