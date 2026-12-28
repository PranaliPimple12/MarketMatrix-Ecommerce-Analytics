--customers

SELECT *
FROM clean_customers
WHERE customer_id IS NULL;

--Orders

SELECT *
FROM clean_orders
WHERE order_id IS NULL
   OR customer_id IS NULL;

--Order items

SELECT *
FROM clean_order_items
WHERE order_id IS NULL
   OR product_id IS NULL
   OR seller_id IS NULL;

--Payments

SELECT *
FROM clean_order_payments
WHERE payment_value IS NULL;

--Products

SELECT *
FROM clean_products
WHERE product_id IS NULL;


SELECT
    'Customers' AS Table_Name,
    COUNT(*) AS Total_Rows
FROM clean_customers

UNION ALL

SELECT 'Orders', COUNT(*) FROM clean_orders

UNION ALL

SELECT 'Products', COUNT(*) FROM clean_products

UNION ALL

SELECT 'Category Translation',
       COUNT(*)
FROM clean_category_translation;