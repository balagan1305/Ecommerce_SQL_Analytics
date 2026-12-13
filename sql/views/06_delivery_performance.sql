USE ecommerce_analytics;

CREATE OR REPLACE VIEW vw_delivery_performance AS
SELECT
    order_status,
    COUNT(*) AS total_orders,
    ROUND(
        AVG(
            DATEDIFF(
                order_delivered_customer_date,
                order_purchase_timestamp
            )
        ), 2
    ) AS average_delivery_days,
    ROUND(
        AVG(
            DATEDIFF(
                order_estimated_delivery_date,
                order_delivered_customer_date
            )
        ), 2
    ) AS average_days_before_estimated_date
FROM orders
WHERE order_status = 'delivered'
GROUP BY order_status;