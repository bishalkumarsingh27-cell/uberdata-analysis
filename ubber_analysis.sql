SELECT * FROM orders_raw;
SELECT city,area FROM orders_raw;
SELECT COUNT(*) AS delivered_orders FROM orders_raw
WHERE order_status = 'delivered';
SELECT area,item_name,customer_rating FROM orders_raw
WHERE gross_value_inr >=2100;
SELECT COUNT(DISTINCT customer_id) AS unique_customers FROM orders_raw;
SELECT SUM(platform_revenue_inr) FROM orders_raw;
SELECT
    Weekend,
    COUNT(*) AS Total_Orders
FROM orders_raw
GROUP BY Weekend;
-- Compare weekday vs weekend business performance
SELECT
    CASE
        WHEN Weekend = 'Yes' THEN 'Weekend'
        WHEN Weekend = 'No' THEN 'Weekday'
    END AS Day_Type,

    COUNT(*) AS Total_Orders,

    ROUND(SUM(Final_Order_Value_INR), 2) AS Total_Order_Value,

    ROUND(SUM(Platform_Revenue_INR), 2) AS Platform_Revenue,

    ROUND(AVG(Final_Order_Value_INR), 2) AS Average_Order_Value,

    ROUND(AVG(Customer_Rating), 2) AS Average_Rating

FROM orders_raw

GROUP BY Weekend
ORDER BY Weekend;
