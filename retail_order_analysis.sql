-- Retail Order & Customer Analysis | MySQL 8.0+
-- Fictional portfolio dataset. All names and transactions are sample records.

CREATE DATABASE IF NOT EXISTS retail_order_analysis;
USE retail_order_analysis;

DROP VIEW IF EXISTS order_revenue;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
  customer_id INT PRIMARY KEY,
  customer_name VARCHAR(100) NOT NULL,
  city VARCHAR(60) NOT NULL,
  signup_date DATE NOT NULL
);

CREATE TABLE products (
  product_id INT PRIMARY KEY,
  product_name VARCHAR(100) NOT NULL,
  category VARCHAR(50) NOT NULL,
  list_price DECIMAL(10,2) NOT NULL CHECK (list_price >= 0)
);

CREATE TABLE orders (
  order_id INT PRIMARY KEY,
  customer_id INT NOT NULL,
  order_date DATE NOT NULL,
  order_status ENUM('Delivered','Shipped','Processing','Cancelled','Returned') NOT NULL,
  payment_method VARCHAR(30) NOT NULL,
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
  order_item_id INT PRIMARY KEY,
  order_id INT NOT NULL,
  product_id INT NOT NULL,
  quantity INT NOT NULL CHECK (quantity > 0),
  unit_price DECIMAL(10,2) NOT NULL CHECK (unit_price >= 0),
  discount_pct DECIMAL(5,2) NOT NULL DEFAULT 0 CHECK (discount_pct BETWEEN 0 AND 100),
  FOREIGN KEY (order_id) REFERENCES orders(order_id),
  FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO customers VALUES
(1,'Aarav Mehta','Bhubaneswar','2024-11-12'),
(2,'Ishita Das','Cuttack','2024-12-03'),
(3,'Rohan Patnaik','Bhubaneswar','2025-01-08'),
(4,'Ananya Sahu','Rourkela','2025-01-19'),
(5,'Kabir Mohanty','Sambalpur','2025-02-02'),
(6,'Meera Nair','Kolkata','2025-02-14'),
(7,'Dev Sharma','Bhubaneswar','2025-02-21'),
(8,'Sana Khan','Cuttack','2025-03-05'),
(9,'Aditya Rao','Rourkela','2025-03-17'),
(10,'Pooja Jena','Berhampur','2025-04-01'),
(11,'Neel Sen','Kolkata','2025-04-18'),
(12,'Tara Behera','Sambalpur','2025-05-06');

INSERT INTO products VALUES
(101,'Wireless Mouse','Accessories',699.00),
(102,'Mechanical Keyboard','Accessories',2499.00),
(103,'USB-C Hub','Accessories',1799.00),
(104,'Laptop Stand','Accessories',1299.00),
(105,'Bluetooth Speaker','Audio',3299.00),
(106,'Wired Earphones','Audio',799.00),
(107,'Fitness Band','Wearables',2499.00),
(108,'Smart Watch','Wearables',5999.00),
(109,'Desk Lamp','Home Office',1499.00),
(110,'Office Chair','Home Office',7499.00);

INSERT INTO orders VALUES
(5001,1,'2025-01-04','Delivered','UPI'),
(5002,2,'2025-01-08','Delivered','Card'),
(5003,3,'2025-01-12','Cancelled','UPI'),
(5004,4,'2025-01-18','Delivered','COD'),
(5005,5,'2025-01-25','Shipped','Card'),
(5006,1,'2025-02-03','Delivered','UPI'),
(5007,6,'2025-02-07','Delivered','Card'),
(5008,7,'2025-02-11','Returned','COD'),
(5009,8,'2025-02-16','Delivered','UPI'),
(5010,9,'2025-02-22','Processing','Card'),
(5011,2,'2025-03-02','Delivered','UPI'),
(5012,3,'2025-03-06','Delivered','Card'),
(5013,10,'2025-03-11','Delivered','COD'),
(5014,11,'2025-03-19','Cancelled','UPI'),
(5015,1,'2025-03-26','Delivered','Card'),
(5016,4,'2025-04-04','Delivered','UPI'),
(5017,5,'2025-04-09','Delivered','COD'),
(5018,6,'2025-04-15','Shipped','Card'),
(5019,7,'2025-04-21','Delivered','UPI'),
(5020,8,'2025-04-28','Delivered','Card'),
(5021,9,'2025-05-03','Delivered','UPI'),
(5022,10,'2025-05-10','Returned','COD'),
(5023,11,'2025-05-16','Delivered','Card'),
(5024,12,'2025-05-23','Delivered','UPI'),
(5025,2,'2025-06-02','Delivered','UPI'),
(5026,3,'2025-06-08','Processing','Card'),
(5027,4,'2025-06-14','Delivered','COD'),
(5028,5,'2025-06-20','Delivered','UPI'),
(5029,1,'2025-06-25','Delivered','Card'),
(5030,12,'2025-06-29','Cancelled','UPI');

INSERT INTO order_items VALUES
(1,5001,101,2,699,0),(2,5001,103,1,1799,5),
(3,5002,105,1,3299,0),(4,5002,106,1,799,0),
(5,5003,108,1,5999,10),
(6,5004,110,1,7499,5),(7,5004,109,1,1499,0),
(8,5005,102,1,2499,0),
(9,5006,108,1,5999,5),(10,5006,101,1,699,0),
(11,5007,107,1,2499,0),(12,5007,106,2,799,0),
(13,5008,110,1,7499,0),
(14,5009,102,1,2499,5),(15,5009,104,1,1299,0),
(16,5010,103,2,1799,0),
(17,5011,101,1,699,0),(18,5011,106,1,799,0),
(19,5012,105,1,3299,5),(20,5012,103,1,1799,0),
(21,5013,109,2,1499,0),
(22,5014,108,1,5999,0),
(23,5015,110,1,7499,10),(24,5015,102,1,2499,5),
(25,5016,104,2,1299,0),(26,5016,101,1,699,0),
(27,5017,107,1,2499,0),(28,5017,106,1,799,0),
(29,5018,105,1,3299,0),
(30,5019,108,1,5999,5),(31,5019,109,1,1499,0),
(32,5020,102,1,2499,0),(33,5020,103,1,1799,0),
(34,5021,110,1,7499,5),
(35,5022,107,1,2499,0),
(36,5023,105,1,3299,0),(37,5023,106,1,799,0),
(38,5024,101,2,699,0),(39,5024,104,1,1299,0),
(40,5025,108,1,5999,10),
(41,5026,102,1,2499,0),
(42,5027,110,1,7499,0),(43,5027,109,1,1499,5),
(44,5028,105,1,3299,0),
(45,5029,103,1,1799,0),(46,5029,101,2,699,0),
(47,5030,106,2,799,0);

-- One row per order; discounts are applied at item level.
CREATE VIEW order_revenue AS
SELECT o.order_id, o.customer_id, o.order_date, o.order_status,
       SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct / 100)) AS order_total
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
GROUP BY o.order_id, o.customer_id, o.order_date, o.order_status;

