-- ============================================
-- PROJECT: BUSINESS SALES ANALYTICS
-- INTERNSHIP: ARROWSTACK - DATABASE MANAGEMENT
-- DATABASE: MySQL
-- TOPICS: CTEs, WINDOW FUNCTIONS, BUSINESS ANALYTICS
-- ============================================

CREATE DATABASE IF NOT EXISTS sales_analytics;
USE sales_analytics;
CREATE DATABASE IF NOT EXISTS sales_analytics;
USE sales_analytics;

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(100),
    registration_date DATE
);

CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2) NOT NULL
);

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    order_status VARCHAR(30),
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id)
        REFERENCES orders(order_id),
    FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);
INSERT INTO customers
(customer_name, city, registration_date)
VALUES
('Arun', 'Chennai', '2025-01-10'),
('Priya', 'Puducherry', '2025-01-15'),
('Karthik', 'Bangalore', '2025-02-05'),
('Divya', 'Coimbatore', '2025-02-12'),
('Rahul', 'Chennai', '2025-03-01'),
('Sneha', 'Madurai', '2025-03-10'),
('Vikram', 'Bangalore', '2025-04-05'),
('Meena', 'Puducherry', '2025-04-15');

INSERT INTO products
(product_name, category, price)
VALUES
('Laptop', 'Electronics', 55000),
('Smartphone', 'Electronics', 25000),
('Headphones', 'Accessories', 2000),
('Keyboard', 'Accessories', 1500),
('Office Chair', 'Furniture', 8000),
('Desk', 'Furniture', 12000);

INSERT INTO orders
(customer_id, order_date, order_status)
VALUES
(1, '2025-01-20', 'Completed'),
(2, '2025-01-22', 'Completed'),
(3, '2025-02-10', 'Completed'),
(4, '2025-02-15', 'Pending'),
(5, '2025-03-05', 'Completed'),
(6, '2025-03-12', 'Cancelled'),
(7, '2025-03-18', 'Completed'),
(8, '2025-04-10', 'Completed'),
(1, '2025-04-15', 'Completed'),
(2, '2025-04-20', 'Pending'),
(3, '2025-05-05', 'Completed'),
(5, '2025-05-12', 'Completed');

INSERT INTO order_items
(order_id, product_id, quantity, unit_price)
VALUES
(1, 1, 1, 55000),
(1, 3, 2, 2000),
(2, 2, 1, 25000),
(2, 4, 2, 1500),
(3, 1, 1, 55000),
(3, 5, 1, 8000),
(4, 3, 3, 2000),
(5, 2, 2, 25000),
(5, 4, 1, 1500),
(6, 6, 1, 12000),
(7, 5, 2, 8000),
(8, 1, 1, 55000),
(8, 3, 1, 2000),
(9, 2, 1, 25000),
(10, 6, 1, 12000),
(11, 1, 1, 55000),
(11, 4, 2, 1500),
(12, 5, 1, 8000);

SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_items;


WITH order_revenue AS (
    SELECT
        o.order_id,
        o.order_date,
        o.order_status,
        SUM(oi.quantity * oi.unit_price) AS total_revenue
    FROM orders o
    JOIN order_items oi
        ON o.order_id = oi.order_id
    GROUP BY
        o.order_id,
        o.order_date,
        o.order_status
)
SELECT *
FROM order_revenue
ORDER BY order_id;

WITH customer_sales AS (
    SELECT
        c.customer_id,
        c.customer_name,
        SUM(oi.quantity * oi.unit_price) AS total_sales
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    JOIN order_items oi
        ON o.order_id = oi.order_id
    WHERE o.order_status = 'Completed'
    GROUP BY c.customer_id, c.customer_name
)
SELECT *
FROM customer_sales
ORDER BY total_sales DESC
LIMIT 5;

USE sales_analytics;

SELECT
    customer_name,
    total_sales,
    ROW_NUMBER() OVER (
        ORDER BY total_sales DESC
    ) AS row_num
FROM (
    SELECT
        c.customer_name,
        SUM(oi.quantity * oi.unit_price) AS total_sales
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.order_status = 'Completed'
    GROUP BY c.customer_id, c.customer_name
) AS customer_summary;

