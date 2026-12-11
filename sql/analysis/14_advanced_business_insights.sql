
USE ecommerce_analytics;

-- 1. Overall Business Performance Dashboard

SELECT
    COUNT(DISTINCT o.order_id) AS total_delivered_orders,
    COUNT(DISTINCT c.customer_unique_id) AS unique_customers,
    COUNT(DISTINCT oi.product_id) AS unique_products,
    ROUND(SUM(oi.price), 2) AS total_product_revenue,
    ROUND(SUM(oi.freight_value), 2) AS total_freight_revenue,
    ROUND(
        SUM(oi.price) / COUNT(DISTINCT o.order_id), 2
    ) AS average_product_value_per_order
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered';


-- 2. Monthly Sales Growth Analysis

WITH monthly_sales AS (
    SELECT
        DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS sales_month,
        ROUND(SUM(oi.price), 2) AS monthly_revenue
    FROM orders o
    JOIN order_items oi
        ON o.order_id = oi.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m')
),
sales_growth AS (
    SELECT
        sales_month,
        monthly_revenue,
        LAG(monthly_revenue) OVER (
            ORDER BY sales_month
        ) AS previous_month_revenue
    FROM monthly_sales
)
SELECT
    sales_month,
    monthly_revenue,
    previous_month_revenue,
    ROUND(
        monthly_revenue - previous_month_revenue, 2
    ) AS revenue_change,
    ROUND(
        (monthly_revenue - previous_month_revenue)
        / NULLIF(previous_month_revenue, 0) * 100, 2
    ) AS growth_percentage
FROM sales_growth
ORDER BY sales_month;


-- 3. Customer Purchase Behaviour

WITH customer_orders AS (
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS total_orders
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_unique_id
)
SELECT
    CASE
        WHEN total_orders = 1 THEN 'One-Time Customers'
        WHEN total_orders BETWEEN 2 AND 3 THEN 'Repeat Customers'
        ELSE 'Frequent Customers'
    END AS customer_segment,
    COUNT(*) AS total_customers,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2
    ) AS customer_percentage,
    ROUND(AVG(total_orders), 2) AS average_orders_per_customer
FROM customer_orders
GROUP BY customer_segment
ORDER BY total_customers DESC;


-- 4. Top 10 Product Categories by Revenue Contribution

WITH category_sales AS (
    SELECT
        COALESCE(
            pct.product_category_name_english,
            p.product_category_name,
            'Uncategorized'
        ) AS product_category,
        SUM(oi.price) AS category_revenue
    FROM orders o
    JOIN order_items oi
        ON o.order_id = oi.order_id
    JOIN products p
        ON oi.product_id = p.product_id
    LEFT JOIN product_category_translation pct
        ON p.product_category_name = pct.product_category_name
    WHERE o.order_status = 'delivered'
    GROUP BY product_category
)
SELECT
    product_category,
    ROUND(category_revenue, 2) AS product_revenue,
    ROUND(
        category_revenue * 100.0 /
        SUM(category_revenue) OVER (), 2
    ) AS revenue_contribution_percentage
FROM category_sales
ORDER BY category_revenue DESC
LIMIT 10;
