-- NOTE: Run these queries on 'Marketing Cleaned Dataset.csv' (loaded into a table named Marketing).
-- c_date in that file is text in dd-mm-yyyy format (for example 13-02-2021), so load c_date as VARCHAR.
-- The monthly queries (23-26) convert it with STR_TO_DATE(c_date, '%d-%m-%Y').


-- SECTION 1: OVERALL BUSINESS PERFORMANCE

-- 1. What is the overall marketing performance?
SELECT
    SUM(revenue) AS total_revenue,
    SUM(mark_spent) AS total_marketing_spend,
    SUM(orders) AS total_orders,
    SUM(leads) AS total_leads,
    SUM(clicks) AS total_clicks,
    SUM(impressions) AS total_impressions,
    SUM(new_customers) AS total_new_customers
FROM Marketing;

-- 2. How much revenue did each campaign generate?
SELECT
    campaign_name,
    SUM(revenue) AS total_revenue
FROM Marketing
GROUP BY campaign_name
ORDER BY total_revenue DESC;

-- 3. How much did we spend on each campaign?
SELECT
    campaign_name,
    SUM(mark_spent) AS total_spend
FROM Marketing
GROUP BY campaign_name
ORDER BY total_spend DESC;

-- 4. Which campaigns generated the highest number of orders?
SELECT
    campaign_name,
    SUM(orders) AS total_orders
FROM Marketing
GROUP BY campaign_name
ORDER BY total_orders DESC;

-- 5. Which campaigns generated the most leads?
SELECT
    campaign_name,
    SUM(leads) AS total_leads
FROM Marketing
GROUP BY campaign_name
ORDER BY total_leads DESC;


-- SECTION 2: CAMPAIGN PERFORMANCE ANALYSIS

-- 6. Calculate new customers acquired by each campaign.
SELECT
    campaign_name,
    SUM(new_customers) AS total_new_customers
FROM Marketing
GROUP BY campaign_name
ORDER BY total_new_customers DESC;

-- 7. Calculate estimated customer acquisition cost (CAC) by campaign.
SELECT
    campaign_name,
    SUM(mark_spent) AS total_spend,
    SUM(new_customers) AS new_customers,
    SUM(mark_spent) / NULLIF(SUM(new_customers), 0) AS CAC
FROM Marketing
GROUP BY campaign_name
ORDER BY CAC ASC;

-- 8. Find the top 5 campaigns by revenue.
SELECT
    campaign_name,
    SUM(revenue) AS total_revenue
FROM Marketing
GROUP BY campaign_name
ORDER BY total_revenue DESC
LIMIT 5;

-- 9. Find the top 5 campaigns by ROAS.
SELECT
    campaign_name,
    SUM(revenue) / NULLIF(SUM(mark_spent), 0) AS ROAS
FROM Marketing
GROUP BY campaign_name
ORDER BY ROAS DESC
LIMIT 5;

-- 10. Find the bottom 5 campaigns by revenue.
SELECT
    campaign_name,
    SUM(revenue) AS total_revenue
FROM Marketing
GROUP BY campaign_name
ORDER BY total_revenue ASC
LIMIT 5;

-- 11. Find campaigns where marketing spend is higher than revenue.
SELECT
    campaign_name,
    SUM(mark_spent) AS total_spend,
    SUM(revenue) AS total_revenue
FROM Marketing
GROUP BY campaign_name
HAVING SUM(mark_spent) > SUM(revenue);

-- 12. Find campaigns with ROAS greater than 3.
SELECT
    campaign_name,
    SUM(revenue) / NULLIF(SUM(mark_spent), 0) AS ROAS
FROM Marketing
GROUP BY campaign_name
HAVING ROAS > 3
ORDER BY ROAS DESC;

-- 13. Find campaigns with more than 100 orders.
SELECT
    campaign_name,
    SUM(orders) AS total_orders
FROM Marketing
GROUP BY campaign_name
HAVING total_orders > 100
ORDER BY total_orders DESC;

-- 14. Calculate average revenue per campaign (average row-level revenue).
SELECT
    campaign_name,
    AVG(revenue) AS average_revenue
FROM Marketing
GROUP BY campaign_name
ORDER BY average_revenue DESC;

