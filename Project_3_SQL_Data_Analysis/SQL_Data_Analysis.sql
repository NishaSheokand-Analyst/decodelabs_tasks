-- =====================================================
--  SQL Data Analysis
-- =====================================================
-- =====================================================
-- Objective:
-- Analyze the e-commerce dataset using SQL to extract
-- meaningful business insights.
-- =====================================================

-- =====================================================
--  View Complete Dataset
-- =====================================================
SELECT *
FROM ecommerce_orders;
-- =====================================================
--  Count Total Orders
-- =====================================================

SELECT OrderID,
       Product,
       Quantity,
       TotalPrice
FROM ecommerce_orders;
SELECT COUNT(*) AS Total_Orders
FROM ecommerce_orders;
-- =====================================================
-- Calculate Total Revenue
-- =====================================================

SELECT SUM(TotalPrice) AS Total_Revenue
FROM ecommerce_orders;
-- =====================================================
--  Calculate Average Order Value
-- =====================================================

SELECT AVG(TotalPrice) AS Average_Order_Value
FROM ecommerce_orders;
-- =====================================================
-- Find Highest and Lowest Order Value
-- =====================================================

SELECT MAX(TotalPrice) AS Highest_Order
FROM ecommerce_orders;
SELECT MIN(TotalPrice) AS Lowest_Order
FROM ecommerce_orders;
SELECT MAX(Quantity) AS Highest_Quantity
FROM ecommerce_orders;
-- =====================================================
-- Product Analysis
-- =====================================================

SELECT Product,
       SUM(TotalPrice) AS Revenue
FROM ecommerce_orders
GROUP BY Product
ORDER BY Revenue DESC;
SELECT Product,
       COUNT(*) AS Orders
FROM ecommerce_orders
GROUP BY Product
ORDER BY Orders DESC;
-- =====================================================
-- Payment Method Analysis
-- =====================================================

SELECT PaymentMethod,
       COUNT(*) AS Total_Orders
FROM ecommerce_orders
GROUP BY PaymentMethod;
SELECT OrderStatus,
       COUNT(*) AS Total
FROM ecommerce_orders
-- =====================================================
-- Order Status Analysis
-- =====================================================

GROUP BY OrderStatus;
SELECT *
FROM ecommerce_orders
WHERE TotalPrice > 1000;
SELECT *
FROM ecommerce_orders
WHERE TotalPrice BETWEEN 500 AND 1500;
SELECT *
FROM ecommerce_orders
WHERE PaymentMethod='Credit Card';
SELECT *
FROM ecommerce_orders
WHERE Product LIKE 'S%';
SELECT *
FROM ecommerce_orders
ORDER BY TotalPrice DESC
LIMIT 10;
SELECT *
FROM ecommerce_orders
ORDER BY TotalPrice
LIMIT 10;
SELECT CustomerID,
       SUM(TotalPrice) AS TotalSpent
FROM ecommerce_orders
GROUP BY CustomerID
ORDER BY TotalSpent DESC;
SELECT Product,
       AVG(UnitPrice) AS AveragePrice
FROM ecommerce_orders
GROUP BY Product;
SELECT Product,
       SUM(Quantity) AS QuantitySold
FROM ecommerce_orders
GROUP BY Product
ORDER BY QuantitySold DESC;
SELECT MONTH(Date) AS Month,
       SUM(TotalPrice) AS Revenue
FROM ecommerce_orders
GROUP BY MONTH(Date)
ORDER BY Month;
SELECT YEAR(Date) AS Year,
       SUM(TotalPrice) AS Revenue
FROM ecommerce_orders
GROUP BY YEAR(Date);
SELECT *
FROM ecommerce_orders
WHERE CouponCode IS NULL;
SELECT ReferralSource,
       COUNT(*) AS Total
FROM ecommerce_orders
GROUP BY ReferralSource
ORDER BY Total DESC;
SELECT CustomerID,
       SUM(TotalPrice) AS Spending
FROM ecommerce_orders
GROUP BY CustomerID
ORDER BY Spending DESC
LIMIT 5;
SELECT PaymentMethod,
       SUM(TotalPrice) AS Revenue
FROM ecommerce_orders
GROUP BY PaymentMethod;
SELECT OrderStatus,
       SUM(TotalPrice) AS Revenue
FROM ecommerce_orders
GROUP BY OrderStatus;
SELECT Product,
       COUNT(*) AS Orders
FROM ecommerce_orders
GROUP BY Product
HAVING COUNT(*) > 50;

-- =====================================================
-- Conclusion
-- =====================================================

-- SQL queries were used to analyze the e-commerce dataset.
-- Business insights such as total revenue, customer spending,
-- product performance, and payment methods were identified successfully.