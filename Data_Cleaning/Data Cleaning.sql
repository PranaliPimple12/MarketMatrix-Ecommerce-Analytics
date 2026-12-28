--Create missing clean tables

--Customers
IF OBJECT_ID('clean_customers', 'U') IS NULL
    SELECT * INTO clean_customers FROM raw_customers;

--Geolocation
IF OBJECT_ID('clean_geolocation', 'U') IS NULL
    SELECT * INTO clean_geolocation FROM raw_geolocation;

--Order Items
IF OBJECT_ID('clean_order_items', 'U') IS NULL
    SELECT * INTO clean_order_items FROM raw_order_items;

--Order Payments
IF OBJECT_ID('clean_order_payments', 'U') IS NULL
    SELECT * INTO clean_order_payments FROM raw_order_payments;

--Order Reviews
IF OBJECT_ID('clean_order_reviews', 'U') IS NULL
    SELECT * INTO clean_order_reviews FROM raw_order_reviews;

--Orders
IF OBJECT_ID('clean_orders', 'U') IS NULL
    SELECT * INTO clean_orders FROM raw_orders;

--Category Translation
IF OBJECT_ID('clean_category_translation', 'U') IS NULL
    SELECT * INTO clean_category_translation
    FROM raw_category_translation;

--Products
IF OBJECT_ID('clean_products', 'U') IS NULL
    SELECT * INTO clean_products FROM raw_products;

--Sellers
IF OBJECT_ID('clean_sellers', 'U') IS NULL
    SELECT * INTO clean_sellers FROM raw_sellers;

--Verify the clean tables
SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
AND TABLE_NAME LIKE 'clean_%';

--Clean customer information

UPDATE clean_customers
SET
    customer_city = LTRIM(RTRIM(customer_city)),
    customer_state = UPPER(LTRIM(RTRIM(customer_state)));

--Check
    SELECT DISTINCT customer_state
FROM clean_customers;

--Clean seller information
UPDATE clean_sellers
SET
    seller_city = LTRIM(RTRIM(seller_city)),
    seller_state = UPPER(LTRIM(RTRIM(seller_state)));
--Clean order status

UPDATE clean_orders
SET order_status = LOWER(LTRIM(RTRIM(order_status)));

--Chekc
SELECT DISTINCT order_status
FROM clean_orders;

--Clean payment types
UPDATE clean_order_payments
SET payment_type = LOWER(LTRIM(RTRIM(payment_type)));

--Check

SELECT DISTINCT payment_type
FROM clean_order_payments;

--Clean review comments

UPDATE clean_order_reviews
SET
    review_comment_title =
        LTRIM(RTRIM(review_comment_title)),

    review_comment_message =
        LTRIM(RTRIM(review_comment_message));

--Clean product information

UPDATE clean_products
SET product_category_name =
    LTRIM(RTRIM(product_category_name));


--Clean category translation
SELECT COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'clean_category_translation';

--Clean geolocation
UPDATE clean_geolocation
SET
    geolocation_city =
        LTRIM(RTRIM(geolocation_city)),

    geolocation_state =
        UPPER(LTRIM(RTRIM(geolocation_state)));