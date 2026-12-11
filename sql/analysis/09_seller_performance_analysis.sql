USE ecommerce_analytics;

-- 1. Seller Performance Summary

SELECT
    s.seller_id,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    COUNT(*) AS total_products_sold,
    ROUND(SUM(oi.price), 2) AS total_product_revenue,
    ROUND(AVG(oi.price), 2) AS average_selling_price

FROM sellers s
JOIN order_items oi
    ON s.seller_id = oi.seller_id
JOIN orders o
    ON oi.order_id = o.order_id

WHERE o.order_status = 'delivered'

GROUP BY s.seller_id
ORDER BY total_product_revenue DESC;
-- 2. Top 10 Sellers by Product Revenue

WITH seller_metrics AS (
    SELECT
        s.seller_id,
        COUNT(DISTINCT oi.order_id) AS total_orders,
        COUNT(*) AS total_products_sold,
        ROUND(SUM(oi.price), 2) AS total_product_revenue
    FROM sellers s
    JOIN order_items oi
        ON s.seller_id = oi.seller_id
    JOIN orders o
        ON oi.order_id = o.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY s.seller_id
),

ranked_sellers AS (
    SELECT
        seller_id,
        total_orders,
        total_products_sold,
        total_product_revenue,
        ROW_NUMBER() OVER (
            ORDER BY total_product_revenue DESC, seller_id
        ) AS seller_rank
    FROM seller_metrics
)

SELECT
    seller_rank,
    seller_id,
    total_orders,
    total_products_sold,
    total_product_revenue
FROM ranked_sellers
WHERE seller_rank <= 10
ORDER BY seller_rank;
-- 3. Top 10 Sellers by Delivered Order Volume

SELECT
    DENSE_RANK() OVER (
        ORDER BY COUNT(DISTINCT oi.order_id) DESC
    ) AS order_rank,
    s.seller_id,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    COUNT(*) AS total_products_sold,
    ROUND(SUM(oi.price), 2) AS total_product_revenue

FROM sellers s
JOIN order_items oi
    ON s.seller_id = oi.seller_id
JOIN orders o
    ON oi.order_id = o.order_id

WHERE o.order_status = 'delivered'

GROUP BY s.seller_id
ORDER BY total_orders DESC
LIMIT 10;