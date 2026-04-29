 -- query 3
 INSERT INTO customers
 (customer_name,email) VALUES ('David Lee','david.l@example.com');

 -- query 4
 UPDATE products
 SET price = 850
 WHERE product_name ='Smartphone';

-- query 5
SELECT c.customer_name,p.product_name
FROM customers c
JOIN orders o 
ON c.customer_id = o.customer_id
JOIN order_items i 
ON o.order_id = i.order_id
JOIN products p 
ON i.product_id = p.product_id;

-- query 6
SELECT DISTINCT c.customer_name,c.email
FROM customers c
JOIN orders o 
ON c.customer_id = o.customer_id
JOIN order_items i 
ON o.order_id = i.order_id
JOIN products p 
ON i.product_id = p.product_id
WHERE p.product_name = 'Laptop';

-- query 7
SELECT c.customer_name
FROM customers c
LEFT JOIN orders o 
ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- query 8
SELECT p.product_name
FROM products p
LEFT JOIN order_items i 
ON p.product_id = i.product_id
GROUP BY p.product_id;

-- query 9
SELECT COUNT(*) AS total_customers
FROM customers

-- query 10
SELECT SUM(i.quantity * p.price) AS total
FROM order_items i
JOIN products p 
ON i.product_id = p.product_id;

-- query 11
SELECT COUNT(*) AS total_order_placed
FROM orders o
JOIN customers c 
ON o.customer_id = c.customer_id
WHERE c.customer_name = 'Alice Johnson';

-- query 12
SELECT c.category_name,AVG(p.price) AS avg_of
FROM products p
JOIN categories c 
ON p.category_id = c.category_id
WHERE c.category_name = 'Electronics'
GROUP BY c.category_name;



