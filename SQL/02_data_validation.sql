--------------------------------------------------------
-- DATA VALIDATION
--------------------------------------------------------

-- 1. Total Number of Rows
SELECT COUNT(*) AS total_rows 
FROM superstore;
--------------------------------------------------------
-- 2. Check for NULL Values
SELECT 
    SUM(ship_mode IS NULL) AS null_ship_mode,
    SUM(segment IS NULL) AS null_segment,
    SUM(country IS NULL) AS null_country,
    SUM(city IS NULL) AS null_city,
    SUM(state IS NULL) AS null_state,
    SUM(postal_code IS NULL) AS null_postal_code,
    SUM(region IS NULL) AS null_region,
    SUM(category IS NULL) AS null_category,
    SUM(sub_category IS NULL) AS null_sub_category,
    SUM(sales IS NULL) AS null_sales,
    SUM(quantity IS NULL) AS null_quantity,
    SUM(discount IS NULL) AS null_discount,
    SUM(profit IS NULL) AS null_profit
FROM superstore;
----------------------------------------------------------------
-- 3. Check for Duplicate 

SELECT ship_mode, segment, country, city, state, postal_code,
       region, category, sub_category, sales, quantity,
       discount, profit,
       COUNT(*) as duplicate_count
FROM superstore
GROUP BY ship_mode, segment, country, city, state, postal_code,
         region, category, sub_category, sales, quantity,
         discount, profit
HAVING COUNT(*) > 1;
----------------------------------------------------------------
-- 4. Check for Negative sales
SELECT * 
FROM superstore
WHERE sales < 0;
----------------------------------------------------------------
-- 5. Check Discount range
SELECT MIN(discount), MAX(discount)
FROM superstore;
----------------------------------------------------------------
























