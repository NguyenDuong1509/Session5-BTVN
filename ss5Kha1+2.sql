CREATE DATABASE Ss5BTVN_1;
-- Tạo bảng products
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    category VARCHAR(100) NOT NULL
);

-- Tạo bảng orders
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    product_id INT,
    quantity INT NOT NULL,
    total_price DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Chèn dữ liệu vào bảng products
INSERT INTO products (product_id, product_name, category) 
VALUES
    (1, 'Laptop Dell', 'Electronics'),
    (2, 'IPhone 15', 'Electronics'),
    (3, 'Bàn học gỗ', 'Furniture'),
    (4, 'Ghế xoay', 'Furniture');

-- Chèn dữ liệu vào bảng orders
INSERT INTO orders (order_id, product_id, quantity, total_price) 
VALUES
    (101, 1, 2, 2200),
    (102, 2, 3, 3300),
    (103, 3, 5, 2500),
    (104, 4, 4, 1600),
    (105, 1, 1, 1100);

--Yeu cau 1
SELECT category ,sum((total_price)) as "total_sales", Sum((quantity)) AS "total_quantity"
FROM products p
JOIN orders o ON p.product_id = o.product_id
GROUP BY category;
--Yeu cau 2
SELECT category ,sum((total_price)) as "total_sales", Sum((quantity)) AS "total_quantity"
FROM products p
JOIN orders o ON p.product_id = o.product_id
GROUP BY category
HAVING sum((total_price)) > 2000;
--Yeu cau 3
SELECT category ,sum((total_price)) as "total_sales", Sum((quantity)) AS "total_quantity"
FROM products p
JOIN orders o ON p.product_id = o.product_id
GROUP BY category
HAVING sum((total_price)) > 2000
ORDER BY sum((total_price)) DESC;

--Yeu cau 1 Kha2
SELECT 
    p.product_name, 
    SUM(o.total_price) AS total_revenue
FROM products p
JOIN orders o ON p.product_id = o.product_id
GROUP BY p.product_name
HAVING SUM(o.total_price) = (
    SELECT SUM(total_price) 
    FROM orders 
    GROUP BY product_id 
    ORDER BY SUM(total_price) DESC 
    LIMIT 1
);
--Yeu cau 2 Kha2
SELECT category ,
Sum(total_price) as total_sales,
Sum(quantity) as total_quantity
FROM products p 
JOIN orders o on p.product_id = o.product_id
GROUP BY category;
--Yeu cau 3
SELECT category
FROM products
WHERE product_id = (SELECT product_id
				  FROM orders
				  group by product_id
				  order by sum(total_price) DESC
				  LIMIT 1)
INTERSECT
SELECT category 
FROM products p
JOIN orders o ON p.product_id = o.product_id
GROUP BY category
HAVING sum(total_price) > 3000;

