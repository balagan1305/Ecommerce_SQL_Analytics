USE ecommerce_analytics;

-- 1. Customer Repeat Purchase Summary

WITH customer_orders AS (
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS total_delivered_orders
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_unique_id
)

SELECT
    COUNT(*) AS total_unique_customers,

    SUM(
        CASE
            WHEN total_delivered_orders = 1 THEN 1
            ELSE 0
        END
    ) AS one_time_customers,

    SUM(
        CASE
            WHEN total_delivered_orders >= 2 THEN 1
            ELSE 0
        END
    ) AS repeat_customers,

    ROUND(
        SUM(CASE WHEN total_delivered_orders >= 2 THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS repeat_purchase_rate_pct,

    ROUND(AVG(total_delivered_orders), 2)
        AS average_orders_per_customer,

    MAX(total_delivered_orders)
        AS maximum_orders_by_a_customer

FROM customer_orders;
-- Customer Purchase Frequency Distribution

WITH customer_orders AS (
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS total_delivered_orders
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_unique_id
)

SELECT
    total_delivered_orders,
    COUNT(*) AS number_of_customers,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS customer_percentage
FROM customer_orders
GROUP BY total_delivered_orders
ORDER BY total_delivered_orders;

-- 3. Top 10 Customers by Repeat Purchases

WITH customer_orders AS (
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS total_delivered_orders
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_unique_id
),

ranked_customers AS (
    SELECT
        customer_unique_id,
        total_delivered_orders,
        ROW_NUMBER() OVER (
            ORDER BY total_delivered_orders DESC,
                     customer_unique_id
        ) AS purchase_rank
    FROM customer_orders
    WHERE total_delivered_orders >= 2
)

SELECT
    purchase_rank,
    customer_unique_id,
    total_delivered_orders
FROM ranked_customers
WHERE purchase_rank <= 10
ORDER BY purchase_rank;