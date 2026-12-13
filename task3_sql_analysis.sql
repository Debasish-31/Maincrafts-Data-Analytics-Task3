-- ==========================================================
-- MAINCRAFTS TECHNOLOGY - DATA ANALYTICS INTERNSHIP (TASK 3)
-- Part A: Advanced SQL Analysis (Subqueries, CASE, HAVING)
-- ==========================================================

-- Step 1: Monthly Performance Analysis (Year & Month)
SELECT
    STRFTIME('%Y', Order_Date) AS Year,
    STRFTIME('%m', Order_Date) AS Month,
    ROUND(SUM(Sales), 2) AS Monthly_Sales,
    ROUND(SUM(Profit), 2) AS Monthly_Profit
FROM orders_
GROUP BY Year, Month
ORDER BY Year, Month;

-- Step 2: Month-over-Month Growth Rate (Self-Joined Subquery)
SELECT
    t1.Month,
    ROUND(t1.Monthly_Sales, 2) AS Monthly_Sales,
    ROUND((t1.Monthly_Sales - t2.Monthly_Sales) / t2.Monthly_Sales * 100, 2) AS Growth_Percentage
FROM (
    SELECT STRFTIME('%m', Order_Date) AS Month, SUM(Sales) AS Monthly_Sales
    FROM orders_
    GROUP BY Month
) t1
JOIN (
    SELECT STRFTIME('%m', Order_Date) AS Month, SUM(Sales) AS Monthly_Sales
    FROM orders_
    GROUP BY Month
) t2
    ON CAST(t1.Month AS INTEGER) = CAST(t2.Month AS INTEGER) + 1
ORDER BY t1.Month;

-- Step 3: Business Classification Using CASE
SELECT
    Order_ID,
    ROUND(Sales, 2) AS Sales,
    CASE
        WHEN Sales > 1000 THEN 'High Value'
        WHEN Sales BETWEEN 500 AND 1000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS Order_Type
FROM orders_
LIMIT 25;

-- Step 3b: Summary Count & Revenue by Order_Type
SELECT
    CASE
        WHEN Sales > 1000 THEN 'High Value'
        WHEN Sales BETWEEN 500 AND 1000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS Order_Type,
    COUNT(*) AS Line_Item_Count,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM orders_
GROUP BY Order_Type
ORDER BY Total_Sales DESC;

-- Step 4: Identify Underperforming Regions Using HAVING
-- Brief threshold (< 10000 returns 0 rows because all regions exceed $30K profit)
SELECT
    c.Region,
    ROUND(SUM(o.Profit), 2) AS Total_Profit
FROM orders_ o
INNER JOIN Customers_ c
    ON o.Customer_ID = c.Customer_ID
GROUP BY c.Region
HAVING Total_Profit < 10000;

-- Adjusted threshold (< 50000) to isolate the lowest-profit region (South)
SELECT
    c.Region,
    ROUND(SUM(o.Profit), 2) AS Total_Profit
FROM orders_ o
INNER JOIN Customers_ c
    ON o.Customer_ID = c.Customer_ID
GROUP BY c.Region
HAVING Total_Profit < 50000;