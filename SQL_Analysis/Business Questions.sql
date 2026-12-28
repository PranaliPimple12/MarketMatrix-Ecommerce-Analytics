--Which sellers generate the highest sales?

SELECT TOP 10 s.seller_id, s.seller_city,
    SUM(oi.price) AS Total_Sales

FROM sellers s
JOIN order_items oi ON s.seller_id = oi.seller_id
JOIN orders o ON oi.order_id = o.order_id

WHERE o.order_status = 'Delivered'
GROUP BY s.seller_id, s.seller_city
ORDER BY Total_Sales DESC;

--Which payment methods are most popular?

SELECT
    payment_type,
    COUNT(*) AS Total_Payments,
    SUM(payment_value) AS Total_Payment_Value

FROM order_payments
GROUP BY payment_type
ORDER BY Total_Payments DESC;


--What is the average order value?

SELECT
    COUNT(DISTINCT o.order_id) AS Total_Orders,
    SUM(oi.price) AS Total_Sales,
    AVG(OrderSales.Order_Value) AS Average_Order_Value

FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN
(
    SELECT order_id,
        SUM(price) AS Order_Value
    FROM order_items
    GROUP BY order_id
) AS OrderSales ON o.order_id = OrderSales.order_id
WHERE o.order_status = 'Delivered';


--What are the highest-rated product categories?

SELECT p.product_category_name,
    AVG(CAST(r.review_score AS DECIMAL(10,2))) AS Average_Review_Score,
    COUNT(*) AS Total_Reviews
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
JOIN order_reviews r ON oi.order_id = r.order_id
GROUP BY p.product_category_name
ORDER BY Average_Review_Score DESC;


--How do sales and order volumes change over time?

SELECT
    YEAR(o.order_purchase_timestamp) AS Sales_Year,
    MONTH(o.order_purchase_timestamp) AS Sales_Month,
    COUNT(DISTINCT o.order_id) AS Total_Orders,
    SUM(oi.price) AS Total_Sales
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'Delivered'
GROUP BY
    YEAR(o.order_purchase_timestamp),
    MONTH(o.order_purchase_timestamp)
ORDER BY
    Sales_Year, Sales_Month;


--Which product categories and geographic areas contribute most to sales?

SELECT
    p.product_category_name, c.customer_state,
    SUM(oi.price) AS Total_Sales
FROM order_items oi
JOIN orders o
    ON oi.order_id = o.order_id
JOIN products p
    ON oi.product_id = p.product_id
JOIN customers c
    ON o.customer_id = c.customer_id

WHERE o.order_status = 'Delivered'
GROUP BY p.product_category_name, c.customer_state
ORDER BY Total_Sales DESC;


--How many customers make repeat purchases?

SELECT
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Order_Count > 1 THEN 1 ELSE 0 END) AS Repeat_Customers,
    SUM(CASE WHEN Order_Count = 1 THEN 1 ELSE 0 END) AS One_Time_Customers
FROM(
    SELECT c.customer_unique_id, COUNT(DISTINCT o.order_id) AS Order_Count
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    GROUP BY c.customer_unique_id
) AS CustomerOrders;


--What is the relationship between order delivery and customer review scores?

SELECT
    o.order_status, r.review_score,
    COUNT(*) AS Total_Reviews
FROM orders o
JOIN order_reviews r ON o.order_id = r.order_id
GROUP BY o.order_status, r.review_score
ORDER BY o.order_status, r.review_score;


--How do actual delivery dates compare with estimated delivery dates?

SELECT CASE WHEN order_delivered_customer_date <= order_estimated_delivery_date
            THEN 'On Time'
        ELSE 'Late'
    END AS Delivery_Status,
    COUNT(*) AS Total_Orders
FROM orders
WHERE order_status = 'Delivered'
AND order_delivered_customer_date IS NOT NULL
AND order_estimated_delivery_date IS NOT NULL
GROUP BY
    CASE
        WHEN order_delivered_customer_date <= order_estimated_delivery_date
            THEN 'On Time'
        ELSE 'Late'
    END;