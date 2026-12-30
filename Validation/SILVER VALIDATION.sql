-- Databricks notebook source
SELECT * FROM
retail_portfolio.silver.sales_cleaned

-- COMMAND ----------



-- COMMAND ----------


SELECT
    'Bronze' AS layer,
    COUNT(*) AS total_records
FROM retail_portfolio.bronze.sales_raw

UNION ALL

SELECT
    'Silver' AS layer,
    COUNT(*) AS total_records
FROM retail_portfolio.silver.sales_cleaned;

-- COMMAND ----------

SELECT
    row_id,
    COUNT(*) AS duplicate_count
FROM retail_portfolio.silver.sales_cleaned
GROUP BY row_id
HAVING COUNT(*) > 1;

-- COMMAND ----------

SELECT
    'Bronze' AS layer,
    COUNT(*) AS total_records
FROM retail_portfolio.bronze.sales_raw

UNION ALL

SELECT
    'Silver' AS layer,
    COUNT(*) AS total_records
FROM retail_portfolio.silver.sales_cleaned;

-- COMMAND ----------

SELECT
    YEAR(order_date) AS sales_year,
    COUNT(*) AS total_records,
    SUM(sales) AS total_revenue
FROM retail_portfolio.silver.sales_cleaned
GROUP BY YEAR(order_date)
ORDER BY sales_year;