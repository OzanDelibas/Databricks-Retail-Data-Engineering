-- Databricks notebook source
SELECT *
FROM retail_portfolio.bronze.sales_raw
LIMIT 10;

-- COMMAND ----------


SELECT source_file,
    COUNT(*) AS total_records
FROM retail_portfolio.bronze.sales_raw
GROUP BY source_file
ORDER BY source_file;
