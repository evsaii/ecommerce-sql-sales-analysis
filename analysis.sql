-- ============================================
-- E-Commerce Sales Business Analysis (SQL)
-- ============================================


-- 1. Total Revenue
SELECT 
    SUM(p.price * oi.quantity) AS total_revenue
FROM order_items oi
JOIN products p 
ON oi.product_id = p.product_id;


-- 2. Total Orders
SELECT 
    COUNT(DISTINCT order_id) AS total_orders
FROM orders;


-- 3. Total Customers
SELECT 
    COUNT(DISTINCT customer_id) AS total_customers
FROM customers;


-- 4. Average Order Value (AOV)
SELECT 
    SUM(p.price * oi.quantity) / COUNT(DISTINCT o.order_id) AS avg_order_value
FROM orders o
JOIN order_items oi 
ON o.order_id = oi.order_id
JOIN products p 
ON oi.product_id = p.product_id;


-- 5. Revenue by Product
SELECT 
    p.product_name,
    SUM(p.price * oi.quantity) AS revenue
FROM order_items oi
JOIN products p 
ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY revenue DESC;


-- 6. Revenue by Category
SELECT 
    p.category,
    SUM(p.price * oi.quantity) AS category_revenue
FROM order_items oi
JOIN products p 
ON oi.product_id = p.product_id
GROUP BY p.category
ORDER BY category_revenue DESC;


-- 7. Monthly Revenue Trend
SELECT 
    strftime('%Y-%m', o.order_date) AS month,
    SUM(p.price * oi.quantity) AS monthly_revenue
FROM orders o
JOIN order_items oi 
ON o.order_id = oi.order_id
JOIN products p 
ON oi.product_id = p.product_id
GROUP BY month
ORDER BY month;


-- 8. Top Customers by Spending
SELECT 
    c.customer_name,
    SUM(p.price * oi.quantity) AS total_spent
FROM customers c
JOIN orders o 
ON c.customer_id = o.customer_id
JOIN order_items oi 
ON o.order_id = oi.order_id
JOIN products p 
ON oi.product_id = p.product_id
GROUP BY c.customer_name
ORDER BY total_spent
