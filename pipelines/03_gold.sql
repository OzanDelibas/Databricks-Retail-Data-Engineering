
CREATE OR REFRESH MATERIALIZED VIEW
retail_portfolio.gold.sales_summary

COMMENT "Overall business performance and key metrics."

AS SELECT

    ROUND(SUM(sales), 2) AS total_revenue,

    ROUND(SUM(profit), 2) AS total_profit,

    COUNT(DISTINCT order_id) AS total_orders,

    SUM(quantity) AS total_quantity,

    ROUND(
        TRY_DIVIDE(SUM(profit), SUM(sales)) * 100,
        2
    ) AS profit_margin_pct,

    ROUND(
        TRY_DIVIDE(SUM(sales), COUNT(DISTINCT order_id)),
        2
    ) AS revenue_per_order

FROM retail_portfolio.silver.sales_cleaned;


CREATE OR REFRESH MATERIALIZED VIEW
retail_portfolio.gold.sales_by_region

COMMENT "Revenue and profitability by region."

AS SELECT

    region,

    ROUND(SUM(sales), 2) AS total_revenue,

    ROUND(SUM(profit), 2) AS total_profit,

    COUNT(DISTINCT order_id) AS total_orders,

    ROUND(
        TRY_DIVIDE(SUM(profit), SUM(sales)) * 100,
        2
    ) AS profit_margin_pct,

    ROUND(
        TRY_DIVIDE(SUM(sales), COUNT(DISTINCT order_id)),
        2
    ) AS revenue_per_order

FROM retail_portfolio.silver.sales_cleaned

GROUP BY region;


CREATE OR REFRESH MATERIALIZED VIEW
retail_portfolio.gold.monthly_sales

COMMENT "Monthly sales trends and revenue growth."

AS WITH monthly AS (

    SELECT

        CAST(
            DATE_TRUNC('MONTH', order_date) AS DATE
        ) AS sales_month,

        SUM(sales) AS total_revenue,

        SUM(profit) AS total_profit,

        COUNT(DISTINCT order_id) AS total_orders

    FROM retail_portfolio.silver.sales_cleaned

    GROUP BY
        CAST(DATE_TRUNC('MONTH', order_date) AS DATE)

),

previous_month AS (

    SELECT
        *,
        LAG(total_revenue) OVER (
            ORDER BY sales_month
        ) AS previous_month_revenue

    FROM monthly

)

SELECT

    sales_month,

    YEAR(sales_month) AS sales_year,

    MONTH(sales_month) AS month_number,

    ROUND(total_revenue, 2) AS total_revenue,

    ROUND(total_profit, 2) AS total_profit,

    total_orders,

    ROUND(previous_month_revenue, 2)
        AS previous_month_revenue,

    ROUND(
        TRY_DIVIDE(
            total_revenue - previous_month_revenue,
            previous_month_revenue
        ) * 100,
        2
    ) AS revenue_growth_pct

FROM previous_month;


CREATE OR REFRESH MATERIALIZED VIEW
retail_portfolio.gold.category_performance

COMMENT "Product category and subcategory performance."

AS SELECT

    category,

    sub_category,

    ROUND(SUM(sales), 2) AS total_revenue,

    ROUND(SUM(profit), 2) AS total_profit,

    SUM(quantity) AS total_quantity,

    COUNT(DISTINCT order_id) AS total_orders,

    ROUND(
        TRY_DIVIDE(SUM(profit), SUM(sales)) * 100,
        2
    ) AS profit_margin_pct

FROM retail_portfolio.silver.sales_cleaned

GROUP BY
    category,
    sub_category;


CREATE OR REFRESH MATERIALIZED VIEW
retail_portfolio.gold.discount_analysis

COMMENT "Relationship between discounts and profitability."

AS SELECT

    ROUND(discount * 100, 2) AS discount_pct,

    COUNT(*) AS total_transactions,

    COUNT(DISTINCT order_id) AS total_orders,

    ROUND(SUM(sales), 2) AS total_revenue,

    ROUND(SUM(profit), 2) AS total_profit,

    ROUND(AVG(profit), 2) AS average_profit,

    ROUND(
        TRY_DIVIDE(SUM(profit), SUM(sales)) * 100,
        2
    ) AS profit_margin_pct

FROM retail_portfolio.silver.sales_cleaned

WHERE discount BETWEEN 0 AND 1

GROUP BY ROUND(discount * 100, 2);


CREATE OR REFRESH MATERIALIZED VIEW
retail_portfolio.gold.sales_dashboard

COMMENT "Reporting dataset supporting interactive dashboard filters."

AS SELECT

    row_id,

    order_id,

    order_date,

    YEAR(order_date) AS sales_year,

    CAST(
        DATE_TRUNC('MONTH', order_date) AS DATE
    ) AS sales_month,

    region,

    category,

    sub_category,

    sales,

    profit,

    quantity,

    ROUND(discount * 100, 2) AS discount_pct

FROM retail_portfolio.silver.sales_cleaned;