-- 1. Table row counts
SELECT 'customers' AS table_name, COUNT(*) AS row_count FROM customers
UNION ALL SELECT 'products', COUNT(*) FROM products
UNION ALL SELECT 'orders', COUNT(*) FROM orders
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items;

-- 2. Monthly delivered revenue
SELECT DATE_FORMAT(order_date,'%Y-%m') AS sales_month,
       ROUND(SUM(order_total),2) AS delivered_revenue
FROM order_revenue
WHERE order_status='Delivered'
GROUP BY DATE_FORMAT(order_date,'%Y-%m')
ORDER BY sales_month;

-- 3. Top five customers by delivered spend
SELECT c.customer_id, c.customer_name,
       COUNT(DISTINCT r.order_id) AS delivered_orders,
       ROUND(SUM(r.order_total),2) AS total_spend
FROM customers c
JOIN order_revenue r ON r.customer_id=c.customer_id
WHERE r.order_status='Delivered'
GROUP BY c.customer_id,c.customer_name
ORDER BY total_spend DESC
LIMIT 5;

-- 4. Average order value: one average per delivered order
SELECT ROUND(AVG(order_total),2) AS average_order_value
FROM order_revenue
WHERE order_status='Delivered';

-- 5. Category performance
SELECT p.category, SUM(oi.quantity) AS units_sold,
       ROUND(SUM(oi.quantity*oi.unit_price*(1-oi.discount_pct/100)),2) AS revenue
