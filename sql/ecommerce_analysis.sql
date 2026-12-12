
-- ==========================================
-- END-TO-END E-COMMERCE ANALYTICS
-- Database: ecommerce_db
-- Dataset: Olist Brazilian E-Commerce
-- ==========================================

-- 1. Customer distribution by state
SELECT
    customer_state,
    COUNT(*) AS total_customers
FROM customers
GROUP BY customer_state
ORDER BY total_customers DESC;


-- 2. Top 10 customer cities
SELECT
    customer_city,
    COUNT(*) AS total_customers
FROM customers
GROUP BY customer_city
ORDER BY total_customers DESC
LIMIT 10;


-- 3. Order status distribution
SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;


-- 4. Delivery and cancellation performance
SELECT
    COUNT(*) AS total_orders,
    COUNT(*) FILTER (
        WHERE order_status = 'delivered'
    ) AS delivered_orders,
    ROUND(
        COUNT(*) FILTER (
            WHERE order_status = 'delivered'
        ) * 100.0 / COUNT(*), 2
    ) AS delivery_percentage,
    COUNT(*) FILTER (
        WHERE order_status = 'canceled'
    ) AS canceled_orders,
    ROUND(
        COUNT(*) FILTER (
            WHERE order_status = 'canceled'
        ) * 100.0 / COUNT(*), 2
    ) AS cancellation_percentage
FROM orders;


-- 5. Monthly revenue
SELECT
    TO_CHAR(
        DATE_TRUNC('month', o.order_purchase_timestamp),
        'YYYY-MM'
    ) AS sales_month,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM orders o
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY DATE_TRUNC('month', o.order_purchase_timestamp)
ORDER BY DATE_TRUNC('month', o.order_purchase_timestamp);


-- 6. Monthly order count
SELECT
    TO_CHAR(
        DATE_TRUNC('month', order_purchase_timestamp),
        'YYYY-MM'
    ) AS order_month,
    COUNT(*) AS total_orders
FROM orders
GROUP BY DATE_TRUNC('month', order_purchase_timestamp)
ORDER BY DATE_TRUNC('month', order_purchase_timestamp);


-- 7. Monthly Average Order Value (AOV)
SELECT
    TO_CHAR(
        DATE_TRUNC('month', o.order_purchase_timestamp),
        'YYYY-MM'
    ) AS sales_month,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.price), 2) AS total_revenue,
    ROUND(
        SUM(oi.price) / COUNT(DISTINCT o.order_id),
        2
    ) AS average_order_value
FROM orders o
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY DATE_TRUNC('month', o.order_purchase_timestamp)
ORDER BY DATE_TRUNC('month', o.order_purchase_timestamp);


-- 8. Top 10 product categories by revenue
SELECT
    COALESCE(
        ct.product_category_name_english,
        p.product_category_name
    ) AS product_category,
    COUNT(oi.order_item_id) AS total_items,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
LEFT JOIN category_translation ct
    ON p.product_category_name = ct.product_category_name
GROUP BY
    COALESCE(
        ct.product_category_name_english,
        p.product_category_name
    )
ORDER BY total_revenue DESC
LIMIT 10;
