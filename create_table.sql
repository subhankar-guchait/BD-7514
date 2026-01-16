-- create table

-- customers table

CREATE TABLE customers (
customer_id SERIAL PRIMARY KEY,
user_name VARCHAR(50) UNIQUE NOT NULL,
email VARCHAR(100) UNIQUE NOT NULL,
age INT,
country VARCHAR(50)
);

-- orders table

CREATE TABLE orders (
order_id SERIAL PRIMARY KEY,
item VARCHAR(100) NOT NULL,
amount DECIMAL(10,2) NOT NULL,
customer_id INT NOT NULL REFERENCES customers(customer_id)
);