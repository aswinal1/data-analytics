-- Query 1: Overall Funnel & Step-by-Step Drop-Off
SELECT 
    COUNT(*) AS total_sessions,
    SUM(CASE WHEN visited_website = 'Yes' THEN 1 ELSE 0 END) AS stage1_visited,
    SUM(CASE WHEN viewed_product = 'Yes' THEN 1 ELSE 0 END) AS stage2_viewed,
    SUM(CASE WHEN added_to_cart = 'Yes' THEN 1 ELSE 0 END) AS stage3_cart,
    SUM(CASE WHEN checkout_started = 'Yes' THEN 1 ELSE 0 END) AS stage4_checkout,
    SUM(CASE WHEN purchase_completed = 'Yes' THEN 1 ELSE 0 END) AS stage5_purchased,
    ROUND(SUM(CASE WHEN purchase_completed = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS overall_conversion_pct,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM funnel;


-- Query 2: Conversion Rate & Revenue by Marketing Channel
SELECT 
    channel,
    COUNT(*) AS sessions,
    SUM(CASE WHEN added_to_cart = 'Yes' THEN 1 ELSE 0 END) AS cart_adds,
    SUM(CASE WHEN purchase_completed = 'Yes' THEN 1 ELSE 0 END) AS purchases,
    ROUND(SUM(CASE WHEN purchase_completed = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS conversion_rate_pct,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM funnel
GROUP BY channel
ORDER BY conversion_rate_pct DESC;


-- Query 3: Device & User Type Performance (Mobile vs. Desktop / New vs. Returning)
SELECT 
    device,
    user_type,
    COUNT(*) AS sessions,
    SUM(CASE WHEN purchase_completed = 'Yes' THEN 1 ELSE 0 END) AS purchases,
    ROUND(SUM(CASE WHEN purchase_completed = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS conversion_rate_pct,
    ROUND(AVG(CASE WHEN purchase_completed = 'Yes' THEN revenue END), 2) AS avg_order_revenue
FROM funnel
GROUP BY device, user_type
ORDER BY conversion_rate_pct DESC;
