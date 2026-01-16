-- A Trigger in SQL is a special kind of stored procedure that automatically executes (fires) in response to certain events on a table or view.

-- - It runs when an event like `INSERT`, `UPDATE`, or `DELETE` happens.
-- - You don't call a trigger manually — it executes automatically.

--usage scenario:

-- - To enforce business rules automatically (e.g., update stock after a purchase).
-- - To maintain audit logs (track changes in data).
-- - To validate data before insertion or update.

--exammple : create trigger to log changes in customers table
-- Step 1: Create an audit table to store logs

CREATE TABLE customer_audit (
    audit_id SERIAL PRIMARY KEY,
    customer_id INT,
    old_email VARCHAR(100),
    new_email VARCHAR(100),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
-- Step 2: Create a function that will be called by the trigger 
CREATE OR REPLACE FUNCTION log_customer_email_change()
RETURNS TRIGGER AS $$
BEGIN
    IF (OLD.email IS DISTINCT FROM NEW.email) THEN
        INSERT INTO customer_audit (customer_id, old_email, new_email)
        VALUES (OLD.customer_id, OLD.email, NEW.email);
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Step 3: Create the trigger that calls the function on UPDATE of customers table
CREATE TRIGGER trg_log_email_change
AFTER UPDATE ON customers
FOR EACH ROW
EXECUTE FUNCTION log_customer_email_change();

-- Now, whenever a customer's email is updated in the customers table,
-- the trigger will automatically log the change in the customer_audit table.

UPDATE customers
SET email = 'new.email@example.com'
WHERE customer_id = 4;


-- Another example : create a trigger on each time user insert an customer

-- users :- 1,2,3,4,5,6,7,8
 
-- customer
-- id,name,email,age,createdBy,updatedBy
 
-- customer_log
-- id , message , createdAt (Now)
 
-- When the new data inserted in the customer 
-- eg :- subhankar , subhankar@gmail.com , 22,1,1
 
-- Then attached trigger in the customer table and 
-- First Fetch the uname from users then do this
-- id :- 1
-- message :- `${createdBy_user_name} created This Data`
-- Store into customer_log table


-- step 1: create customer_log table

CREATE TABLE customer (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE NOT NULL,
    age INT,
    createdby INT, 
    updatedby INT  
);

CREATE TABLE customer_log (
    id SERIAL PRIMARY KEY,
    message TEXT,
    createdat TIMESTAMP DEFAULT NOW()
);

-- step 2: create function for trigger

CREATE OR REPLACE FUNCTION log_customer_insert()
RETURNS TRIGGER AS $$
DECLARE 
user_name TEXT;
BEGIN
SELECT uname INTO user_name
FROM users
WHERE id = NEW.createdby;

INSERT INTO customer_log(message,createdat)
VALUES(user_name || ' created this data',now());
RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- step 3: create trigger on customer table

CREATE TRIGGER trg_customer_insert_log
AFTER INSERT ON customer
FOR EACH ROW
EXECUTE FUNCTION log_customer_insert();

--test the trigger
INSERT INTO customer (name, email, age, createdby,updatedby) 
VALUES ('Alice', 'alice@example.com', 25, 1,1);

-- another example with update
-- save update log also in customer_log table

--function for update trigger

CREATE OR REPLACE FUNCTION log_customer_update()
RETURNS TRIGGER AS $$
DECLARE 
user_name TEXT;
BEGIN
SELECT uname INTO user_name
FROM users
WHERE id = NEW.updatedby;

INSERT INTO customer_log(message,createdat)
VALUES(user_name || ' updated this data',now());
RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- trigger for update

CREATE TRIGGER trg_customer_update_log
AFTER UPDATE ON customer
FOR EACH ROW
WHEN (
    OLD.name IS DISTINCT FROM NEW.name OR
    OLD.email IS DISTINCT FROM NEW.email OR
    OLD.age IS DISTINCT FROM NEW.age
)
EXECUTE FUNCTION log_customer_update();

--test the update trigger

UPDATE  customer
SET email = 'newemail1@gmail.com',
updatedby = 3
WHERE id = 4;

