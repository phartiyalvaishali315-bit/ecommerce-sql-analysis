-- E-commerce SQL Analysis
-- Dataset: Superstore Sales (50 records)
-- Tool: SQLite

-- Query 1: Total Revenue & Orders
SELECT 
  COUNT(RowID) AS total_orders,
  ROUND(SUM(Sales), 2) AS total_revenue
FROM superstore;

-- Query 2: Category wise Sales
SELECT 
  Category,
  ROUND(SUM(Sales), 2) AS revenue
FROM superstore
GROUP BY Category
ORDER BY revenue DESC;

-- Query 3: Region wise Profit
SELECT 
  Region,
  ROUND(SUM(Profit), 2) AS total_profit
FROM superstore
GROUP BY Region
ORDER BY total_profit DESC;

-- Query 4: Segment wise Sales
SELECT 
  Segment,
  ROUND(SUM(Sales), 2) AS total_sales
FROM superstore
GROUP BY Segment
ORDER BY total_sales DESC;

-- Query 5: Top 5 Products by Sales
SELECT 
  ProductName,
  ROUND(SUM(Sales), 2) AS total_sales
FROM superstore
GROUP BY ProductName
ORDER BY total_sales DESC
LIMIT 5;

-- Query 6: Ship Mode Analysis
SELECT 
  ShipMode,
  COUNT(*) AS total_orders,
  ROUND(SUM(Sales), 2) AS total_sales
FROM superstore
GROUP BY ShipMode
ORDER BY total_orders DESC;

-- Query 7: High Profit Orders
SELECT 
  OrderID,
  CustomerName,
  ProductName,
  ROUND(Sales, 2) AS sales,
  ROUND(Profit, 2) AS profit
FROM superstore
WHERE Profit > 500
ORDER BY profit DESC;

-- Query 8: Discount Impact on Profit
SELECT 
  CASE 
    WHEN Discount = 0 THEN 'No Discount'
    WHEN Discount <= 0.2 THEN 'Low Discount'
    ELSE 'High Discount'
  END AS discount_type,
  ROUND(AVG(Profit), 2) AS avg_profit
FROM superstore
GROUP BY discount_type;

-- Query 9: State wise Sales
SELECT 
  State,
  ROUND(SUM(Sales), 2) AS total_sales
FROM superstore
GROUP BY State
ORDER BY total_sales DESC
LIMIT 5;

-- Query 10: Monthly Revenue
SELECT 
  SUBSTR(OrderDate, 1, 7) AS month,
  ROUND(SUM(Sales), 2) AS monthly_revenue
FROM superstore
GROUP BY month
ORDER BY month;