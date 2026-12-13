USE ecommerce_analytics;

CREATE OR REPLACE VIEW vw_payment_performance AS
SELECT
    op.payment_type,
    COUNT(*) AS total_transactions,
    COUNT(DISTINCT op.order_id) AS total_orders,
    ROUND(SUM(op.payment_value), 2) AS total_payment_value,
    ROUND(AVG(op.payment_value), 2) AS average_payment_value,
    ROUND(
        SUM(op.payment_value) * 100.0 /
        SUM(SUM(op.payment_value)) OVER (), 2
    ) AS payment_contribution_percentage
FROM order_payments op
JOIN orders o
    ON op.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY op.payment_type;
