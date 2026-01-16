-- insert data into tables

-- insert in customers table
INSERT INTO customers(user_name,email,age,country) VALUES
('alice', 'alice@example.com', 30, 'USA'),
('bob', 'bob@example.com', 25, 'Canada'),
('charlie', 'charlie@example.com', 35, 'USA'),
('subha', 'subha@medianv.com', 25, 'India');

-- insert in orders table
INSERT INTO orders(item,amount,customer_id) VALUES
('Laptop', 1200.00, 1),
('Smartphone', 800.00, 2),
('Tablet', 300.00, 1),
('Headphones', 150.00, 3),
('Smartwatch', 200.00, 4);


