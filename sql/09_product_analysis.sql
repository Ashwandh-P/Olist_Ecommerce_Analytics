-- 1. Total products by category

SELECT
    COALESCE(
        t.product_category_name_english,
        p.product_category_name,
        'unknown'
    ) AS product_category,

    COUNT(*) AS total_products

FROM products p
LEFT JOIN product_category_translation t
    ON p.product_category_name = t.product_category_name
GROUP BY product_category
ORDER BY total_products DESC;


-- 2. Revenue by product category
-- Revenue is based on item price, excluding freight.

SELECT
    COALESCE(
        t.product_category_name_english,
        p.product_category_name,
        'unknown'
    ) AS product_category,

    COUNT(*) AS total_items_sold,

    ROUND(SUM(oi.price)::numeric, 2) AS total_revenue

FROM order_items oi
JOIN orders o
    ON oi.order_id = o.order_id
JOIN products p
    ON oi.product_id = p.product_id
LEFT JOIN product_category_translation t
    ON p.product_category_name = t.product_category_name

WHERE o.order_status = 'delivered'

GROUP BY product_category
ORDER BY total_revenue DESC;


-- 3. Top 15 product categories by revenue

SELECT
    COALESCE(
        t.product_category_name_english,
        p.product_category_name,
        'unknown'
    ) AS product_category,

    COUNT(*) AS total_items_sold,

    ROUND(SUM(oi.price)::numeric, 2) AS total_revenue

FROM order_items oi
JOIN orders o
    ON oi.order_id = o.order_id
JOIN products p
    ON oi.product_id = p.product_id
LEFT JOIN product_category_translation t
    ON p.product_category_name = t.product_category_name

WHERE o.order_status = 'delivered'

GROUP BY product_category
ORDER BY total_revenue DESC
LIMIT 15;


-- 4. Top 10 products by revenue

SELECT
    oi.product_id,

    COALESCE(
        t.product_category_name_english,
        p.product_category_name,
        'unknown'
    ) AS product_category,

    COUNT(*) AS items_sold,

    ROUND(SUM(oi.price)::numeric, 2) AS total_revenue

FROM order_items oi
JOIN orders o
    ON oi.order_id = o.order_id
JOIN products p
    ON oi.product_id = p.product_id
LEFT JOIN product_category_translation t
    ON p.product_category_name = t.product_category_name

WHERE o.order_status = 'delivered'

GROUP BY oi.product_id, product_category
ORDER BY total_revenue DESC
LIMIT 10;


-- 5. Product price statistics

SELECT
    ROUND(MIN(price)::numeric, 2) AS minimum_price,
    ROUND(MAX(price)::numeric, 2) AS maximum_price,
    ROUND(AVG(price)::numeric, 2) AS average_price,
    ROUND(SUM(price)::numeric, 2) AS total_item_revenue
FROM order_items oi
JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered';


-- 6. Products with missing category information

SELECT
    COUNT(*) AS products_without_category
FROM products
WHERE product_category_name IS NULL;


-- 7. Products with missing physical measurements

SELECT
    COUNT(*) FILTER (WHERE product_weight_g IS NULL)
        AS missing_weight,

    COUNT(*) FILTER (WHERE product_length_cm IS NULL)
        AS missing_length,

    COUNT(*) FILTER (WHERE product_height_cm IS NULL)
        AS missing_height,

    COUNT(*) FILTER (WHERE product_width_cm IS NULL)
        AS missing_width

FROM products;
