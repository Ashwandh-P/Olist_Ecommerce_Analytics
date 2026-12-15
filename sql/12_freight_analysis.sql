
-- 1. Overall freight statistics

SELECT
    COUNT(*) AS total_items,

    ROUND(SUM(freight_value)::numeric, 2)
        AS total_freight_value,

    ROUND(AVG(freight_value)::numeric, 2)
        AS average_freight_value,

    ROUND(MIN(freight_value)::numeric, 2)
        AS minimum_freight,

    ROUND(MAX(freight_value)::numeric, 2)
        AS maximum_freight

FROM order_items oi
JOIN orders o
    ON oi.order_id = o.order_id

WHERE o.order_status = 'delivered';


-- 2. Freight value by customer state

SELECT
    c.customer_state,

    COUNT(*) AS total_items,

    ROUND(SUM(oi.freight_value)::numeric, 2)
        AS total_freight,

    ROUND(AVG(oi.freight_value)::numeric, 2)
        AS average_freight

FROM order_items oi
JOIN orders o
    ON oi.order_id = o.order_id
JOIN customers c
    ON o.customer_id = c.customer_id

WHERE o.order_status = 'delivered'

GROUP BY c.customer_state
ORDER BY average_freight DESC;


-- 3. Top 10 states by average freight value

SELECT
    c.customer_state,

    COUNT(*) AS total_items,

    ROUND(AVG(oi.freight_value)::numeric, 2)
        AS average_freight

FROM order_items oi
JOIN orders o
    ON oi.order_id = o.order_id
JOIN customers c
    ON o.customer_id = c.customer_id

WHERE o.order_status = 'delivered'

GROUP BY c.customer_state
ORDER BY average_freight DESC
LIMIT 10;


-- 4. Bottom 10 states by average freight value

SELECT
    c.customer_state,

    COUNT(*) AS total_items,

    ROUND(AVG(oi.freight_value)::numeric, 2)
        AS average_freight

FROM order_items oi
JOIN orders o
    ON oi.order_id = o.order_id
JOIN customers c
    ON o.customer_id = c.customer_id

WHERE o.order_status = 'delivered'

GROUP BY c.customer_state
ORDER BY average_freight ASC
LIMIT 10;


-- 5. Freight as a percentage of item price

SELECT
    ROUND(SUM(oi.price)::numeric, 2)
        AS total_item_value,

    ROUND(SUM(oi.freight_value)::numeric, 2)
        AS total_freight_value,

    ROUND(
        SUM(oi.freight_value) * 100.0 /
        NULLIF(SUM(oi.price), 0),
        2
    ) AS freight_percentage

FROM order_items oi
JOIN orders o
    ON oi.order_id = o.order_id

WHERE o.order_status = 'delivered';
