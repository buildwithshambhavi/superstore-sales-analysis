-- ======================================================================
-- EXPLORATORY DATA ANALYSIS
-- ======================================================================
-- Overall Business Performance
-- ======================================================================
SELECT
	ROUND(SUM(sales),2) AS total_sales,
	ROUND(SUM(profit),2) AS total_profit,
	ROUND(SUM(profit)/SUM(sales)*100, 2) AS profit_margin_percentage
FROM superstore;
-- =======================================================================================
-- Insight:
-- The business generated $2.29M in revenue with $286K profit.
-- Overall profit margin is 12.47%, indicating moderate profitability.
-- Further analysis required to identify high and low performing regions and categories.

-- =======================================================================================
-- Sales & Profit by Region
-- =======================================================================================
SELECT
region,
ROUND(SUM(sales), 2) AS total_sales,
ROUND(SUM(profit), 2) AS total_profit,
ROUND(SUM(profit)/SUM(sales)*100,2) AS profit_margin_percentage
FROM superstore
GROUP BY region
ORDER BY total_profit DESC;

-- =======================================================================================
-- CATEGORY PERFORMANCE BY REGION
-- =======================================================================================
SELECT 
    region,
    category,
    ROUND(SUM(sales),2) AS total_sales,
    ROUND(SUM(profit),2) AS total_profit,
    ROUND(SUM(profit)/SUM(sales)*100,2) AS profit_margin_percentage
FROM superstore
GROUP BY region, category
ORDER BY region, total_profit DESC;
-- =======================================================================================
-- CRITICAL INSIGHT:
-- Central Region's low profitability (7.92% margin) is driven by 
-- the Furniture category which operates at a -1.75% margin (-$2,871 loss).
-- Furniture performance is weak across all regions but only Central 
-- is unprofitable. Office Supplies in West region shows exceptional 
-- performance at 23.82% margin.
-- =======================================================================================
-- CENTRAL REGION FURNITURE ROOT CAUSE
-- Finding specific loss-making sub-categories
-- =======================================================================================
SELECT 
    region,
    category,
    sub_category,
    ROUND(SUM(sales),2) AS total_sales,
    ROUND(SUM(profit),2) AS total_profit,
    ROUND(SUM(profit)/SUM(sales)*100,2) AS profit_margin_percentage,
    ROUND(AVG(discount),2) AS avg_discount
FROM superstore
WHERE region = 'Central' 
  AND category = 'Furniture'
GROUP BY region, category, sub_category
ORDER BY total_profit ASC;
-- ==================================================================================
-- KEY BUSINESS INSIGHT:
-- Furniture losses in Central region are driven by heavy discounting.
-- Furnishings has a -25.61% margin with a 40% average discount.
-- Tables and Bookcases are also unprofitable.
-- Chairs remain profitable due to lower average discount (19%).
-- This suggests discount optimization is required in Central region.
-- ==================================================================================
-- DISCOUNT IMPACT ON PROFITABILITY
-- ===================================================================================

SELECT 
    ROUND(discount,1) AS discount_level,
    COUNT(*) AS number_of_orders,
    ROUND(AVG(profit),2) AS avg_profit
FROM superstore
GROUP BY ROUND(discount,1)
ORDER BY discount_level;
-- ====================================================================================
-- MAJOR INSIGHT:
-- Profitability drops significantly beyond 20% discount.
-- Discounts >= 30% consistently generate negative average profit.
-- Aggressive discounting is the primary driver of overall margin reduction.
-- Discount optimization strategy is recommended.
-- =====================================================================================
-- TOP 10 CITIES BY SALES
-- =====================================================================================
SELECT 
    city,
    ROUND(SUM(sales),2) AS total_sales,
    ROUND(SUM(profit),2) AS total_profit
FROM superstore
GROUP BY city
ORDER BY total_sales DESC
LIMIT 10;
-- ======================================================================================
-- KEY INSIGHT:
-- Several high-revenue cities such as Philadelphia and Houston are unprofitable.
-- This indicates inefficient discounting or cost structure at city level.
-- Revenue alone is not a reliable performance indicator.
-- ======================================================================================
-- PHILADELPHIA PERFORMANCE BY CATEGORY
-- ======================================================================================
SELECT 
    category,
    ROUND(SUM(sales),2) AS total_sales,
    ROUND(SUM(profit),2) AS total_profit,
    ROUND(SUM(profit)/SUM(sales)*100,2) AS profit_margin_percentage,
    ROUND(AVG(discount),2) AS avg_discount
FROM superstore
WHERE city = 'Philadelphia'
GROUP BY category
ORDER BY total_profit ASC;

-- ======================================================================================
-- PROFIT CONTRIBUTION BY REGION
-- ======================================================================================
SELECT 
    region,
    ROUND(SUM(profit),2) AS total_profit,
    ROUND(SUM(profit) / 
        (SELECT SUM(profit) FROM superstore) * 100, 2
    ) AS profit_contribution_percentage
FROM superstore
GROUP BY region
ORDER BY total_profit DESC;
-- =====================================================================================
-- SUB-CATEGORY PERFORMANCE (COMPANY-WIDE)
-- =====================================================================================
SELECT 
    category,
    sub_category,
    ROUND(SUM(sales),2) AS total_sales,
    ROUND(SUM(profit),2) AS total_profit,
    ROUND(SUM(profit)/SUM(sales)*100,2) AS profit_margin_percentage
FROM superstore
GROUP BY category, sub_category
ORDER BY total_profit DESC;
-- ======================================================================================
-- FINAL BUSINESS SUMMARY
-- ======================================================================================
-- 1. Overall margin: 12.47%
-- 2. West & East contribute ~70% of total profit.
-- 3. Central region underperforms due to Furniture losses.
-- 4. Discounts above 20% lead to negative average profit.
-- 5. Philadelphia operates at a systemic loss due to heavy discounting.
-- 6. Tables and Bookcases are primary loss-making sub-categories.
-- 7. Office Supplies and Copiers drive high-margin profitability.











