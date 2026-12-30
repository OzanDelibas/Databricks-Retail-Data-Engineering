CREATE OR REFRESH MATERIALIZED VIEW
retail_portfolio.silver.sales_cleaned (


CONSTRAINT valid_order
EXPECT (order_id IS NOT NULL)
ON VIOLATION DROP ROW,

CONSTRAINT valid_date
EXPECT (order_date IS NOT NULL)
ON VIOLATION DROP ROW,

CONSTRAINT valid_sales
EXPECT (sales IS NOT NULL AND sales >= 0)
ON VIOLATION DROP ROW

)

COMMENT "Cleaned and validated retail sales data."

AS SELECT DISTINCT

TRY_CAST(row_id AS INT) AS row_id,

TRIM(order_id) AS order_id,

CAST(
TRY_TO_TIMESTAMP(order_date, 'dd/MM/yyyy')
AS DATE
) AS order_date,

INITCAP(TRIM(region)) AS region,

TRIM(category) AS category,

TRIM(sub_category) AS sub_category,

TRY_CAST(sales AS DECIMAL(18,2)) AS sales,

TRY_CAST(profit AS DECIMAL(18,2)) AS profit,

TRY_CAST(quantity AS INT) AS quantity,

TRY_CAST(discount AS DOUBLE) AS discount,

current_timestamp() AS processed_timestamp

FROM retail_portfolio.bronze.sales_raw;
