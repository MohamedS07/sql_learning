CREATE TABLE users(
id INT PRIMARY KEY,
name VARCHAR(255),
email VARCHAR(50),
phone VARCHAR (15),
password VARCHAR (255),
last_name VARCHAR (50),
age INT,
gender VARCHAR
)
CREATE TABLE category(
cat_id INT PRIMARY KEY,
cat_name VARCHAR(50),
cat_image VARCHAR (255),
cat_desc TEXT,
created_at TIMESTAMP,
updated_at TIMESTAMP
)
CREATE TABLE products(
prod_id INT PRIMARY KEY,
prod_name VARCHAR(50),
prod_image VARCHAR (255),
prod_desc TEXT,
cat_id INT,
price INT,
total_stock INT,
discount INT,
created_at TIMESTAMP,
updated_at TIMESTAMP,
CONSTRAINT cat_prod_fk FOREIGN KEY (cat_id)
REFERENCES category(cat_id)
)

CREATE TABLE rating(
rating_id INT PRIMARY KEY,
prod_id INT,
rating INT,
user_id INT,
rating_desc TEXT,
created_at TIMESTAMP,
updated_at TIMESTAMP,
CONSTRAINT rating_prod_fk FOREIGN KEY (prod_id)
REFERENCES products(prod_id)
)

DROP TABLE

ALTER TABLE rating
ADD CONSTRAINT rating_user_fk FOREIGN KEY (user_id)
REFERENCES users(id)

CREATE TABLE orders(
order_id INT PRIMARY KEY,
user_id INT,
product_id INT,
order_amt INT,
prod_qty INT,
shipment VARCHAR(255),
created_at TIMESTAMP,
updated_at TIMESTAMP,
CONSTRAINT order_user_fk FOREIGN KEY (user_id)
REFERENCES users(user_id),
CONSTRAINT order_products_fk FOREIGN KEY (prod_id)
REFERENCES products(prod_id)
)
ALTER TABLE rating 
ADD CONSTRAINT rating_user_fk FOREIGN KEY(user_id)
REFERENCES users(id)

CREATE TABLE payment(
payment_id SERIAL PRIMARY KEY,
user_id INT,
order_id INT,
payment_mode VARCHAR(255),
status BOOLEAN,
created_at TIMESTAMP,
updated_at TIMESTAMP,
CONSTRAINT payment_user_fk FOREIGN KEY (user_id)
REFERENCES users(id),
CONSTRAINT payment_order_fk FOREIGN KEY (order_id)
REFERENCES orders(order_id)
)
