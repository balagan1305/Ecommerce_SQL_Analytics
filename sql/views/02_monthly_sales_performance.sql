USE ecommerce_analytics;

CREATE OR REPLACE VIEW vw_monthly_sales_performance AS
WITH monthly_sales AS (
    SELECT
        STR_TO_DATE(
            DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m-01'),
            '%Y-%m-%d'
        ) AS sales_month,
        SUM(oi.price) AS monthly_revenue
    FROM orders o
    JOIN order_items oi
        ON o.order_id = oi.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY sales_month
)
SELECT
    current_month.sales_month,
    ROUND(current_month.monthly_revenue, 2) AS monthly_revenue,
    ROUND(previous_month.monthly_revenue, 2) AS previous_month_revenue,
    ROUND(
        current_month.monthly_revenue -
        previous_month.monthly_revenue, 2
    ) AS revenue_change,
    ROUND(
        (current_month.monthly_revenue -
        previous_month.monthly_revenue) /
        NULLIF(previous_month.monthly_revenue, 0) * 100, 2
    ) AS growth_percentage
FROM monthly_sales current_month
LEFT JOIN monthly_sales previous_month
    ON previous_month.sales_month =
       DATE_SUB(current_month.sales_month, INTERVAL 1 MONTH);
