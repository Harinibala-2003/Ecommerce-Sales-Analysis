CREATE DATABASE ecommerce_sales_db;
USE ecommerce_sales_db;


-- 1. Customers Table
CREATE TABLE customers (
    customer_id VARCHAR(10) PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    signup_date DATE
);

-- 2. Products Table
CREATE TABLE products (
    product_id VARCHAR(10) PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

-- 3. Orders Table
CREATE TABLE orders (
    order_id VARCHAR(10) PRIMARY KEY,
    customer_id VARCHAR(10),
    order_date DATE,
    order_status VARCHAR(20),
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

-- 4. Order Details Table
CREATE TABLE order_details (
    order_detail_id VARCHAR(12) PRIMARY KEY,
    order_id VARCHAR(10),
    product_id VARCHAR(10),
    quantity INT,
    unit_price DECIMAL(10,2),
    FOREIGN KEY (order_id)
        REFERENCES orders(order_id),
    FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);

-- 5. Payments Table
CREATE TABLE payments (
    payment_id VARCHAR(10) PRIMARY KEY,
    order_id VARCHAR(10) UNIQUE,
    payment_method VARCHAR(50),
    payment_status VARCHAR(20),
    amount DECIMAL(10,2),
    FOREIGN KEY (order_id)
        REFERENCES orders(order_id)
);


SHOW TABLES;

SELECT 'customers' AS table_name, COUNT(*) AS total_records FROM customers
UNION ALL
SELECT 'products', COUNT(*) FROM products
UNION ALL
SELECT 'orders', COUNT(*) FROM orders
UNION ALL
SELECT 'order_details', COUNT(*) FROM order_details
UNION ALL
SELECT 'payments', COUNT(*) FROM payments;

-- NULL Value Check
USE ecommerce_sales_db;

SELECT
    COUNT(*) AS total_rows,
    SUM(customer_id IS NULL) AS null_customer_id,
    SUM(customer_name IS NULL) AS null_customer_name,
    SUM(city IS NULL) AS null_city,
    SUM(state IS NULL) AS null_state,
    SUM(signup_date IS NULL) AS null_signup_date
FROM customers;


-- Duplicate Records Check
SELECT customer_id, COUNT(*) AS duplicate_count
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;


-- Invalid Quantity Check
SELECT *
FROM order_details
WHERE quantity <= 0;


-- Invalid Price Check
SELECT *
FROM products
WHERE price <= 0;

-- Total Revenue Analysis
SELECT
    SUM(quantity * unit_price) AS total_revenue
FROM order_details;

-- Monthly Revenue Analysis
SELECT
    MONTH(order_date) AS month_number,
    MONTHNAME(order_date) AS month_name,
    SUM(od.quantity * od.unit_price) AS monthly_revenue
FROM orders o
JOIN order_details od
    ON o.order_id = od.order_id
GROUP BY
    MONTH(order_date),
    MONTHNAME(order_date)
ORDER BY month_number;


-- Top 10 Best-Selling Products
SELECT
    p.product_name,
    SUM(od.quantity) AS total_quantity_sold,
    SUM(od.quantity * od.unit_price) AS total_revenue
FROM products p
JOIN order_details od
    ON p.product_id = od.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_quantity_sold DESC
LIMIT 10;

-- Category-wise Sales Analysis
SELECT
    p.category,
    SUM(od.quantity) AS total_quantity_sold,
    SUM(od.quantity * od.unit_price) AS total_revenue
FROM products p
JOIN order_details od
    ON p.product_id = od.product_id
GROUP BY p.category
ORDER BY total_revenue DESC;

-- Top 10 Customers by Revenue
SELECT
    c.customer_id,
    c.customer_name,
    SUM(od.quantity * od.unit_price) AS total_spent
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_details od
    ON o.order_id = od.order_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC
LIMIT 10;

-- Order Status Analysis
SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;

-- Payment Method Analysis
SELECT
    payment_method,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_amount
FROM payments
GROUP BY payment_method
ORDER BY total_amount DESC;

-- City-wise Sales Analysis
SELECT
    c.city,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(od.quantity * od.unit_price) AS total_revenue
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_details od
    ON o.order_id = od.order_id
GROUP BY c.city
ORDER BY total_revenue DESC;


-- Average Order Value Analysis
SELECT
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(od.quantity * od.unit_price) AS total_revenue,
    ROUND(
        SUM(od.quantity * od.unit_price) / COUNT(DISTINCT o.order_id), 2
    ) AS average_order_value
FROM orders o
JOIN order_details od
    ON o.order_id = od.order_id;
    
-- Payment Status Analysis
SELECT
    payment_status,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_amount
FROM payments
GROUP BY payment_status
ORDER BY total_transactions DESC;

-- Repeat Customer Analysis
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 1
ORDER BY total_orders DESC;

-- Monthly Order Status Analysis
SELECT
    MONTHNAME(order_date) AS month_name,
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY MONTH(order_date), MONTHNAME(order_date), order_status
ORDER BY MONTH(order_date), total_orders DESC;

-- Top 5 Products by Revenue
SELECT
    p.product_name,
    p.category,
    SUM(od.quantity * od.unit_price) AS total_revenue
FROM products p
JOIN order_details od
    ON p.product_id = od.product_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY total_revenue DESC
LIMIT 5;

-- State-wise Sales Analysis
SELECT
    c.state,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(od.quantity * od.unit_price) AS total_revenue
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_details od
    ON o.order_id = od.order_id
GROUP BY c.state
ORDER BY total_revenue DESC;

-- Monthly Customer Registration Analysis
SELECT
    MONTHNAME(signup_date) AS month_name,
    COUNT(customer_id) AS total_customers
FROM customers
GROUP BY MONTH(signup_date), MONTHNAME(signup_date)
ORDER BY MONTH(signup_date);

-- Product Category Performance Analysis
SELECT
    p.category,
    COUNT(DISTINCT p.product_id) AS total_products,
    SUM(od.quantity) AS total_quantity_sold,
    ROUND(AVG(od.unit_price), 2) AS average_selling_price,
    SUM(od.quantity * od.unit_price) AS total_revenue
FROM products p
JOIN order_details od
    ON p.product_id = od.product_id
GROUP BY p.category
ORDER BY total_revenue DESC;

-- Cancelled and Returned Orders Analysis
SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
WHERE order_status IN ('Cancelled', 'Returned')
GROUP BY order_status;

-- Revenue by Order Status
SELECT
    o.order_status,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(od.quantity * od.unit_price) AS total_revenue
FROM orders o
JOIN order_details od
    ON o.order_id = od.order_id
GROUP BY o.order_status
ORDER BY total_revenue DESC;

-- Order Status Percentage Analysis
SELECT
    order_status,
    COUNT(*) AS total_orders,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM orders), 2
    ) AS order_percentage
