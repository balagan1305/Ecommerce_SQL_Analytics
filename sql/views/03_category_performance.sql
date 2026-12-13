USE ecommerce_analytics;

CREATE OR REPLACE VIEW vw_category_performance AS
WITH category_sales AS (
    SELECT
        COALESCE(
            pct.product_category_name_english,
            p.product_category_name,
            'Uncategorized'
        ) AS product_category,
        COUNT(DISTINCT o.order_id) AS total_orders,
        SUM(oi.price) AS total_revenue,
        SUM(oi.freight_value) AS total_freight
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
    total_orders,
    ROUND(total_revenue, 2) AS total_revenue,
    ROUND(total_freight, 2) AS total_freight,
    ROUND(
        total_revenue * 100.0 /
        SUM(total_revenue) OVER (), 2
    ) AS revenue_contribution_percentage
FROM category_sales;
