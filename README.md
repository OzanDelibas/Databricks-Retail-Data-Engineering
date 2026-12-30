# End-to-End Retail Data Engineering with Databricks

## Project Overview

This project demonstrates an end-to-end retail data engineering solution built using Databricks Lakehouse Architecture. The solution transforms raw retail sales data into validated, business-ready datasets through an automated ETL pipeline and delivers actionable business metrics through an interactive AI/BI dashboard.

The project focuses on incremental data ingestion, data quality, distributed data processing, workflow automation and business intelligence.

## Medallion Architecture

### Bronze Layer — Raw Data Ingestion

- Ingested CSV files from a Unity Catalog managed volume.
- Implemented Auto Loader for incremental file ingestion.
- Captured source file metadata and ingestion timestamps.
- Standardised source column names.
- Preserved raw data for downstream processing.

### Silver Layer — Data Cleaning and Validation

- Converted raw fields into appropriate data types.
- Standardised inconsistent regional values.
- Removed duplicate records using SELECT DISTINCT.
- Implemented data quality expectations.
- Filtered invalid order identifiers, dates and sales values.
- Preserved valid negative profit values.

### Gold Layer — Business Aggregations

Created materialized views to support business reporting:

## Incremental Data Ingestion

Auto Loader was implemented to process newly arriving CSV files without reprocessing previously ingested files during normal incremental pipeline execution.

Validation included:

- Source file-level record counts.
- Bronze and Silver record reconciliation.
- Duplicate record checks.
- Silver-to-Gold revenue reconciliation.
## AI/BI Dashboard

The interactive dashboard provides six key performance indicators:

- Total Revenue
- Total Profit
- Total Orders
- Profit Margin
- Revenue per Order
- Total Quantity

Business visualizations include monthly revenue trends, regional revenue, category profitability, discount analysis and regional revenue per order.

Interactive Year, Region and Category filters allow users to explore business performance dynamically.

## Business Questions

1. Which regions generate the highest revenue?
2. How does revenue change over time?
3. Which product categories achieve the highest profit margins?
4. What is the relationship between discounts and profitability?

## Data Quality and Validation

Data quality was addressed through pipeline expectations, duplicate checks, record count comparisons and revenue reconciliation between architectural layers.