FROM orders
GROUP BY order_status
ORDER BY order_percentage DESC;

-- Payment Method vs Payment Status Analysis
SELECT
    payment_method,
    payment_status,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_amount
FROM payments
GROUP BY payment_method, payment_status
ORDER BY payment_method, total_transactions DESC;

-- Customer Purchase Frequency Analysis
SELECT
    COUNT(*) AS customer_count,
    total_orders
FROM (
    SELECT
        customer_id,
        COUNT(order_id) AS total_orders
    FROM orders
    GROUP BY customer_id
) AS customer_orders
GROUP BY total_orders
ORDER BY total_orders;

-- Monthly Revenue Growth Analysis
WITH monthly_sales AS (
    SELECT
        MONTH(o.order_date) AS month_number,
        MONTHNAME(o.order_date) AS month_name,
        SUM(od.quantity * od.unit_price) AS monthly_revenue
    FROM orders o
    JOIN order_details od
        ON o.order_id = od.order_id
    GROUP BY MONTH(o.order_date), MONTHNAME(o.order_date)
)
SELECT
    month_name,
    monthly_revenue,
    LAG(monthly_revenue) OVER (ORDER BY month_number) AS previous_month_revenue,
    ROUND(
        (monthly_revenue - LAG(monthly_revenue) OVER (ORDER BY month_number))
        * 100.0 /
        NULLIF(LAG(monthly_revenue) OVER (ORDER BY month_number), 0), 2
    ) AS revenue_growth_percentage