FROM order_items oi
JOIN products p ON p.product_id=oi.product_id
JOIN orders o ON o.order_id=oi.order_id
WHERE o.order_status='Delivered'
GROUP BY p.category
ORDER BY revenue DESC;

-- 6. Order status mix
SELECT order_status, COUNT(*) AS order_count,
       ROUND(100.0*COUNT(*)/(SELECT COUNT(*) FROM orders),1) AS pct_of_orders
FROM orders
GROUP BY order_status
ORDER BY order_count DESC;

-- 7. Repeat customers (at least two delivered orders)
SELECT c.customer_name, COUNT(*) AS delivered_order_count,
       ROUND(SUM(r.order_total),2) AS delivered_spend
FROM customers c
JOIN order_revenue r ON r.customer_id=c.customer_id
WHERE r.order_status='Delivered'
GROUP BY c.customer_id,c.customer_name
HAVING COUNT(*)>=2
ORDER BY delivered_order_count DESC, delivered_spend DESC;

-- 8. Product ranking within category (MySQL 8 window function)
SELECT category, product_name, revenue, category_rank
FROM (
  SELECT p.category,p.product_name,
         ROUND(SUM(oi.quantity*oi.unit_price*(1-oi.discount_pct/100)),2) AS revenue,
         DENSE_RANK() OVER (
           PARTITION BY p.category
           ORDER BY SUM(oi.quantity*oi.unit_price*(1-oi.discount_pct/100)) DESC
         ) AS category_rank
  FROM products p
  JOIN order_items oi ON oi.product_id=p.product_id
  JOIN orders o ON o.order_id=oi.order_id
  WHERE o.order_status='Delivered'
  GROUP BY p.product_id,p.category,p.product_name
) ranked
ORDER BY category,category_rank;

-- 9. Delivered orders above average delivered order value (subquery)
SELECT order_id,ROUND(order_total,2) AS order_total
FROM order_revenue
WHERE order_status='Delivered'
  AND order_total>(SELECT AVG(order_total) FROM order_revenue WHERE order_status='Delivered')
ORDER BY order_total DESC;

-- 10. CASE-based order segmentation
SELECT order_id,ROUND(order_total,2) AS order_total,
       CASE WHEN order_total>=7000 THEN 'High value'
            WHEN order_total>=3000 THEN 'Medium value'
            ELSE 'Low value' END AS order_segment
FROM order_revenue
WHERE order_status='Delivered'
ORDER BY order_total DESC;

-- 11. Payment method performance
SELECT o.payment_method,COUNT(DISTINCT o.order_id) AS delivered_orders,
       ROUND(SUM(r.order_total),2) AS delivered_revenue
FROM orders o
JOIN order_revenue r ON r.order_id=o.order_id
WHERE o.order_status='Delivered'
GROUP BY o.payment_method
ORDER BY delivered_revenue DESC;

-- 12. Repeat-purchase timing
SELECT c.customer_name,MIN(r.order_date) AS first_order,
       MAX(r.order_date) AS latest_order,COUNT(*) AS delivered_orders,
       DATEDIFF(MAX(r.order_date),MIN(r.order_date)) AS days_between_orders
FROM customers c
JOIN order_revenue r ON r.customer_id=c.customer_id
WHERE r.order_status='Delivered'
GROUP BY c.customer_id,c.customer_name
HAVING COUNT(*)>1
ORDER BY delivered_orders DESC,c.customer_name;
