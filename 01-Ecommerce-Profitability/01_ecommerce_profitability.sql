-- ============================================================================
-- PROJECT 1: E-COMMERCE PROFITABILITY & SALES OPTIMIZATION (10,000+ RECORDS)
-- Objective: Diagnose negative profit variance (~$17K loss) by discount band & sub-category
-- Author: Logeshwaran M | github.com/Logeshwaran56/Business-Skills
-- ============================================================================

-- 1. Executive KPI Overview by Category
SELECT
    category,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(SUM(profit) * 100.0 / NULLIF(SUM(sales), 0), 2) AS profit_margin_pct,
    ROUND(AVG(discount) * 100.0, 2) AS avg_discount_pct
FROM superstore_orders
GROUP BY category
ORDER BY total_profit DESC;

-- 2. Margin Leakage by Sub-Category & Discount Band (Pinpointing the -$17K Variance)
WITH discount_buckets AS (
    SELECT
        category,
        sub_category,
        CASE
            WHEN discount = 0 THEN '0% (No Discount)'
            WHEN discount <= 0.20 THEN '1% - 20%'
            WHEN discount <= 0.40 THEN '21% - 40%'
            ELSE '> 40% (Heavy Discount)'
        END AS discount_band,
        COUNT(DISTINCT order_id) AS order_count,
        SUM(sales) AS total_sales,
        SUM(profit) AS total_profit
    FROM superstore_orders
    GROUP BY category, sub_category, discount_band
)
SELECT
    category,
    sub_category,
    discount_band,
    order_count,
    ROUND(total_sales, 2) AS total_sales,
    ROUND(total_profit, 2) AS total_profit,
    ROUND(total_profit * 100.0 / NULLIF(total_sales, 0), 2) AS margin_pct,
    DENSE_RANK() OVER (ORDER BY total_profit ASC) AS loss_rank
FROM discount_buckets
WHERE total_profit < 0
ORDER BY total_profit ASC;

-- 3. Top 3 Loss-Making Products per Region (Window Function)
WITH region_product_profit AS (
    SELECT
        region,
        product_name,
        ROUND(SUM(sales), 2) AS total_sales,
        ROUND(SUM(profit), 2) AS total_profit,
        DENSE_RANK() OVER (PARTITION BY region ORDER BY SUM(profit) ASC) AS rnk
    FROM superstore_orders
    GROUP BY region, product_name
)
SELECT region, product_name, total_sales, total_profit, rnk
FROM region_product_profit
WHERE rnk <= 3
ORDER BY region, rnk;
