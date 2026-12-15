
-- 1. Overall review score distribution
-- Based on delivered orders.

SELECT
    r.review_score,
    COUNT(*) AS total_reviews,

    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS percentage

FROM order_reviews r
JOIN orders o
    ON r.order_id = o.order_id

WHERE o.order_status = 'delivered'

GROUP BY r.review_score
ORDER BY r.review_score;


-- 2. Average review score

SELECT
    COUNT(*) AS total_review_records,
    ROUND(AVG(r.review_score)::numeric, 2)
        AS average_review_score

FROM order_reviews r
JOIN orders o
    ON r.order_id = o.order_id

WHERE o.order_status = 'delivered';


-- 3. Positive versus negative reviews

SELECT
    CASE
        WHEN r.review_score >= 4 THEN 'Positive (4-5)'
        WHEN r.review_score <= 2 THEN 'Negative (1-2)'
        ELSE 'Neutral (3)'
    END AS review_category,

    COUNT(*) AS total_reviews,

    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS percentage

FROM order_reviews r
JOIN orders o
    ON r.order_id = o.order_id

WHERE o.order_status = 'delivered'

GROUP BY review_category
ORDER BY total_reviews DESC;


-- 4. Review score by customer state

SELECT
    c.customer_state,

    COUNT(*) AS total_reviews,

    ROUND(AVG(r.review_score)::numeric, 2)
        AS average_review_score

FROM order_reviews r
JOIN orders o
    ON r.order_id = o.order_id
JOIN customers c
    ON o.customer_id = c.customer_id

WHERE o.order_status = 'delivered'

GROUP BY c.customer_state
ORDER BY average_review_score DESC;


-- 5. Missing review comments

SELECT
    COUNT(*) FILTER (
        WHERE review_comment_title IS NULL
    ) AS missing_titles,

    COUNT(*) FILTER (
        WHERE review_comment_message IS NULL
    ) AS missing_messages

FROM order_reviews;


-- 6. Review score by order status

SELECT
    o.order_status,

    COUNT(*) AS total_review_records,

    ROUND(AVG(r.review_score)::numeric, 2)
        AS average_review_score

FROM order_reviews r
JOIN orders o
    ON r.order_id = o.order_id

GROUP BY o.order_status
ORDER BY total_review_records DESC;
