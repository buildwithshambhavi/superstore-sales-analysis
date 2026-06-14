-- ==========================================================
-- ADVANCED ANALYSIS
-- ==========================================================
-- PROFIT RANKING WITHIN EACH REGION
-- ==========================================================
SELECT 
    region,
    city,
    ROUND(SUM(profit),2) AS total_profit,
    RANK() OVER (
        PARTITION BY region 
        ORDER BY SUM(profit) DESC
    ) AS profit_rank_in_region
FROM superstore
GROUP BY region, city;

-- =========================================================
-- TOP 3 PROFITABLE CITIES PER REGION
-- =========================================================

WITH city_profit AS (
    SELECT 
        region,
        city,
        ROUND(SUM(profit),2) AS total_profit,
        RANK() OVER (
            PARTITION BY region 
            ORDER BY SUM(profit) DESC
        ) AS profit_rank
    FROM superstore
    GROUP BY region, city
)

SELECT *
FROM city_profit
WHERE profit_rank <= 3
ORDER BY region, profit_rank;

-- =========================================================
-- TOP 3 LOSS-MAKING CITIES PER REGION
-- =========================================================
WITH city_loss AS (
    SELECT 
        region,
        city,
        ROUND(SUM(profit),2) AS total_profit,
        RANK() OVER (
            PARTITION BY region 
            ORDER BY SUM(profit) ASC
        ) AS loss_rank
    FROM superstore
    GROUP BY region, city
)

SELECT *
FROM city_loss
WHERE loss_rank <= 3
ORDER BY region, loss_rank;

-- =========================================================
-- PARETO ANALYSIS: PROFIT CONCENTRATION
-- =========================================================
WITH city_profit AS (
    SELECT 
        city,
        ROUND(SUM(profit),2) AS total_profit
    FROM superstore
    GROUP BY city
),
ranked_profit AS (
    SELECT 
        city,
        total_profit,
        SUM(total_profit) OVER (ORDER BY total_profit DESC) AS cumulative_profit,
        SUM(total_profit) OVER () AS overall_profit
    FROM city_profit
)

SELECT 
    city,
    total_profit,
    ROUND(cumulative_profit,2) AS cumulative_profit,
    ROUND(cumulative_profit * 100.0 / overall_profit,2) AS cumulative_profit_percentage
FROM ranked_profit
ORDER BY total_profit DESC;
-- ==================================================================================================

-- FINAL ADVANCED INSIGHT:
-- Approximately 17 cities (~3% of total cities) generate ~80% of total company profit.
-- Profitability is highly concentrated in a small number of metropolitan areas
-- such as New York City, Los Angeles, and Seattle.
-- This indicates significant geographic concentration risk.