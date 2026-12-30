-- Databricks notebook source
SELECT *
FROM retail_portfolio.gold.sales_summary;

-- COMMAND ----------

SELECT *
FROM retail_portfolio.gold.sales_by_region
ORDER BY total_revenue DESC;

-- COMMAND ----------

SELECT *
FROM retail_portfolio.gold.monthly_sales
ORDER BY sales_month;

-- COMMAND ----------

SELECT *
FROM retail_portfolio.gold.category_performance
ORDER BY total_profit DESC;

-- COMMAND ----------

SELECT *
FROM retail_portfolio.gold.discount_analysis
ORDER BY discount_pct;

-- COMMAND ----------

WITH silver AS (

    SELECT SUM(sales) AS revenue
    FROM retail_portfolio.silver.sales_cleaned

),

gold AS (

    SELECT SUM(total_revenue) AS revenue
    FROM retail_portfolio.gold.sales_by_region

)

SELECT

    silver.revenue AS silver_revenue,

    gold.revenue AS gold_revenue,

    silver.revenue - gold.revenue AS difference,

    CASE
        WHEN ABS(silver.revenue - gold.revenue) < 0.1
        THEN 'PASS'
        ELSE 'FAIL'
    END AS validation_status

FROM silver
CROSS JOIN gold;

-- COMMAND ----------

SELECT *
FROM retail_portfolio.gold.sales_summary;

-- COMMAND ----------

-- Checking the new result upon uploading batch 2 
SELECT *
FROM retail_portfolio.gold.sales_summary;

-- COMMAND ----------

SELECT *
FROM retail_portfolio.gold.monthly_sales
WHERE sales_year = 2026
ORDER BY sales_month;

-- COMMAND ----------

SELECT *
FROM retail_portfolio.gold.sales_by_region
ORDER BY total_revenue DESC;

-- COMMAND ----------

SELECT *
FROM retail_portfolio.gold.sales_dashboard
LIMIT 10;

-- COMMAND ----------

SELECT
    'Silver' AS layer,
    COUNT(*) AS total_records
FROM retail_portfolio.silver.sales_cleaned

UNION ALL

SELECT
    'Gold Dashboard' AS layer,
    COUNT(*) AS total_records
FROM retail_portfolio.gold.sales_dashboard;

-- COMMAND ----------

SELECT

    SUM(sales) AS total_revenue,

    SUM(profit) AS total_profit,

    COUNT(DISTINCT order_id) AS total_orders,

    ROUND(
        TRY_DIVIDE(SUM(profit), SUM(sales)) * 100,
        2
    ) AS profit_margin_pct,

    ROUND(
        TRY_DIVIDE(
            SUM(sales),
            COUNT(DISTINCT order_id)
        ),
        2
    ) AS revenue_per_order,

    SUM(quantity) AS total_quantity

FROM retail_portfolio.gold.sales_dashboard

WHERE sales_year = 2026
    AND region = 'West'
    AND category = 'Technology';