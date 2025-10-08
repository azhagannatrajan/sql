create database test

-- Section 1: Table Creation (DDL) 
-- --------------------------------- 
 
-- Create the 'customers' table 
CREATE TABLE customers ( 
    customer_id SERIAL PRIMARY KEY, 
    customer_name VARCHAR(255) NOT NULL, 
    email VARCHAR(255) NOT NULL UNIQUE 
); 
 
-- Create the 'products' table 
CREATE TABLE products ( 
    product_id SERIAL PRIMARY KEY, 
    product_name VARCHAR(255) NOT NULL, 
    price DECIMAL(10, 2) NOT NULL CHECK (price > 0) 
); 
 
-- Create the 'orders' table 
CREATE TABLE orders ( 
    order_id SERIAL PRIMARY KEY, 
    order_date TIMESTAMPTZ DEFAULT NOW(), 
    customer_id INTEGER NOT NULL, 
    CONSTRAINT fk_customer 
        FOREIGN KEY(customer_id) 
        REFERENCES customers(customer_id) 
        ON DELETE CASCADE 
); 
 
-- Create the 'order_items' linking table 
CREATE TABLE order_items ( 
    order_item_id SERIAL PRIMARY KEY, 
    order_id INTEGER NOT NULL, 
    product_id INTEGER NOT NULL, 
    quantity INTEGER NOT NULL CHECK (quantity > 0), 
    CONSTRAINT fk_order 
        FOREIGN KEY(order_id) 
        REFERENCES orders(order_id) 
        ON DELETE CASCADE, 
    CONSTRAINT fk_product 
        FOREIGN KEY(product_id) 
        REFERENCES products(product_id) 
); 
 
 
-- Section 2: Data Insertion (DML) 
-- --------------------------------- 
 
-- Insert into 'customers' 
-- Note: Charlie Brown is included to test the "inactive customer" scenario. 
INSERT INTO customers (customer_name, email) VALUES 
('Alice Johnson', 'alice.j@example.com'), 
('Bob Smith', 'bob.smith@example.com'), 
('Charlie Brown', 'charlie.b@example.com'); 
 
-- Insert into 'products' 
-- Note: 'Wireless Mouse' is included to test the "unpopular product" scenario. 
INSERT INTO products (product_name, price) VALUES 
('Laptop', 1200.00), 
('Smartphone', 800.00), 
('Headphones', 150.00), 
('Wireless Mouse', 25.00); 
 
-- Insert into 'orders' 
-- Note: Customer 3 (Charlie Brown) has no orders. 
INSERT INTO orders (customer_id, order_date) VALUES 
(1, '2023-10-01 10:00:00'), -- Alice's first order 
(2, '2023-10-02 14:30:00'), -- Bob's order 
(1, '2023-10-05 11:20:00'); -- Alice's second order 
 
-- Insert into 'order_items' 
-- This populates the contents of the orders above. 
-- Order 1 (Alice): 1 Laptop 
INSERT INTO order_items (order_id, product_id, quantity) VALUES 
(1, 1, 1); 
 
-- Order 2 (Bob): 2 Smartphones, 1 pair of Headphones 
INSERT INTO order_items (order_id, product_id, quantity) VALUES 
(2, 2, 2), 
(2, 3, 1); 
 
-- Order 3 (Alice): 1 Laptop, 1 pair of Headphones 
INSERT INTO order_items (order_id, product_id, quantity) VALUES 
(3, 1, 1), 
(3, 3, 1);

-- Task 1
--  Write a query to list all order IDs alongside the full name of the customer who placed the order.
select 