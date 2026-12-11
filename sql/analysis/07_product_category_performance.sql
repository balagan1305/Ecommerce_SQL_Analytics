USE ecommerce_analytics;

SELECT
    COALESCE(
    NULLIF(TRIM(pct.product_category_name_english), ''),
    NULLIF(TRIM(p.product_category_name), ''),
    'Uncategorized'
     )AS product_category,

    COUNT(DISTINCT oi.order_id) AS total_orders,

    COUNT(*) AS units_sold,

    ROUND(SUM(oi.price), 2) AS product_revenue,

    ROUND(AVG(oi.price), 2) AS average_selling_price,

    ROUND(
        SUM(oi.price) * 100.0 /
        SUM(SUM(oi.price)) OVER (),
        2
    ) AS revenue_contribution_pct

FROM order_items oi

JOIN orders o
    ON oi.order_id = o.order_id

JOIN products p
    ON oi.product_id = p.product_id

LEFT JOIN product_category_translation pct
    ON p.product_category_name = pct.product_category_name

WHERE o.order_status = 'delivered'

GROUP BY
    COALESCE(
        NULLIF(TRIM(pct.product_category_name_english), ''),
        NULLIF(TRIM(p.product_category_name), ''),
        'Uncategorized'
    )

ORDER BY product_revenue DESC;