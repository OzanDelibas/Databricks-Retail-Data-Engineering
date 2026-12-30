CREATE OR REFRESH STREAMING TABLE
retail_portfolio.bronze.sales_raw

TBLPROPERTIES (
    'delta.columnMapping.mode' = 'name'
)

AS SELECT
    `Row ID` AS row_id,
    `Order ID` AS order_id,
    `Order Date` AS order_date,
    `Sub-Category` AS sub_category,
    Region AS region,
    Category AS category,
    Sales AS sales,
    Profit AS profit,
    Quantity AS quantity,
    Discount AS discount,
    _metadata.file_path AS source_file,
    current_timestamp() AS ingestion_timestamp


FROM STREAM read_files(
    '/Volumes/retail_portfolio/bronze/raw_sales/',
    format => 'csv',
    header => true,
    inferColumnTypes => false
);
