
-- 1. Check missing values in orders

SELECT
    COUNT(*) FILTER (WHERE order_purchase_timestamp IS NULL)
        AS missing_purchase_date,
    COUNT(*) FILTER (WHERE order_approved_at IS NULL)
        AS missing_approval_date,
    COUNT(*) FILTER (WHERE order_delivered_carrier_date IS NULL)
        AS missing_carrier_date,
    COUNT(*) FILTER (WHERE order_delivered_customer_date IS NULL)
        AS missing_delivery_date,
    COUNT(*) FILTER (WHERE order_estimated_delivery_date IS NULL)
        AS missing_estimated_date
FROM orders;


-- 2. Check missing values in customers

SELECT
    COUNT(*) FILTER (WHERE customer_id IS NULL)
        AS missing_customer_id,
    COUNT(*) FILTER (WHERE customer_unique_id IS NULL)
        AS missing_unique_id,
    COUNT(*) FILTER (WHERE customer_zip_code_prefix IS NULL)
        AS missing_zip_code,
    COUNT(*) FILTER (WHERE customer_city IS NULL)
        AS missing_city,
    COUNT(*) FILTER (WHERE customer_state IS NULL)
        AS missing_state
FROM customers;


-- 3. Check missing values in order_items

SELECT
    COUNT(*) FILTER (WHERE order_id IS NULL)
        AS missing_order_id,
    COUNT(*) FILTER (WHERE product_id IS NULL)
        AS missing_product_id,
    COUNT(*) FILTER (WHERE seller_id IS NULL)
        AS missing_seller_id,
    COUNT(*) FILTER (WHERE price IS NULL)
        AS missing_price,
    COUNT(*) FILTER (WHERE freight_value IS NULL)
        AS missing_freight
FROM order_items;


-- 4. Check missing values in order_payments

SELECT
    COUNT(*) FILTER (WHERE order_id IS NULL)
        AS missing_order_id,
    COUNT(*) FILTER (WHERE payment_type IS NULL)
        AS missing_payment_type,
    COUNT(*) FILTER (WHERE payment_value IS NULL)
        AS missing_payment_value
FROM order_payments;


-- 5. Check missing review information

SELECT
    COUNT(*) FILTER (WHERE review_id IS NULL)
        AS missing_review_id,
    COUNT(*) FILTER (WHERE order_id IS NULL)
        AS missing_order_id,
    COUNT(*) FILTER (WHERE review_score IS NULL)
        AS missing_review_score,
    COUNT(*) FILTER (WHERE review_comment_title IS NULL)
        AS missing_title,
    COUNT(*) FILTER (WHERE review_comment_message IS NULL)
        AS missing_message
FROM order_reviews;


-- 6. Check missing product information

SELECT
    COUNT(*) FILTER (WHERE product_id IS NULL)
        AS missing_product_id,
    COUNT(*) FILTER (WHERE product_category_name IS NULL)
        AS missing_category,
    COUNT(*) FILTER (WHERE product_weight_g IS NULL)
        AS missing_weight,
    COUNT(*) FILTER (WHERE product_length_cm IS NULL)
        AS missing_length,
    COUNT(*) FILTER (WHERE product_height_cm IS NULL)
        AS missing_height,
    COUNT(*) FILTER (WHERE product_width_cm IS NULL)
        AS missing_width
FROM products;


-- 7. Check empty strings in important text columns

SELECT
    COUNT(*) FILTER (WHERE TRIM(order_status) = '')
        AS empty_order_status
FROM orders;
