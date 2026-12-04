/*
Project: Olist Brazilian E-Commerce SQL Analysis
Database: Microsoft SQL Server
Database name used locally: project

Run this script after importing the Olist CSV files into the tables listed below.
Revenue is defined as SUM(order_items.price); freight is excluded.
For sales and seller revenue, only delivered orders are included.
*/

USE project;
GO

/* =========================================================
   1. ORDER ANALYSIS
   ========================================================= */

-- Q01. How many total orders are present in the dataset?
SELECT COUNT(*) AS Total_Orders
FROM olist_orders_dataset;

-- Q02. How many orders are delivered, canceled, shipped, and unavailable?
SELECT order_status, COUNT(*) AS Total_Orders
FROM olist_orders_dataset
GROUP BY order_status
ORDER BY Total_Orders DESC;

-- Q03. What is the total revenue generated from delivered orders?
SELECT SUM(oi.price) AS Delivered_Order_Item_Revenue
FROM olist_order_items_dataset AS oi
INNER JOIN olist_orders_dataset AS o ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered';

-- Q04. What is the average order value (AOV) for delivered orders?
-- AOV = delivered order-item revenue / delivered orders. Freight is excluded.
SELECT SUM(oi.price) / NULLIF(COUNT(DISTINCT o.order_id), 0) AS Average_Order_Value
FROM olist_orders_dataset AS o
INNER JOIN olist_order_items_dataset AS oi ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered';

-- Q05. How many orders were placed each year?
SELECT YEAR(order_purchase_timestamp) AS Order_Year, COUNT(*) AS Total_Orders
FROM olist_orders_dataset
GROUP BY YEAR(order_purchase_timestamp)
ORDER BY Order_Year;

-- Q06. Which month generated the highest delivered-order revenue?
SELECT TOP 1
    YEAR(o.order_purchase_timestamp) AS Order_Year,
    MONTH(o.order_purchase_timestamp) AS Order_Month_Number,
    DATENAME(MONTH, o.order_purchase_timestamp) AS Order_Month,
    SUM(oi.price) AS Total_Revenue
FROM olist_orders_dataset AS o
INNER JOIN olist_order_items_dataset AS oi ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY YEAR(o.order_purchase_timestamp), MONTH(o.order_purchase_timestamp), DATENAME(MONTH, o.order_purchase_timestamp)
ORDER BY Total_Revenue DESC;

-- Q07. What are the top 10 highest-revenue months?
SELECT TOP 10
    YEAR(o.order_purchase_timestamp) AS Order_Year,
    MONTH(o.order_purchase_timestamp) AS Order_Month_Number,
    DATENAME(MONTH, o.order_purchase_timestamp) AS Order_Month,
    SUM(oi.price) AS Total_Revenue
FROM olist_orders_dataset AS o
INNER JOIN olist_order_items_dataset AS oi ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY YEAR(o.order_purchase_timestamp), MONTH(o.order_purchase_timestamp), DATENAME(MONTH, o.order_purchase_timestamp)
ORDER BY Total_Revenue DESC;

-- Q08. What percentage of orders were successfully delivered?
SELECT COUNT(CASE WHEN order_status = 'delivered' THEN 1 END) * 100.0 / NULLIF(COUNT(*), 0) AS Delivered_Order_Percentage
FROM olist_orders_dataset;

/* =========================================================
   2. CUSTOMER ANALYSIS
   ========================================================= */

-- Q09. How many unique customers are there?
SELECT COUNT(DISTINCT customer_unique_id) AS Unique_Customers
FROM olist_customers_dataset;

-- Q10. Which 10 cities have the most unique customers?
SELECT TOP 10
    customer_city,
    COUNT(DISTINCT customer_unique_id) AS Unique_Customers
FROM olist_customers_dataset
GROUP BY customer_city
ORDER BY Unique_Customers DESC, customer_city;

