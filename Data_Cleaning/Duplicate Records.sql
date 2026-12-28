--Check duplicate customers

SELECT
    customer_id,
    COUNT(*) AS Total_Count
FROM raw_customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

--Check duplicate orders
SELECT
    order_id,
    COUNT(*) AS Total_Count
FROM raw_orders
GROUP BY order_id
HAVING COUNT(*) > 1;

--Check duplicate products
SELECT
    product_id,
    COUNT(*) AS Total_Count
FROM raw_products
GROUP BY product_id
HAVING COUNT(*) > 1;

--Check duplicate sellers

SELECT
    seller_id,
    COUNT(*) AS Total_Count
FROM raw_sellers
GROUP BY seller_id
HAVING COUNT(*) > 1;

--Check duplicate order items
SELECT
    order_id,
    order_item_id,
    COUNT(*) AS Total_Count
FROM raw_order_items
GROUP BY order_id, order_item_id
HAVING COUNT(*) > 1;

--Check duplicate payments
SELECT
    order_id,
    payment_sequential,
    COUNT(*) AS Total_Count
FROM raw_order_payments
GROUP BY order_id, payment_sequential
HAVING COUNT(*) > 1;

--Check duplicate reviews

SELECT
    review_id,
    COUNT(*) AS Total_Count
FROM raw_order_reviews
GROUP BY review_id
HAVING COUNT(*) > 1;

--Check duplicate product categories
SELECT
    product_category_name,
    COUNT(*) AS Total_Count
FROM raw_category_translation
GROUP BY product_category_name
HAVING COUNT(*) > 1;

USE MarketMatrix_Ecommerce;
GO

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME IN (
    'raw_category_translation',
    'clean_category_translation',
    'raw_customers'
)
ORDER BY TABLE_NAME, ORDINAL_POSITION;