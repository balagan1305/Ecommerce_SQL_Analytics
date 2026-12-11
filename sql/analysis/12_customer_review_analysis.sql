
USE ecommerce_analytics;

-- 1. Overall Customer Review Summary

WITH unique_reviews AS (
    SELECT
        review_id,
        MAX(review_score) AS review_score,
        MIN(review_creation_date) AS review_date
    FROM order_reviews
    GROUP BY review_id
)

SELECT
    COUNT(*) AS total_reviews,
    ROUND(AVG(review_score), 2) AS average_review_score,
    SUM(CASE WHEN review_score >= 4 THEN 1 ELSE 0 END) AS positive_reviews,
    SUM(CASE WHEN review_score = 3 THEN 1 ELSE 0 END) AS neutral_reviews,
    SUM(CASE WHEN review_score <= 2 THEN 1 ELSE 0 END) AS negative_reviews
FROM unique_reviews;


-- 2. Review Score Distribution

WITH unique_reviews AS (
    SELECT
        review_id,
        MAX(review_score) AS review_score
    FROM order_reviews
    GROUP BY review_id
)

SELECT
    review_score,
    COUNT(*) AS total_reviews,
    ROUND(
        100.0 * COUNT(*) / SUM(COUNT(*)) OVER (),
        2
    ) AS review_percentage
FROM unique_reviews
GROUP BY review_score
ORDER BY review_score;


-- 3. Monthly Customer Review Trend

WITH unique_reviews AS (
    SELECT
        review_id,
        MAX(review_score) AS review_score,
        MIN(review_creation_date) AS review_date
    FROM order_reviews
    GROUP BY review_id
)

SELECT
    DATE_FORMAT(review_date, '%Y-%m') AS review_month,
    COUNT(*) AS total_reviews,
    ROUND(AVG(review_score), 2) AS average_review_score
FROM unique_reviews
GROUP BY DATE_FORMAT(review_date, '%Y-%m')
ORDER BY review_month;
