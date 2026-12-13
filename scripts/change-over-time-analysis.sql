/*
===============================================================================
Change Over Time Analysis
===============================================================================
Purpose:
    - To track trends, growth, and changes in key metrics over time.
    - For time-series analysis and identifying seasonality.
    - To measure growth or decline over specific periods.

SQL Functions Used:
    - Date Functions: DATEPART(), DATETRUNC(), FORMAT()
    - Aggregate Functions: SUM(), COUNT(), AVG()
===============================================================================
*/

-- Analyse sales performance over time
-- Quick Date Functions
Select 
YEAR(order_date) as order_year,
MONTH(order_date) as order_month,
SUM(sales_amount) as total_sales,
COUNT( DISTINCT customer_key) as total_cuatomers,
SUM(quantity) as total_quantity
from gold.fact_sales
where order_date is not null
group by YEAR(order_date), MONTH(order_date)
order by YEAR(order_date), MONTH(order_date)

-- DATETRUNC()
Select 
DATETRUNC(YEAR, order_date) as order_date,
SUM(sales_amount) as total_sales,
COUNT( DISTINCT customer_key) as total_cuatomers,
SUM(quantity) as total_quantity
from gold.fact_sales
where order_date is not null
group by DATETRUNC(YEAR, order_date)
order by DATETRUNC(YEAR, order_date)


-- FORMAT()
-- Note: FORMAT() returns text, so ORDER BY sorts the months alphabetically
-- (Apr, Aug, Dec...), not in time order
SELECT
FORMAT(order_date, 'yyyy-MMM') AS order_date,
SUM(sales_amount)AS total_sales,
COUNT(DISTINCT customer_key)AS total_customers,
SUM(quantity)AS total_quantity
FROM gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY FORMAT(order_date, 'yyyy-MMM')
ORDER BY FORMAT(order_date, 'yyyy-MMM');
