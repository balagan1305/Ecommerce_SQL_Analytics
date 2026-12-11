USE ecommerce_analytics;

-- 1. Payment Method Summary

SELECT
    payment_type,
    COUNT(*) AS total_transactions,
    COUNT(DISTINCT order_id) AS unique_orders,
    ROUND(SUM(payment_value), 2) AS total_payment_value,
    ROUND(AVG(payment_value), 2) AS average_payment_value,
    ROUND(AVG(payment_installments), 2) AS average_installments

FROM order_payments

GROUP BY payment_type
ORDER BY total_payment_value DESC;

-- 2. Payment Installment Distribution

SELECT
    payment_installments,
    COUNT(*) AS total_transactions,
    COUNT(DISTINCT order_id) AS unique_orders,
    ROUND(SUM(payment_value), 2) AS total_payment_value,
    ROUND(AVG(payment_value), 2) AS average_payment_value

FROM order_payments

GROUP BY payment_installments
ORDER BY payment_installments;