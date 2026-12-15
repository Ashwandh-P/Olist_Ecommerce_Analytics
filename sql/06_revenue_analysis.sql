-- 1. Total payment revenue from delivered orders

SELECT
    ROUND(SUM(p.payment_value)::numeric, 2)
        AS total_delivered_revenue
FROM orders o
JOIN order_payments p
    ON o.order_id = p.order_id
WHERE o.order_status = 'delivered';


-- 2. Monthly revenue from delivered orders

SELECT
    DATE_TRUNC('month', o.order_purchase_timestamp)::date
        AS purchase_month,

    ROUND(SUM(p.payment_value)::numeric, 2)
        AS monthly_revenue

FROM orders o
JOIN order_payments p
    ON o.order_id = p.order_id
WHERE o.order_status = 'delivered'
  AND o.order_purchase_timestamp IS NOT NULL
GROUP BY DATE_TRUNC('month', o.order_purchase_timestamp)
ORDER BY purchase_month;


-- 3. Number of delivered orders with payment records

SELECT
    COUNT(DISTINCT o.order_id) AS delivered_orders_with_payments
FROM orders o
JOIN order_payments p
    ON o.order_id = p.order_id
WHERE o.order_status = 'delivered';


-- 4. Average order value (AOV)

-- First calculate total payment per order.
-- Then calculate the average across eligible delivered orders.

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
    COUNT(*) AS orders_with_payments,
    ROUND(AVG(order_total)::numeric, 2) AS average_order_value
FROM order_revenue;


-- 5. Delivered orders without payment records

SELECT
    o.order_id,
    o.order_status
FROM orders o
LEFT JOIN order_payments p
    ON o.order_id = p.order_id
WHERE o.order_status = 'delivered'
GROUP BY o.order_id, o.order_status
HAVING COUNT(p.order_id) = 0;
