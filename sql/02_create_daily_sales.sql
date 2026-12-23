
CREATE OR REPLACE TABLE
  `abhi-practise-1`.retail_dw.daily_sales
PARTITION BY order_date
CLUSTER BY city, category
AS
SELECT
  order_date,
  city,
  category,
  order_year,
  order_month,
  COUNT(*) AS total_orders,
  SUM(quantity) AS total_units,
  SUM(total_amount) AS total_revenue
FROM
  `abhi-practise-1`.retail_dw.raw_orders
GROUP BY
  order_date,
  city,
  category,
  order_year,
  order_month;