-- 15. Calculate average marketing spend per campaign (average row-level spend).
SELECT
    campaign_name,
    AVG(mark_spent) AS average_spend
FROM Marketing
GROUP BY campaign_name
ORDER BY average_spend DESC;


-- SECTION 3: MARKETING KPI CALCULATIONS

-- 16. Calculate overall CTR (Click-Through Rate).
SELECT
    SUM(clicks) / NULLIF(SUM(impressions), 0) * 100 AS CTR
FROM Marketing;

-- 17. Calculate CPC (Cost Per Click).
SELECT
    SUM(mark_spent) / NULLIF(SUM(clicks), 0) AS CPC
FROM Marketing;

-- 18. Calculate CPM (Cost Per 1,000 Impressions).
SELECT
    SUM(mark_spent) / NULLIF(SUM(impressions), 0) * 1000 AS CPM
FROM Marketing;

-- 19. Calculate Click-to-Lead Conversion Rate.
SELECT
    SUM(leads) / NULLIF(SUM(clicks), 0) * 100 AS click_to_lead_rate
FROM Marketing;

-- 20. Calculate Lead-to-Order Conversion Rate.
SELECT
    SUM(orders) / NULLIF(SUM(leads), 0) * 100 AS lead_to_order_rate
FROM Marketing;

-- 21. Calculate Impression-to-Order Conversion Rate.
SELECT
    SUM(orders) / NULLIF(SUM(impressions), 0) * 100 AS impression_to_order_rate
FROM Marketing;

-- 22. Calculate Average Order Value (AOV).
SELECT
    SUM(revenue) / NULLIF(SUM(orders), 0) AS average_order_value
FROM Marketing;


-- SECTION 4: TIME-BASED BUSINESS ANALYSIS

-- 23. Calculate monthly revenue.
SELECT
    DATE_FORMAT(STR_TO_DATE(c_date, '%d-%m-%Y'), '%Y-%m') AS month,
    SUM(revenue) AS total_revenue
FROM Marketing
GROUP BY DATE_FORMAT(STR_TO_DATE(c_date, '%d-%m-%Y'), '%Y-%m')
ORDER BY month;

-- 24. Calculate monthly marketing spend.
SELECT
    DATE_FORMAT(STR_TO_DATE(c_date, '%d-%m-%Y'), '%Y-%m') AS month,
    SUM(mark_spent) AS total_spend
FROM Marketing
GROUP BY DATE_FORMAT(STR_TO_DATE(c_date, '%d-%m-%Y'), '%Y-%m')
ORDER BY month;

-- 25. Calculate monthly orders.
SELECT
    DATE_FORMAT(STR_TO_DATE(c_date, '%d-%m-%Y'), '%Y-%m') AS month,
    SUM(orders) AS total_orders
FROM Marketing
GROUP BY DATE_FORMAT(STR_TO_DATE(c_date, '%d-%m-%Y'), '%Y-%m')
ORDER BY month;

-- 26. Calculate monthly ROAS.
SELECT
    DATE_FORMAT(STR_TO_DATE(c_date, '%d-%m-%Y'), '%Y-%m') AS month,
    SUM(revenue) / NULLIF(SUM(mark_spent), 0) AS ROAS
FROM Marketing
GROUP BY DATE_FORMAT(STR_TO_DATE(c_date, '%d-%m-%Y'), '%Y-%m')
ORDER BY month;


-- SECTION 5: CATEGORY ANALYSIS (category is available; channel_used/customer_segment are not)

-- 27. Which category generates the highest revenue?
SELECT
    category,
    SUM(revenue) AS total_revenue
FROM Marketing
GROUP BY category
ORDER BY total_revenue DESC;

-- 28. Which category has the highest ROAS?
SELECT
    category,
    SUM(revenue) / NULLIF(SUM(mark_spent), 0) AS ROAS
FROM Marketing
GROUP BY category
ORDER BY ROAS DESC;

-- 29. Which category generates the highest number of orders?
SELECT
    category,
    SUM(orders) AS total_orders
FROM Marketing
GROUP BY category
ORDER BY total_orders DESC;

-- 30. Which campaign has the highest average order value?
SELECT
    campaign_name,
    SUM(revenue) / NULLIF(SUM(orders), 0) AS average_order_value
FROM Marketing
GROUP BY campaign_name
ORDER BY average_order_value DESC;
