WITH order_values AS (
    SELECT
        o.order_id,
        c.customer_unique_id,
        o.order_purchase_timestamp,
        SUM(oi.price) AS order_product_sales
    FROM orders o
    JOIN customers c
        ON o.customer_id = c.customer_id
    JOIN order_items oi
        ON o.order_id = oi.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY
        o.order_id,
        c.customer_unique_id,
        o.order_purchase_timestamp
),
rfm AS (
    SELECT
        customer_unique_id,
        DATEDIFF(
            (SELECT MAX(order_purchase_timestamp)
             FROM order_values),
            MAX(order_purchase_timestamp)
        ) AS recency_days,
        COUNT(DISTINCT order_id) AS frequency,
        SUM(order_product_sales) AS monetary_value
    FROM order_values
    GROUP BY customer_unique_id
),
rfm_scores AS (
    SELECT
        customer_unique_id,
        recency_days,
        frequency,
        monetary_value,
        6 - NTILE(5) OVER (
            ORDER BY recency_days ASC
        ) AS r_score,
        NTILE(5) OVER (
            ORDER BY frequency ASC
        ) AS f_score,
        NTILE(5) OVER (
            ORDER BY monetary_value ASC
        ) AS m_score
    FROM rfm
),
customer_segments AS (
    SELECT
        *,
        CASE
            WHEN r_score >= 4 AND f_score >= 4
                THEN 'Champions'
            WHEN r_score >= 3 AND f_score >= 4
                THEN 'Loyal Customers'
            WHEN r_score >= 4 AND f_score <= 2
                THEN 'Recent Customers'
            WHEN r_score <= 2 AND f_score >= 3
                THEN 'At Risk'
            WHEN r_score <= 2 AND f_score <= 2
                THEN 'Hibernating'
            ELSE 'Potential Loyalists'
        END AS customer_segment
    FROM rfm_scores
)
SELECT
    customer_segment,
    COUNT(*) AS total_customers,
    ROUND(AVG(monetary_value), 2) AS average_customer_value
FROM customer_segments
GROUP BY customer_segment
ORDER BY total_customers DESC;
