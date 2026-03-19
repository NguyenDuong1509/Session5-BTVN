CREATE DATABASE Ss5btvn_4;

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50)
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date DATE,
    total_amount NUMERIC(10,2)
);
CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_name VARCHAR(100),
    quantity INT,
    price NUMERIC(10,2)
);

--Yeu cau 1
SELECT customer_name AS "Tên khách hàng",
	order_date AS "Ngày đặt hàng",
	total_amount AS "Tổng tiền"
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id;
--Yeu cau 2
SELECT SUM(total_amount) AS "Tổng tiền"
FROM orders;

SELECT AVG(total_amount) AS "Trung bình giá trị đơn hàng"
FROM orders;

SELECT MAX(total_amount) AS "Đơn hàng lớn nhất"
FROM orders;

SELECT MIN(total_amount) AS "Đơn hàng nhỏ nhất"
FROM orders;

SELECT COUNT(order_id) AS "Số lượng đơn hàng"
FROM orders;

--Yeu cau 3
SELECT city,SUM(total_amount)
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY city
HAVING SUM(total_amount) > 10000 ;
--Yeu cau 4
SELECT customer_name,order_date,product_name,quantity,price
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id;
--Yeu cau 5
SELECT customer_name, SUM(total_amount)
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY customer_name
HAVING SUM(total_amount) = (SELECT SUM(total_amount)
						    FROM orders o1
							JOIN customers c1 ON c1.customer_id = o1.customer_id
							GROUP BY customer_name
							ORDER BY SUM(total_amount) DESC
							LIMIT 1);
--Yeu cau 6
SELECT city 
FROM customers
UNION
SELECT c.city
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id;

SELECT city 
FROM customers
INTERSECT
SELECT c.city
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id;
							
