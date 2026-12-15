-- 1. Payment method distribution and revenue

SELECT
    payment_type,
    COUNT(*) AS payment_records,
    ROUND(SUM(payment_value)::numeric, 2) AS total_payment_value,
    ROUND(AVG(payment_value)::numeric, 2) AS average_payment_value
FROM order_payments
GROUP BY payment_type
ORDER BY total_payment_value DESC;


-- 2. Payment method percentage distribution

SELECT
    payment_type,
    COUNT(*) AS payment_records,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM order_payments
GROUP BY payment_type
ORDER BY payment_records DESC;


-- 3. Credit-card instalment distribution

SELECT
    payment_installments,
    COUNT(*) AS payment_records,
    ROUND(SUM(payment_value)::numeric, 2) AS total_payment_value,
    ROUND(AVG(payment_value)::numeric, 2) AS average_payment_value
FROM order_payments
WHERE payment_type = 'credit_card'
GROUP BY payment_installments
ORDER BY payment_installments;


-- 4. Most commonly used credit-card instalment option

SELECT
    payment_installments,
    COUNT(*) AS payment_records
FROM order_payments
WHERE payment_type = 'credit_card'
GROUP BY payment_installments
ORDER BY payment_records DESC
LIMIT 1;


-- 5. Check unusual zero-value payments

SELECT
    payment_type,
    COUNT(*) AS zero_value_records
FROM order_payments
WHERE payment_value = 0
GROUP BY payment_type
ORDER BY zero_value_records DESC;


-- 6. Check unusual zero-instalment records

SELECT
    payment_type,
    payment_installments,
    COUNT(*) AS record_count
FROM order_payments
WHERE payment_installments = 0
GROUP BY payment_type, payment_installments;


-- 7. Payment method revenue by order status

SELECT
    o.order_status,
    p.payment_type,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(p.payment_value)::numeric, 2) AS total_payment_value
FROM orders o
JOIN order_payments p
    ON o.order_id = p.order_id
GROUP BY o.order_status, p.payment_type
ORDER BY o.order_status, total_payment_value DESC;