-- Q11. Which states have the most delivered orders?
SELECT c.customer_state, COUNT(DISTINCT o.order_id) AS Delivered_Orders
FROM olist_customers_dataset AS c
INNER JOIN olist_orders_dataset AS o ON c.customer_id = o.customer_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_state
ORDER BY Delivered_Orders DESC;

-- Q12. How many customers placed more than one order?
WITH CustomerOrders AS
(
    SELECT c.customer_unique_id, COUNT(DISTINCT o.order_id) AS Total_Orders
    FROM olist_customers_dataset AS c
    INNER JOIN olist_orders_dataset AS o ON c.customer_id = o.customer_id
    GROUP BY c.customer_unique_id
)
SELECT COUNT(*) AS Customers_With_Multiple_Orders
FROM CustomerOrders
WHERE Total_Orders > 1;

-- Q13. What is the average number of orders per unique customer?
WITH CustomerOrders AS
(
    SELECT c.customer_unique_id, COUNT(DISTINCT o.order_id) AS Total_Orders
    FROM olist_customers_dataset AS c
    INNER JOIN olist_orders_dataset AS o ON c.customer_id = o.customer_id
    GROUP BY c.customer_unique_id
)
SELECT AVG(CAST(Total_Orders AS DECIMAL(10, 2))) AS Avg_Orders_Per_Customer
FROM CustomerOrders;

/* =========================================================
   3. PRODUCT ANALYSIS
   ========================================================= */

-- Q14. Which 10 product categories generate the highest delivered-order revenue?
SELECT TOP 10 p.product_category_name, SUM(oi.price) AS Total_Revenue
FROM olist_order_items_dataset AS oi
INNER JOIN olist_orders_dataset AS o ON oi.order_id = o.order_id
INNER JOIN olist_products_dataset AS p ON oi.product_id = p.product_id
WHERE o.order_status = 'delivered'
GROUP BY p.product_category_name
ORDER BY Total_Revenue DESC;

-- Q15. Which product categories have the highest average item price?
SELECT TOP 10 p.product_category_name, AVG(oi.price) AS Average_Item_Price
FROM olist_order_items_dataset AS oi
INNER JOIN olist_products_dataset AS p ON oi.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY Average_Item_Price DESC;

-- Q16. Which categories generated more than R$100,000 in delivered-order revenue?
SELECT p.product_category_name, SUM(oi.price) AS Total_Revenue
FROM olist_order_items_dataset AS oi
INNER JOIN olist_orders_dataset AS o ON oi.order_id = o.order_id
INNER JOIN olist_products_dataset AS p ON oi.product_id = p.product_id
WHERE o.order_status = 'delivered'
GROUP BY p.product_category_name
HAVING SUM(oi.price) > 100000
ORDER BY Total_Revenue DESC;

-- Q17. Which products have never appeared in an order item?
SELECT p.product_id
FROM olist_products_dataset AS p
LEFT JOIN olist_order_items_dataset AS oi ON p.product_id = oi.product_id
WHERE oi.product_id IS NULL;

/* =========================================================
   4. SELLER ANALYSIS
   ========================================================= */

-- Q18. Who are the top 10 sellers by delivered-order item revenue?
SELECT TOP 10 oi.seller_id, SUM(oi.price) AS Delivered_Revenue
FROM olist_order_items_dataset AS oi
INNER JOIN olist_orders_dataset AS o ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY oi.seller_id
ORDER BY Delivered_Revenue DESC;

-- Q19. Which sellers have the highest number of delivered orders?
SELECT oi.seller_id, COUNT(DISTINCT oi.order_id) AS Delivered_Order_Count
FROM olist_order_items_dataset AS oi
INNER JOIN olist_orders_dataset AS o ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY oi.seller_id
ORDER BY Delivered_Order_Count DESC;

/* =========================================================
   5. DELIVERY ANALYSIS
   ========================================================= */

-- Q20. What is the average delivery time in days?
SELECT AVG(CAST(DATEDIFF(DAY, order_purchase_timestamp, order_delivered_customer_date) AS DECIMAL(10, 2))) AS Average_Delivery_Time_Days
FROM olist_orders_dataset
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL;

