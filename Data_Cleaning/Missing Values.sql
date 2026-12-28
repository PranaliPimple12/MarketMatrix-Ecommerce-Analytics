--Check missing values in customers
SELECT
    COUNT(*) AS Total_Rows,

    SUM(CASE WHEN customer_id IS NULL THEN 1
        ELSE 0
    END) AS Missing_Customer_ID,

    SUM(CASE WHEN customer_city IS NULL THEN 1
        ELSE 0
    END) AS Missing_City,

    SUM(CASE WHEN customer_state IS NULL THEN 1
        ELSE 0
    END) AS Missing_State

FROM raw_customers;

--Check missing values in Geolocation Table

SELECT
    SUM(CASE WHEN geolocation_zip_code_prefix IS NULL
        THEN 1 ELSE 0 END) AS Missing_Zip,

    SUM(CASE WHEN geolocation_lat IS NULL
        THEN 1 ELSE 0 END) AS Missing_Latitude,

    SUM(CASE WHEN geolocation_lng IS NULL
        THEN 1 ELSE 0 END) AS Missing_Longitude

FROM raw_geolocation;

--Check missing values in Order Items

SELECT
    SUM(CASE WHEN order_id IS NULL
        THEN 1 ELSE 0 END) AS Missing_Order_ID,

    SUM(CASE WHEN product_id IS NULL
        THEN 1 ELSE 0 END) AS Missing_Product_ID,

    SUM(CASE WHEN seller_id IS NULL
        THEN 1 ELSE 0 END) AS Missing_Seller_ID,

    SUM(CASE WHEN price IS NULL
        THEN 1 ELSE 0 END) AS Missing_Price

FROM raw_order_items;

--Check missing values in Order Payments

SELECT
    SUM(CASE WHEN order_id IS NULL
        THEN 1 ELSE 0 END) AS Missing_Order_ID,

    SUM(CASE WHEN payment_type IS NULL
        THEN 1 ELSE 0 END) AS Missing_Payment_Type,

    SUM(CASE WHEN payment_value IS NULL
        THEN 1 ELSE 0 END) AS Missing_Payment_Value

FROM raw_order_payments;

--Check missing values in Order Reviews

SELECT
    SUM(CASE WHEN review_id IS NULL
        THEN 1 ELSE 0 END) AS Missing_Review_ID,

    SUM(CASE WHEN review_score IS NULL
        THEN 1 ELSE 0 END) AS Missing_Review_Score,

    SUM(CASE WHEN review_comment_message IS NULL
        THEN 1 ELSE 0 END) AS Missing_Review_Comment

FROM raw_order_reviews;

--Check missing values in Orders

SELECT
    COUNT(*) AS Total_Rows,

    SUM(CASE WHEN order_id IS NULL
        THEN 1 ELSE 0 END) AS Missing_Order_ID,

    SUM(CASE WHEN customer_id IS NULL
        THEN 1 ELSE 0 END) AS Missing_Customer_ID,

    SUM(CASE WHEN order_status IS NULL
        THEN 1 ELSE 0 END) AS Missing_Order_Status,

    SUM(CASE WHEN order_delivered_customer_date IS NULL
        THEN 1 ELSE 0 END) AS Missing_Delivery_Date

FROM raw_orders;

--Check missing values in Products

SELECT
    SUM(CASE WHEN product_id IS NULL
        THEN 1 ELSE 0 END) AS Missing_Product_ID,

    SUM(CASE WHEN product_category_name IS NULL
        THEN 1 ELSE 0 END) AS Missing_Category,

    SUM(CASE WHEN product_weight_g IS NULL
        THEN 1 ELSE 0 END) AS Missing_Weight

FROM raw_products;

--Check missing values in Sellers

SELECT
    SUM(CASE WHEN seller_id IS NULL
        THEN 1 ELSE 0 END) AS Missing_Seller_ID,

    SUM(CASE WHEN seller_city IS NULL
        THEN 1 ELSE 0 END) AS Missing_City,

    SUM(CASE WHEN seller_state IS NULL
        THEN 1 ELSE 0 END) AS Missing_State

FROM raw_sellers;