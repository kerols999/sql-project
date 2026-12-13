[readme.md](https://github.com/user-attachments/files/36297302/readme.md)
# SQL Sales Exploratory Data Analysis (EDA) & Advanced Analytics

A comprehensive **SQL Server (T-SQL)** analytics project covering **Exploratory Data Analysis (EDA)**, **Advanced Business Analytics**, and reusable **Customer & Product Reporting Views** on a star-schema retail sales dataset (`60,398` transactions from `2010-12-29` to `2014-01-28`).

> **Note:** This repository focuses strictly on the **analytical layer** (EDA, Advanced Analytics, and Reporting). The upstream Data Warehouse architecture and ETL pipelines are maintained in a separate repository.

---

## Tech Stack & SQL Techniques

- **Database Engine:** Microsoft SQL Server (T-SQL) / SQL Server Management Studio (SSMS)
- **Core SQL Skills:**
  - Schema & Metadata Exploration (`INFORMATION_SCHEMA`)
  - Aggregations & Grouping (`SUM`, `COUNT(DISTINCT ...)`, `AVG`, `MIN`, `MAX`)
  - Date & Time Manipulation (`DATETRUNC`, `DATEDIFF`, `YEAR`, `GETDATE`)
  - Window Functions (`SUM() OVER`, `AVG() OVER`, `LAG() OVER`, `PARTITION BY`)
  - Common Table Expressions (`CTEs`) & Subqueries
  - Conditional Logic & Safe Division (`CASE WHEN`, `NULLIF`, `CAST`, `ROUND`)
  - Reusable Reporting Layer (`CREATE VIEW`)

---

## Dataset Overview (Star Schema)

The analysis is built on three relational tables representing **\$29.36M** in total sales across **27,659** distinct orders:

| Table | Type | Rows | Description |
| :--- | :--- | ---: | :--- |
| `fact_sales` | Fact | 60,398 | Order-line transactions (`order_number`, `product_key`, `customer_key`, `order_date`, `sales_amount`, `quantity`, `price`) |
| `dim_customers` | Dimension | 18,484 | Customer demographics (`customer_key`, `customer_number`, `first_name`, `last_name`, `country`, `marital_status`, `gender`, `birthdate`) |
| `dim_products` | Dimension | 295 | Product catalog (`product_key`, `product_name`, `category`, `subcategory`, `cost`, `product_line`, `start_date`) |

---

## Project Roadmap & Workflow

### 1. Exploratory Data Analysis (`scripts/EDA.sql`)
1. **Database Exploration:** Inspected tables, schemas, and column metadata using `INFORMATION_SCHEMA.COLUMNS`.
2. **Dimensions Exploration:** Identified distinct categories, subcategories, product lines, and customer countries.
3. **Date Exploration:** Determined dataset boundaries (`2010-12-29` to `2014-01-28`) and customer age extremes.
4. **Measures Exploration (Big Numbers):** Consolidated core business KPIs into a unified summary report using `UNION ALL`.
5. **Magnitude Analysis:** Evaluated revenue, order volume, and customer distribution across countries and product categories.
6. **Ranking Analysis (`Top N` / `Bottom N`):** Identified highest- and lowest-performing products and top revenue-generating customers.

### 2. Advanced Analytics (`scripts/`)
7. **Change-Over-Time (`change-over-time-analysis.sql`):** Tracked monthly and yearly sales trajectories using `DATETRUNC(month, order_date)`.
8. **Cumulative Analysis (`cumulative-analysis.sql`):** Computed running total sales over time with `SUM() OVER (ORDER BY order_date)`.
9. **Performance Analysis (`performance_analysis.sql`):** Compared each product's yearly sales against both its historical average (`AVG() OVER`) and prior-year sales (`LAG() OVER`) for Year-over-Year (YoY) growth tracking.
10. **Part-to-Whole Analysis (`part_to_whole_analysis.sql`):** Calculated each category's percentage contribution to total revenue.
11. **Data Segmentation (`data_segmentation.sql`):** Grouped customers into behavioral tiers (`VIP`, `Regular`, `New`) and age brackets, and segmented products by cost/price ranges.

### 3. Business Reports (`reports/`)
12. **Customer & Product Reporting Views:**
    - **`report_customers.sql`:** Consolidates customer demographics, behavioral segments (`VIP`, `Regular`, `New`), and KPIs (`total_orders`, `total_sales`, `total_quantity`, `total_products`, `lifespan`, `recency`, `avg_order_value`, `avg_monthly_spend`).
    - **`report_products.sql`:** Consolidates product performance segments, revenue, order counts, `lifespan`, `recency_in_month`, and `avg_selling_price`.

---

## Key Business Insights

- **Overall Business Scale:** Generated **\$29,356,250** in total sales across **27,659** orders and **60,423** units sold, with an average item price of **\$486.04**.
- **Revenue Concentration by Category:**
  - **Bikes:** \$28,316,272 (**96.46%** of total revenue)
  - **Accessories:** \$700,262 (**2.39%**)
  - **Clothing:** \$339,716 (**1.16%**)
- **Top Revenue-Generating Products:** The *Mountain-200* series leads sales, topped by `Mountain-200 Black- 46` (**\$1,373,454**), `Mountain-200 Black- 42` (**\$1,363,128**), and `Mountain-200 Silver- 38` (**\$1,339,394**).
- **Geographic Footprint:** The customer base (**18,484** customers) is led by the **United States** (`7,482`), **Australia** (`3,591`), and the **United Kingdom** (`1,913`), followed by France, Germany, and Canada.

---

## Repository Structure

```text
sql-sales-eda-advanced-analytics/
├── datasets/
│   ├── dim_customers.csv
│   ├── dim_products.csv
│   └── fact_sales.csv
├── reports/
│   ├── report_customers.sql
│   └── report_products.sql
├── scripts/
│   ├── EDA.sql
│   ├── change-over-time-analysis.sql
│   ├── cumulative-analysis.sql
│   ├── data_segmentation.sql
│   ├── part_to_whole_analysis.sql
│   └── performance_analysis.sql
└── README.md
```

---

## How to Run

1. Load the CSV files from `datasets/` (`dim_customers.csv`, `dim_products.csv`, `fact_sales.csv`) into your SQL Server database.
2. Run `scripts/EDA.sql` to reproduce the exploratory data analysis metrics.
3. Run the remaining analysis scripts in `scripts/` for trend, cumulative, YoY performance, part-to-whole, and segmentation insights.
4. Execute `reports/report_customers.sql` and `reports/report_products.sql` to create the reporting views, then query them directly or connect them to **Power BI / Tableau**.
