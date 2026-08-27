-- ==========================================================
-- DAILY SALES REPORT - Superstore Project
-- ==========================================================

select * from sales

PRINT '=== 1. SALES OVERVIEW ===';

PRINT '-- Total Sales --';
SELECT SUM(TRY_CAST(Sales AS FLOAT)) AS Total_Sales FROM superstore;

PRINT '-- Rows with corrupted Sales (N/A) --';
SELECT COUNT(*) AS Bad_Sales_Rows FROM superstore WHERE TRY_CAST(Sales AS FLOAT) IS NULL;

PRINT '-- Total Profit --';
SELECT SUM(Profit) AS Total_Profit FROM superstore;

PRINT '-- Average Order Value --';
SELECT AVG(TRY_CAST(Sales AS FLOAT)) AS Avg_Sales FROM superstore;


PRINT '=== 2. CITY / REGION INSIGHTS ===';

PRINT '-- City wise Total Sales --';
SELECT City, SUM(TRY_CAST(Sales AS FLOAT)) AS Total_Sales
FROM superstore
WHERE City IS NOT NULL
GROUP BY City
ORDER BY Total_Sales DESC;

PRINT '-- Region wise Performance --';
SELECT Region, SUM(TRY_CAST(Sales AS FLOAT)) AS Total_Sales, SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY Region
ORDER BY Total_Sales DESC;

PRINT '-- Top 10 States by Sales --';
SELECT TOP 10 State, SUM(TRY_CAST(Sales AS FLOAT)) AS Total_Sales
FROM superstore
GROUP BY State
ORDER BY Total_Sales DESC;

PRINT '-- Cities with Overall Loss --';
SELECT City, SUM(Profit) AS Total_Profit
FROM superstore
WHERE City IS NOT NULL
GROUP BY City
HAVING SUM(Profit) < 0
ORDER BY Total_Profit ASC;


PRINT '=== 3. PRODUCT INSIGHTS ===';

PRINT '-- Top 5 Products by Quantity Sold --';
SELECT TOP 5 ProductName, SUM(Quantity) AS Total_Qty
FROM superstore
GROUP BY ProductName
ORDER BY Total_Qty DESC;

PRINT '-- Category wise Sales --';
SELECT Category, SUM(TRY_CAST(Sales AS FLOAT)) AS Total_Sales
FROM superstore
GROUP BY Category
ORDER BY Total_Sales DESC;

PRINT '-- Sub-Category Profitability --';
SELECT SubCategory, SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY SubCategory
ORDER BY Total_Profit ASC;

PRINT '-- Most Discounted Category --';
SELECT Category, AVG(TRY_CAST(Discount AS FLOAT)) AS Avg_Discount
FROM superstore
GROUP BY Category
ORDER BY Avg_Discount DESC;


PRINT '=== 4. CUSTOMER INSIGHTS ===';

PRINT '-- Top 10 Customers by Spend --';
SELECT TOP 10 CustomerName, SUM(TRY_CAST(Sales AS FLOAT)) AS Total_Spend
FROM superstore
GROUP BY CustomerName
ORDER BY Total_Spend DESC;

PRINT '-- Segment wise Sales --';
SELECT Segment, SUM(TRY_CAST(Sales AS FLOAT)) AS Total_Sales, COUNT(DISTINCT CustomerID) AS Customers
FROM superstore
GROUP BY Segment
ORDER BY Total_Sales DESC;

PRINT '-- Repeat Customers (more than 1 order) --';
SELECT CustomerName, COUNT(DISTINCT OrderID) AS Order_Count
FROM superstore
GROUP BY CustomerName
HAVING COUNT(DISTINCT OrderID) > 1
ORDER BY Order_Count DESC;


PRINT '=== 5. SHIPPING INSIGHTS ===';

PRINT '-- Ship Mode wise Order Count --';
SELECT ShipMode, COUNT(*) AS Orders
FROM superstore
GROUP BY ShipMode
ORDER BY Orders DESC;

PRINT '-- Average Delivery Days --';
SELECT AVG(DATEDIFF(DAY, TRY_CONVERT(DATE, OrderDate, 101), TRY_CONVERT(DATE, ShipDate, 101))) AS Avg_Delivery_Days
FROM superstore;


PRINT '=== 6. DATA QUALITY CHECK ===';

PRINT '-- Summary of Bad / Missing Data --';
SELECT 
    SUM(CASE WHEN TRY_CAST(Sales AS FLOAT) IS NULL THEN 1 ELSE 0 END) AS Bad_Sales,
    SUM(CASE WHEN TRY_CAST(Discount AS FLOAT) IS NULL THEN 1 ELSE 0 END) AS Bad_Discount,
    SUM(CASE WHEN City IS NULL THEN 1 ELSE 0 END) AS Missing_City,
    SUM(CASE WHEN Quantity < 0 THEN 1 ELSE 0 END) AS Negative_Qty
FROM superstore;

PRINT '-- Duplicate Row IDs --';
SELECT RowID, COUNT(*) AS Cnt
FROM superstore
GROUP BY RowID
HAVING COUNT(*) > 1;

PRINT '=== END OF REPORT ===';

