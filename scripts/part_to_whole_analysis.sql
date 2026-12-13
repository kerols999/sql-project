/*
===============================================================================
Part-to-Whole Analysis
===============================================================================
Purpose:
    - To find the proportion of each part relative to the whole.
    - To see which categories contribute the most to overall sales.

SQL Functions Used:
    - SUM(): Aggregates values per category.
    - Window Functions: SUM() OVER() for the overall total.
===============================================================================
*/
-- Which categories contribute the most to overall Sales?
WITH category_sales as(
SELECT 
  category,
  SUM(sales_amount) as total_sales
  FROM gold.fact_sales f
  LEFT JOIN gold.dim_products p 
  ON p.product_key = f.product_key
  GROUP BY category
  )

SELECT 
  category, 
  total_sales,
  SUM(total_sales) OVER() as overall_sales,
  CONCAT(ROUND((CAST(total_sales as float) / SUM(total_sales) OVER()) * 100,2),'%') AS percentage_of_total
FROM category_sales
  ORDER BY total_sales DESC

