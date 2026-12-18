--Query 1: Overall Sales, Profit, and Profit Margin
SELECT 
    COUNT(DISTINCT Order_id) AS total_orders,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND((SUM(Profit) / SUM(Sales)) * 100, 2) AS profit_margin_pct
FROM orders;

--Query 2: Profit Margin by Discount Tier
SELECT 
    CASE 
        WHEN Discount = 0 THEN '0% (No Discount)'
        WHEN Discount <= 0.20 THEN '1% - 20% Discount'
        WHEN Discount <= 0.40 THEN '21% - 40% Discount'
        ELSE 'Over 40% Discount'
    END AS discount_tier,
    COUNT(*) AS line_items,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND((SUM(Profit) / SUM(Sales)) * 100, 2) AS profit_margin_pct
FROM orders
GROUP BY discount_tier
ORDER BY profit_margin_pct DESC;

-- Query 3: Spot the Bleeding Sub-Categories
SELECT 
    Category,
    Sub_Category,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(AVG(Discount) * 100, 1) AS avg_discount_pct
FROM orders
GROUP BY Category, Sub_Category
ORDER BY total_profit ASC
LIMIT 5;