SELECT
    product_name,
    category,
    price,
    RANK() OVER (
        ORDER BY price DESC
    ) AS product_rank,
    DENSE_RANK() OVER (
        ORDER BY price DESC
    ) AS dense_product_rank
FROM products;

SELECT
    product_name,
    category,
    price,
    DENSE_RANK() OVER (
        PARTITION BY category
        ORDER BY price DESC
    ) AS category_rank
FROM products;

WITH monthly_sales AS (
    SELECT
        DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
        SUM(oi.quantity * oi.unit_price) AS revenue
    FROM orders o
    JOIN order_items oi
        ON o.order_id = oi.order_id
    WHERE o.order_status = 'Completed'
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
)
SELECT
    sales_month,
    revenue,
    LAG(revenue) OVER (
        ORDER BY sales_month
    ) AS previous_month_revenue,
    revenue - LAG(revenue) OVER (
        ORDER BY sales_month
    ) AS revenue_change,
    LEAD(revenue) OVER (
        ORDER BY sales_month
    ) AS next_month_revenue
FROM monthly_sales
ORDER BY sales_month;

WITH monthly_sales AS (
    SELECT
        DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
        SUM(oi.quantity * oi.unit_price) AS monthly_revenue
    FROM orders o
    JOIN order_items oi
        ON o.order_id = oi.order_id
    WHERE o.order_status = 'Completed'
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
)
SELECT
    sales_month,
    monthly_revenue,
    SUM(monthly_revenue) OVER (
        ORDER BY sales_month
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS cumulative_revenue
FROM monthly_sales
ORDER BY sales_month;

WITH product_sales AS (
    SELECT
        p.product_id,
        p.product_name,
        p.category,
        SUM(oi.quantity) AS total_quantity_sold,
        SUM(oi.quantity * oi.unit_price) AS total_revenue
    FROM products p
    JOIN order_items oi
        ON p.product_id = oi.product_id
    JOIN orders o
        ON oi.order_id = o.order_id
    WHERE o.order_status = 'Completed'
    GROUP BY
        p.product_id,
        p.product_name,
        p.category
)
SELECT
    product_name,
    category,
    total_quantity_sold,
    total_revenue,
    RANK() OVER (
        ORDER BY total_revenue DESC
    ) AS sales_rank
FROM product_sales
ORDER BY sales_rank;



WITH customer_analysis AS (
    SELECT
        c.customer_id,
        c.customer_name,
        COUNT(DISTINCT o.order_id) AS total_orders,
        SUM(oi.quantity * oi.unit_price) AS total_spending
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.order_status = 'Completed'
    GROUP BY c.customer_id, c.customer_name
)
SELECT
    customer_name,
    total_orders,
    total_spending,
    DENSE_RANK() OVER (
        ORDER BY total_spending DESC
    ) AS customer_rank
FROM customer_analysis
ORDER BY customer_rank;


WITH category_sales AS (
    SELECT
        p.category,
        SUM(oi.quantity * oi.unit_price) AS total_revenue
    FROM products p
    JOIN order_items oi ON p.product_id = oi.product_id
    JOIN orders o ON oi.order_id = o.order_id
    WHERE o.order_status = 'Completed'
    GROUP BY p.category
)
SELECT
    category,
    total_revenue,
    RANK() OVER (
        ORDER BY total_revenue DESC
    ) AS category_rank
FROM category_sales;


SELECT
    order_status,
    COUNT(*) AS total_orders,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM orders),
        2
    ) AS percentage
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;


WITH repeat_customers AS (
    SELECT
        c.customer_id,
        c.customer_name,
        COUNT(o.order_id) AS completed_orders
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    WHERE o.order_status = 'Completed'
    GROUP BY c.customer_id, c.customer_name
)
SELECT
    customer_name,
    completed_orders
FROM repeat_customers
WHERE completed_orders > 1
ORDER BY completed_orders DESC;


SELECT COUNT(*) AS total_customers FROM customers;

SELECT COUNT(*) AS total_products FROM products;

SELECT COUNT(*) AS total_orders FROM orders;

SELECT COUNT(*) AS total_order_items FROM order_items;

