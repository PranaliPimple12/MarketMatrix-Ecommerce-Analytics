--Table Name
SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';

--Customer Table
SELECT TOP 10 *
FROM raw_customers;

--Orders Table
SELECT TOP 10 *
FROM raw_orders;

--Check Total Rows
SELECT 'Customers' AS Dataset, COUNT(*) AS Total_Rows
FROM raw_customers

UNION ALL

SELECT 'Geolocation', COUNT(*)
FROM raw_geolocation

UNION ALL

SELECT 'Order Items', COUNT(*)
FROM raw_order_items

UNION ALL

SELECT 'Order Payments', COUNT(*)
FROM raw_order_payments

UNION ALL

SELECT 'Order Reviews', COUNT(*)
FROM raw_order_reviews

UNION ALL

SELECT 'Orders', COUNT(*)
FROM raw_orders

UNION ALL

SELECT 'Category Translation', COUNT(*)
FROM raw_category_translation

UNION ALL

SELECT 'Products', COUNT(*)
FROM raw_products

UNION ALL

SELECT 'Sellers', COUNT(*)
FROM raw_sellers;

--Check Column Name Data Type
EXEC sp_help 'raw_customers';

-- Column names.
-- Data types.
-- Column lengths.
-- Whether columns allow NULL values.

EXEC sp_help 'raw_orders';
EXEC sp_help 'raw_order_items';
EXEC sp_help 'raw_order_payments';
EXEC sp_help 'raw_order_reviews';
EXEC sp_help 'raw_products';
EXEC sp_help 'raw_sellers';
EXEC sp_help 'raw_geolocation';
EXEC sp_help 'raw_category_translation';