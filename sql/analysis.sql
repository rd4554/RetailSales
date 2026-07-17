-- ==========================================================
-- Retail Sales Analysis using MySQL
-- Dataset: Superstore (9994 Records)
-- ==========================================================

USE retail_db;

-- ==========================================================
-- SECTION 1: BUSINESS OVERVIEW
-- ==========================================================

-- 1. Total Sales
SELECT ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore;

-- 2. Total Profit
SELECT ROUND(SUM(Profit),2) AS Total_Profit
FROM superstore;

-- 3. Total Orders
SELECT COUNT(DISTINCT Order_ID) AS Total_Orders
FROM superstore;

-- 4. Total Customers
SELECT COUNT(DISTINCT Customer_ID) AS Total_Customers
FROM superstore;

-- 5. Average Order Value
SELECT ROUND(SUM(Sales)/COUNT(DISTINCT Order_ID),2) AS Average_Order_Value
FROM superstore;

-- ==========================================================
-- SECTION 2: SALES ANALYSIS
-- ==========================================================

-- 6. Sales by Category
SELECT Category,
       ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore
GROUP BY Category
ORDER BY Total_Sales DESC;

-- 7. Sales by Sub-Category
SELECT Sub_Category,
       ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore
GROUP BY Sub_Category
ORDER BY Total_Sales DESC;

-- 8. Top 10 Products by Sales
SELECT Product_Name,
       ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore
GROUP BY Product_Name
ORDER BY Total_Sales DESC
LIMIT 10;

-- 9. Top 10 Products by Profit
SELECT Product_Name,
       ROUND(SUM(Profit),2) AS Total_Profit
FROM superstore
GROUP BY Product_Name
ORDER BY Total_Profit DESC
LIMIT 10;

-- 10. Top 10 Customers by Sales
SELECT Customer_Name,
       ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore
GROUP BY Customer_Name
ORDER BY Total_Sales DESC
LIMIT 10;

-- 11. Sales by Region
SELECT Region,
       ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore
GROUP BY Region
ORDER BY Total_Sales DESC;

-- 12. Sales by State
SELECT State,
       ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore
GROUP BY State
ORDER BY Total_Sales DESC;

-- 13. Monthly Sales Trend
SELECT Year,
       Month,
       ROUND(SUM(Sales),2) AS Monthly_Sales
FROM superstore
GROUP BY Year, Month, Month_Number
ORDER BY Year, Month_Number;

-- ==========================================================
-- SECTION 3: PROFIT ANALYSIS
-- ==========================================================

-- 14. Most Profitable States
SELECT State,
       ROUND(SUM(Profit),2) AS Total_Profit
FROM superstore
GROUP BY State
ORDER BY Total_Profit DESC;

-- 15. Least Profitable States
SELECT State,
       ROUND(SUM(Profit),2) AS Total_Profit
FROM superstore
GROUP BY State
ORDER BY Total_Profit ASC;

-- 16. Loss Making Products
SELECT Product_Name,
       ROUND(SUM(Profit),2) AS Total_Profit
FROM superstore
GROUP BY Product_Name
HAVING SUM(Profit) < 0
ORDER BY Total_Profit;

-- 17. Average Discount by Category
SELECT Category,
       ROUND(AVG(Discount),2) AS Avg_Discount
FROM superstore
GROUP BY Category;

-- 18. Categories with Profit Greater than 50000
SELECT Category,
       ROUND(SUM(Profit),2) AS Total_Profit
FROM superstore
GROUP BY Category
HAVING SUM(Profit) > 50000;

-- ==========================================================
-- SECTION 4: CASE STATEMENTS
-- ==========================================================

-- 19. Profit Status
SELECT Product_Name,
       Profit,
       CASE
           WHEN Profit > 100 THEN 'High Profit'
           WHEN Profit > 0 THEN 'Profit'
           ELSE 'Loss'
       END AS Profit_Status
FROM superstore;

-- 20. Discount Category
SELECT Discount,
       CASE
           WHEN Discount = 0 THEN 'No Discount'
           WHEN Discount <= 0.20 THEN 'Low Discount'
           ELSE 'High Discount'
       END AS Discount_Level
FROM superstore;

-- ==========================================================
-- SECTION 5: WINDOW FUNCTIONS
-- ==========================================================

-- 21. Rank Products by Sales
SELECT Product_Name,
       SUM(Sales) AS Total_Sales,
       RANK() OVER(ORDER BY SUM(Sales) DESC) AS Sales_Rank
FROM superstore
GROUP BY Product_Name;

-- 22. Dense Rank Products by Sales
SELECT Product_Name,
       SUM(Sales) AS Total_Sales,
       DENSE_RANK() OVER(ORDER BY SUM(Sales) DESC) AS Dense_Rank
FROM superstore
GROUP BY Product_Name;

-- 23. Row Number by Sales
SELECT Customer_Name,
       Sales,
       ROW_NUMBER() OVER(ORDER BY Sales DESC) AS Row_Num
FROM superstore;

-- ==========================================================
-- SECTION 6: COMMON TABLE EXPRESSIONS (CTE)
-- ==========================================================

-- 24. Top 10 Customers
WITH CustomerSales AS
(
    SELECT Customer_Name,
           SUM(Sales) AS TotalSales
    FROM superstore
    GROUP BY Customer_Name
)
SELECT *
FROM CustomerSales
ORDER BY TotalSales DESC
LIMIT 10;

-- 25. Customers Spending More Than Average
WITH CustomerSales AS
(
    SELECT Customer_Name,
           SUM(Sales) AS TotalSales
    FROM superstore
    GROUP BY Customer_Name
)
SELECT *
FROM CustomerSales
WHERE TotalSales >
(
    SELECT AVG(TotalSales)
    FROM CustomerSales
);

-- ==========================================================
-- SECTION 7: RUNNING TOTAL
-- ==========================================================

SELECT Year,
       Month,
       SUM(Sales) AS MonthlySales,
       SUM(SUM(Sales))
       OVER(ORDER BY Year, Month_Number) AS Running_Total
FROM superstore
GROUP BY Year, Month, Month_Number;

-- ==========================================================
-- SECTION 8: PERCENTAGE CONTRIBUTION
-- ==========================================================

SELECT Category,
       ROUND(SUM(Sales),2) AS Sales,
       ROUND(
            SUM(Sales) * 100 /
            (SELECT SUM(Sales) FROM superstore),
            2
       ) AS Percentage_Contribution
FROM superstore
GROUP BY Category;

-- ==========================================================
-- SECTION 9: TOP PRODUCT IN EACH CATEGORY
-- ==========================================================

WITH RankedProducts AS
(
    SELECT Category,
           Product_Name,
           SUM(Sales) AS TotalSales,
           RANK() OVER(
               PARTITION BY Category
               ORDER BY SUM(Sales) DESC
           ) AS rnk
    FROM superstore
    GROUP BY Category, Product_Name
)
SELECT *
FROM RankedProducts
WHERE rnk = 1;