CREATE TABLE categories (
	cat_id INT PRIMARY KEY,
	cat_name VARCHAR(50),
	cat_image VARCHAR(255),
	cat_desc TEXT,
	created_at TIMESTAMP,
	updated_at TIMESTAMP
);

CREATE TABLE products (
	prod_id INT PRIMARY KEY,
	prod_name VARCHAR(50),
	prod_image VARCHAR(255),
	prod_desc TEXT,
	cat_id INT,
	price INT,
	total_stock INT,
	discount INT,
	currency VARCHAR(5),
	avl_stock INT,
	created_at TIMESTAMP,
	updated_at TIMESTAMP,
	CONSTRAINT cat_prod_fk FOREIGN KEY(cat_id) 
	REFERENCES categories(cat_id)	
);

CREATE TABLE users(
	user_id INT PRIMARY KEY,
	name VARCHAR(50),
	email VARCHAR(60),
	password VARCHAR(50),
	last_name VARCHAR(100),
	img VARCHAR(255),
	created_by TIMESTAMP,
	updated_by TIMESTAMP,
	last_sign_in TIMESTAMP
);

CREATE TABLE rating(
	rating_id INT PRIMARY KEY,
	prod_id INT,
	rating INT,
	user_id INT,
	description TEXT,
	CONSTRAINT rating_prod_fk FOREIGN KEY (prod_id) REFERENCES products(prod_id)
);


ALTER TABLE rating
ADD CONSTRAINT rating_user_fk FOREIGN KEY (user_id) REFERENCES users(user_id)


CREATE TABLE orders(
	order_id INT PRIMARY KEY,
	user_id INT,
	prod_id INT,
	order_amt INT,
	prod_qty INT,
	shipment VARCHAR(255),
	created_at TIMESTAMP,
	updated_by TIMESTAMP,
	CONSTRAINT orders_user_fk FOREIGN KEY(user_id) REFERENCES users(user_id),
	CONSTRAINT orders_products_fk FOREIGN KEY(prod_id) REFERENCES products(prod_id)
);

CREATE TABLE payments(
	payment_id INT PRIMARY KEY,
	user_id INT,
	order_id INT,
	payment_mode VARCHAR(20),
	is_delivered BOOLEAN
);

ALTER TABLE payments
ADD CONSTRAINT payment_user_fk FOREIGN KEY (user_id) REFERENCES users(user_id)

ALTER TABLE payments
ADD CONSTRAINT payment_order_id FOREIGN KEY (order_id) REFERENCES orders(order_id)

INSERT INTO categories(
	cat_id,cat_name,cat_image,cat_desc,created_at,updated_at
) VALUES
(
'1','Clothing','https://i.pinimg.com/474x/fd/98/4f/fd984fb68711478e032eb966309e409c.jpg','all type of shirts,pants,kurthis',NOW(),NOW()
)

SELECT * FROM categories