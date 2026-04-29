CREATE TABLE Customers ( 
    cust_id SERIAL PRIMARY KEY, 
    name VARCHAR(100) NOT NULL, 
    city VARCHAR(50), 
    join_date DATE NOT NULL 
); 
 
-- Products table 
CREATE TABLE Products ( 
    product_id SERIAL PRIMARY KEY, 
    name VARCHAR(100) NOT NULL, 
    category VARCHAR(50), 
    price DECIMAL(10,2) CHECK (price > 0) 
); 
 
-- Orders table 
CREATE TABLE Orders ( 
    order_id SERIAL PRIMARY KEY, 
    cust_id INT REFERENCES Customers(cust_id) ON DELETE CASCADE, 
    order_date DATE NOT NULL, 
    total_amount DECIMAL(10,2) DEFAULT 0 
); 
 
-- OrderDetails table 
CREATE TABLE OrderDetails ( 
    order_detail_id SERIAL PRIMARY KEY, 
    order_id INT REFERENCES Orders(order_id) ON DELETE CASCADE, 
    product_id INT REFERENCES Products(product_id), 
    quantity INT CHECK (quantity > 0) 
); 
 
-- Customers 
INSERT INTO Customers (name, city, join_date) VALUES 
('Anita Sharma', 'Chennai', '2023-03-10'), 
('Ravi Kumar', 'Bangalore', '2022-11-05'), 
('Sneha Patel', 'Delhi', '2023-06-15'), 
('Arjun Reddy', 'Hyderabad', '2023-01-20'), 
('Meera Iyer', 'Mumbai', '2023-04-12'); 
 
-- Products 
INSERT INTO Products (name, category, price) VALUES 
('iPhone 14', 'Electronics', 79999.00), 
('Samsung Galaxy S22', 'Electronics', 72999.00), 
('Nike Running Shoes', 'Fashion', 4999.00), 
('Levi’s Jeans', 'Fashion', 2999.00), 
('Woodland Shoes', 'Fashion', 5499.00), 
('Prestige Cooker', 'Home Appliances', 2499.00), 
('Philips Mixer', 'Home Appliances', 3499.00), 
('Sony Headphones', 'Electronics', 2999.00), 
('Apple Watch', 'Electronics', 29999.00), 
('H&M T-Shirt', 'Fashion', 999.00); 
 
-- Orders 
INSERT INTO Orders (cust_id, order_date, total_amount) VALUES 
(1, '2025-09-20', 0), 
(2, '2025-09-22', 0), 
(3, '2025-09-23', 0), 
(4, '2025-09-25', 0), 
(5, '2025-09-26', 0); 
 
-- OrderDetails 
INSERT INTO OrderDetails (order_id, product_id, quantity) VALUES 
(1, 1, 1), 
(1, 10, 2), 
(2, 3, 1), 
(2, 4, 2), 
(3, 6, 1), 
(3, 7, 1), 
(4, 9, 1), 
(4, 8, 1), 
(5, 2, 1), 
(5, 5, 2); 



-- query 1
SELECT c.name
FROM Customers c
JOIN Orders o ON c.cust_id = o.cust_id;

-- query 2
SELECT category, SUM(price)
FROM Products
GROUP BY category;

-- query 3
SELECT * FROM Products p
LEFT JOIN OrderDetails o ON p.product_id = o.product_id
WHERE o.product_id IS NULL;

-- query 4
SELECT c.name,SUM (d.quantity * p.price) AS high_spend
FROM OrderDetails d
JOIN Products p
ON d.product_id = p.product_id
JOIN Orders o
ON o.order_id = d.order_id
JOIN Customers c
ON c.cust_id = o.cust_id
GROUP BY c.name
ORDER BY high_spend DESC;

-- query 5
SELECT p.name , d.quantity FROM
Products p
JOIN OrderDetails d
ON p.product_id = d.product_id
WHERE quantity > 1;

-- query 6
SELECT * FROM OrderDetails d
JOIN Orders o
ON d.order_id = o.order_id
JOIN Customers c
ON o.cust_id = c.cust_id
WHERE c.name = 'Anita Sharma';

-- query 7

SELECT DISTINCT c.name, c.city
FROM Customers c
JOIN Orders o 
ON c.cust_id = o.cust_id
JOIN OrderDetails d 
ON d.order_id = o.order_id
JOIN Products p 
ON d.product_id = p.product_id
WHERE c.city = 'Chennai' AND p.category = 'Electronics';

-- query 8
SELECT o.order_id, c.name, SUM(d.quantity * p.price) AS most_expen
FROM Orders o
JOIN Customers c 
ON o.cust_id = c.cust_id
JOIN OrderDetails d 
ON o.order_id = d.order_id
JOIN Products p 
ON d.product_id = p.product_id
GROUP BY o.order_id, c.name
ORDER BY most_expen DESC
LIMIT 1;

-- query 9
UPDATE Products
SET price = price * 1.10
WHERE category = 'Electronics';