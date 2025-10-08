CREATE TABLE products(
	product_id SERIAL PRIMARY KEY,
	product_name VARCHAR(60),
	category VARCHAR(60)
);

INSERT INTO products (product_name, category)
VALUES
('Laptop', 'Electronics'),
('Smartphone', 'Electronics'),
('Headphone', 'Electronics'),
('Office Chair', 'Furniture'),
('Desk', 'Furniture'),
('Water Bottle', 'Kitchen'),
('Mixer Grinder', 'Kitchen');

SELECT * FROM products

CREATE TABLE sales (
	sales_id SERIAL PRIMARY KEY,
	product_id INT,
	sale_date DATE,
	quantity INT,
	price INT,
	constraint sales_product_fk foreign key (product_id) references products(product_id)
);

INSERT INTO sales (product_id, sale_date, quantity, price)
VALUES 
(1, '2025-09-01', 5 , 55000),
(1 , '2025-09-05', 3 , 56000),
(1, '2025-09-10', 2, 54000),
(2, '2025-09-02', 10 , 30000),
(2, '2025-09-07', 7 , 32000),
(2 , '2025-09-12', 6 , 31000),
(3, '2025-09-03', 15, 2000),
(3, '2025-09-08', 20 , 2100),
(4, '2025-09-04', 4 , 7000),
(4, '2025-09-09', 6 , 6800),
(5, '2025-09-06', 2, 12000),
(5, '2025-09-11', 3 , 12500),
(6, '2025-09-05', 25 , 500),
(6, '2025-09-10', 30 , 550),
(7, '2025-09-07', 5, 4500),
(7, '2025-09-12', 7 , 4600);

SELECT sales_id, quantity, price, (quantity * price) AS amount
FROM sales;

SELECT * FROM sales 
LEFT JOIN products
ON sales.product_id = products.product_id;


SELECT category, COUNT (product_name) AS prod_count
FROM pro