create database automobile

-- Factories table
CREATE TABLE factories (
    factory_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    location VARCHAR(50) NOT NULL
);

-- Cars table
CREATE TABLE cars (
    car_id SERIAL PRIMARY KEY,
    model VARCHAR(50),
    price DECIMAL(10,2),
    factory_id INT REFERENCES factories(factory_id)
);

-- Employees table
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    role VARCHAR(50),
    factory_id INT REFERENCES factories(factory_id)
);

-- Sales table
CREATE TABLE sales (
    sale_id SERIAL PRIMARY KEY,
    car_id INT REFERENCES cars(car_id),
    quantity INT,
    sale_date DATE
);

-- Factories
INSERT INTO factories (name, location) VALUES
('Factory A', 'Chennai'),
('Factory B', 'Bangalore'),
('Factory C', 'Hyderabad');

SELECT * FROM factories

-- Cars
INSERT INTO cars (model, price, factory_id) VALUES
('Sedan X', 800000, 1),
('SUV Y', 1200000, 1),
('Hatchback Z', 500000, 2),
('Electric E1', 1500000, 2),
('Truck T9', 2000000, 3);

SELECT * FROM cars

-- Employees
INSERT INTO employees (name, role, factory_id) VALUES
('Alice', 'Engineer', 1),
('Bob', 'Manager', 1),
('Charlie', 'Technician', 2),
('David', 'Engineer', 2),
('Eva', 'Supervisor', 3);

SELECT * FROM employees

-- Sales
INSERT INTO sales (car_id, quantity, sale_date) VALUES
(1, 10, '2025-09-01'),
(2, 5, '2025-09-02'),
(3, 20, '2025-09-03'),
(4, 8, '2025-09-04'),
(5, 2, '2025-09-05');

SELECT * FROM sales

-- Level 1
-- Task 1
SELECT name,location FROM factories

-- Task 2
SELECT c.model FROM factories f
JOIN cars c ON f.factory_id = c.factory_id
WHERE name = 'Factory A';

-- Task 3
SELECT COUNT(*) FROM employees

-- Task 4
SELECT model, price FROM cars
WHERE price > 1000000;

-- Task 5
SELECT car_id, quantity, sale_date FROM sales 
WHERE sale_date = '2025-09-03'

-- Level 2
-- Task 1
SELECT f.name, COUNT(model) AS production FROM factories f
LEFT JOIN cars c ON f.factory_id = c.factory_id
GROUP BY f.name 

--Task 2
SELECT c.model, SUM(s.quantity) AS total_sales 
FROM cars c
LEFT JOIN sales s 
ON c.car_id = s.car_id
GROUP BY c.model

-- Task 3
SELECT e.name, f.name 
FROM factories f
LEFT JOIN employees e
ON f.factory_id = e.factory_id 
WHERE f.location = 'Bangalore';

--Task 4
SELECT f.name, AVG(c.price)
FROM factories f
LEFT JOIN cars c
ON f.factory_id = c.factory_id
GROUP BY f.name

-- Task 5
SELECT model, price FROM cars
ORDER BY price DESC
LIMIT 1;


-- Level 3
-- Task 1
-- Find factories that have not sold any cars.
SELECT f.name, c.model, s.car_id
FROM factories f
LEFT JOIN cars c ON f.factory_id= c.factory_id 
LEFT JOIN sales s ON c.car_id = s.car_id
WHERE s.sale_id IS NULL;

-- Task 2
-- Find the most sold car (by quantity).
SELECT c.car_id, c.model, s.quantity
FROM cars c 
LEFT JOIN sales s ON s.car_id = c.car_id
ORDER BY s.quantity DESC
LIMIT 1

-- Task 3
-- Find the total revenue (price × quantity) for each car.
SELECT c.car_id, c.model, SUM(s.quantity) AS total_quantity,
(c.price * SUM(s.quantity)) AS total_revenue FROM cars c 
LEFT JOIN sales s ON c.car_id = s.car_id
GROUP By c.model, c.price, c.car_id	
ORDER BY c.car_id ASC

-- Task 4
-- Find factories where the average car price is above 10,00,000
SELECT f.factory_id, f.name, f.location, AVG(c.price) AS avg_price
FROM factories f
JOIN cars c ON f.factory_id = c.factory_id
GROUP BY f.factory_id, f.name, f.location
HAVING AVG(c.price) > 1000000;

-- Task 5 
-- Show employees who work in the same factory as “Bob”
SELECT e.emp_id, e.name, e.role, e.factory_id
FROM employees e
WHERE e.factory_id = (SELECT factory_id FROM employees WHERE name = 'Bob');

-- Task 6 
-- Find the car models that have never been sold.
SELECT c.car_id, c.model
FROM cars c
LEFT JOIN sales s ON c.car_id = s.car_id
WHERE s.sale_id IS NULL;

-- Task 7
-- Find the car model with the lowest total sales quantity.
SELECT c.model, s.quantity FROM cars c
LEFT JOIN sales s ON s.car_id= c.car_id
ORDER BY s.quantity ASC
LIMIT 1