FROM monthly_sales
ORDER BY month_number;

-- Category-wise Revenue Contribution
SELECT
    p.category,
    SUM(od.quantity * od.unit_price) AS category_revenue,
    ROUND(
        SUM(od.quantity * od.unit_price) * 100.0 /
        (SELECT SUM(quantity * unit_price) FROM order_details), 2
    ) AS revenue_percentage
FROM products p
JOIN order_details od
    ON p.product_id = od.product_id
GROUP BY p.category
ORDER BY revenue_percentage DESC;

-- Order Value Distribution Analysis
SELECT
    CASE
        WHEN order_value < 50000 THEN 'Below 50K'
        WHEN order_value < 100000 THEN '50K - 1 Lakh'
        WHEN order_value < 200000 THEN '1 Lakh - 2 Lakh'
        ELSE 'Above 2 Lakh'
    END AS order_value_range,
    COUNT(*) AS total_orders
FROM (
    SELECT
        order_id,
        SUM(quantity * unit_price) AS order_value
    FROM order_details
    GROUP BY order_id
) AS order_summary
GROUP BY order_value_range
ORDER BY MIN(order_value);

-- Top 10 Cities by Customer Count
SELECT
    city,
    COUNT(customer_id) AS total_customers
FROM customers
GROUP BY city
ORDER BY total_customers DESC
LIMIT 10;

-- Customers with No Orders
SELECT
    c.customer_id,
    c.customer_name,
    c.city
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- High-Value Repeat Customers Analysis
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(od.quantity * od.unit_price), 2) AS total_spent
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_details od
    ON o.order_id = od.order_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(DISTINCT o.order_id) >= 5
ORDER BY total_spent DESC;

-- Highest Revenue Month Analysis
SELECT
    MONTHNAME(o.order_date) AS month_name,
    ROUND(SUM(od.quantity * od.unit_price), 2) AS total_revenue
FROM orders o
JOIN order_details od
    ON o.order_id = od.order_id
GROUP BY MONTH(o.order_date), MONTHNAME(o.order_date)
ORDER BY total_revenue DESC
LIMIT 1;

-- Top 10 Products by Quantity Sold
SELECT
    p.product_name,
    p.category,
    SUM(od.quantity) AS total_quantity_sold
FROM products p
JOIN order_details od
    ON p.product_id = od.product_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY total_quantity_sold DESC
LIMIT 10;

-- Monthly Active Customers Analysis
SELECT
    MONTHNAME(order_date) AS month_name,
    COUNT(DISTINCT customer_id) AS active_customers
FROM orders
GROUP BY MONTH(order_date), MONTHNAME(order_date)
ORDER BY MONTH(order_date);

-- Customer Retention Analysis
SELECT
    COUNT(*) AS total_customers,
    SUM(total_orders > 1) AS repeat_customers,
    ROUND(
        SUM(total_orders > 1) * 100.0 / COUNT(*), 2
    ) AS repeat_customer_percentage
FROM (
    SELECT
        customer_id,
        COUNT(order_id) AS total_orders
    FROM orders
    GROUP BY customer_id
) AS customer_summary;

-- Payment Success Rate Analysis
SELECT
    COUNT(*) AS total_transactions,
    SUM(payment_status = 'Success') AS successful_transactions,
    ROUND(
        SUM(payment_status = 'Success') * 100.0 / COUNT(*), 2
    ) AS success_rate_percentage
FROM payments;