-- Q21. How many delivered orders arrived later than the estimated date?
SELECT COUNT(*) AS Late_Delivered_Orders
FROM olist_orders_dataset
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
  AND order_estimated_delivery_date IS NOT NULL
  AND order_delivered_customer_date > order_estimated_delivery_date;

-- Q22. Which states have the highest average delivery time?
SELECT
    c.customer_state,
    AVG(CAST(DATEDIFF(DAY, o.order_purchase_timestamp, o.order_delivered_customer_date) AS DECIMAL(10, 2))) AS Average_Delivery_Time_Days
FROM olist_customers_dataset AS c
INNER JOIN olist_orders_dataset AS o ON c.customer_id = o.customer_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
GROUP BY c.customer_state
ORDER BY Average_Delivery_Time_Days DESC;

/* =========================================================
   6. PAYMENT ANALYSIS
   ========================================================= */

-- Q23. Which payment methods are used by the highest number of orders?
-- An order can use more than one payment type and may appear under multiple types.
SELECT payment_type, COUNT(DISTINCT order_id) AS Orders_Using_Payment_Type
FROM olist_order_payments_dataset
GROUP BY payment_type
ORDER BY Orders_Using_Payment_Type DESC;

-- Q24. What is the average payment value for each payment method?
SELECT payment_type, AVG(payment_value) AS Average_Payment_Value
FROM olist_order_payments_dataset
GROUP BY payment_type
ORDER BY Average_Payment_Value DESC;

/* =========================================================
   7. REVIEW ANALYSIS
   ========================================================= */

-- Q25. What percentage of reviews have a score of 1 or 2?
SELECT COUNT(CASE WHEN review_score IN (1, 2) THEN 1 END) * 100.0 / NULLIF(COUNT(*), 0) AS Low_Review_Percentage
FROM olist_order_reviews_dataset;

-- Q26. What is the average review score for each product category?
-- Each order-category combination is counted once to avoid repeating a review
-- when an order contains multiple items from the same category.
WITH OrderCategoryReviews AS
(
    SELECT DISTINCT oi.order_id, p.product_category_name, r.review_score
    FROM olist_order_reviews_dataset AS r
    INNER JOIN olist_order_items_dataset AS oi ON r.order_id = oi.order_id
    INNER JOIN olist_products_dataset AS p ON oi.product_id = p.product_id
)
SELECT product_category_name, AVG(CAST(review_score AS DECIMAL(10, 2))) AS Average_Review_Score
FROM OrderCategoryReviews
GROUP BY product_category_name
ORDER BY Average_Review_Score DESC;

-- Q27. Do late deliveries receive lower review scores than on-time deliveries?
WITH DeliveryReviewStatus AS
(
    SELECT
        r.review_score,
        CASE WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date THEN 'Late'
             ELSE 'On Time'
        END AS Delivery_Status
    FROM olist_orders_dataset AS o
    INNER JOIN olist_order_reviews_dataset AS r ON o.order_id = r.order_id
    WHERE o.order_status = 'delivered'
      AND o.order_delivered_customer_date IS NOT NULL
      AND o.order_estimated_delivery_date IS NOT NULL
)
SELECT
    Delivery_Status,
    COUNT(*) AS Reviewed_Orders,
    AVG(CAST(review_score AS DECIMAL(10, 2))) AS Average_Review_Score
FROM DeliveryReviewStatus
GROUP BY Delivery_Status
ORDER BY Delivery_Status;

/* =========================================================
   8. ADDITIONAL PROJECT KPIs
   Kept separately from the 27 numbered business questions.
   ========================================================= */

-- KPI 1. Overall delivered-order item revenue.
SELECT SUM(oi.price) AS Delivered_Order_Item_Revenue
FROM olist_order_items_dataset AS oi
INNER JOIN olist_orders_dataset AS o ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered';

-- KPI 2. Overall average review score.
SELECT AVG(CAST(review_score AS DECIMAL(10, 2))) AS Overall_Average_Review_Score
FROM olist_order_reviews_dataset;
