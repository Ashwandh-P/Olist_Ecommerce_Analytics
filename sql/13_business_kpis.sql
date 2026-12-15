
-- 1. Overall business KPIs

SELECT
    COUNT(*) AS total_orders,

    COUNT(*) FILTER (
        WHERE order_status = 'delivered'
    ) AS delivered_orders,

    COUNT(*) FILTER (
        WHERE order_status = 'canceled'
    ) AS canceled_orders,

    ROUND(
        COUNT(*) FILTER (
            WHERE order_status = 'delivered'
        ) * 100.0 / NULLIF(COUNT(*), 0),
        2
    ) AS delivery_rate,

    ROUND(
        COUNT(*) FILTER (
            WHERE order_status = 'canceled'
        ) * 100.0 / NULLIF(COUNT(*), 0),
        2
    ) AS cancellation_rate

FROM orders;


-- 2. Revenue and average order value

WITH order_revenue AS (
    SELECT
        o.order_id,
        SUM(p.payment_value) AS order_total
    FROM orders o
    JOIN order_payments p
        ON o.order_id = p.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY o.order_id
)

SELECT
    COUNT(*) AS delivered_orders_with_payments,

    ROUND(SUM(order_total)::numeric, 2)
        AS total_revenue,

    ROUND(AVG(order_total)::numeric, 2)
        AS average_order_value

FROM order_revenue;


-- 3. Delivery performance KPIs

SELECT
    COUNT(*) AS eligible_delivered_orders,

    COUNT(*) FILTER (
        WHERE order_delivered_customer_date < order_estimated_delivery_date
    ) AS early_orders,

    COUNT(*) FILTER (
        WHERE order_delivered_customer_date = order_estimated_delivery_date
    ) AS on_time_orders,

    COUNT(*) FILTER (
        WHERE order_delivered_customer_date > order_estimated_delivery_date
    ) AS late_orders,

    ROUND(
        COUNT(*) FILTER (
            WHERE order_delivered_customer_date > order_estimated_delivery_date
        ) * 100.0 / NULLIF(COUNT(*), 0),
        2
    ) AS late_delivery_rate

FROM orders

WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
  AND order_estimated_delivery_date IS NOT NULL;


-- 4. Monthly order performance

SELECT
    DATE_TRUNC('month', order_purchase_timestamp)::date
        AS purchase_month,

    COUNT(*) AS total_orders,

    COUNT(*) FILTER (
        WHERE order_status = 'delivered'
    ) AS delivered_orders,

    COUNT(*) FILTER (
        WHERE order_status = 'canceled'
    ) AS canceled_orders

FROM orders

WHERE order_purchase_timestamp IS NOT NULL

GROUP BY DATE_TRUNC('month', order_purchase_timestamp)
ORDER BY purchase_month;


-- 5. Monthly delivered-order revenue

SELECT
    DATE_TRUNC('month', o.order_purchase_timestamp)::date
        AS purchase_month,

    COUNT(DISTINCT o.order_id) AS delivered_orders,

    ROUND(SUM(p.payment_value)::numeric, 2)
        AS monthly_revenue

FROM orders o
JOIN order_payments p
    ON o.order_id = p.order_id

WHERE o.order_status = 'delivered'
  AND o.order_purchase_timestamp IS NOT NULL

GROUP BY DATE_TRUNC('month', o.order_purchase_timestamp)
ORDER BY purchase_month;
