# Superstore Executive Variance & KPI Analysis

**Data Analytics & Business Intelligence Internship — Task 3**  
**Organization:** Maincrafts Technology  
**Author:** Debasish Panigrahi  

---

### Overview
This repository contains my Task-3 decision-support and variance analysis project built on the **Sample – Superstore** dataset (`9,993` transactions across `793` unique customers). Extending the normalized `Orders` and `Customers` schema from Task 2, this workflow adds advanced SQL queries (`CASE`, self-joined subqueries, `HAVING`), dynamic Excel variance and YoY comparison tables, an interactive Power BI executive dashboard, and a strategic recommendation report.

---

### Executive Power BI Dashboard
![Superstore Executive Variance & KPI Dashboard](task3_dashboard_screenshot.png)

---

### Repository Contents
* **`task3_sql_analysis.sql`** — Year-Month aggregation, self-joined subquery for month-over-month growth, `CASE` order-value classification (`High Value`, `Medium Value`, `Low Value`), and `HAVING` regional profit screening executed in SQLite.
* **`task3_excel_analysis.xlsx`** — Helper columns (`Month_Num`, `Year`), dynamic `Variance_Analysis` tab (`SUMIFS`, `IF`, `INDEX`/`MATCH`), and `Performance_Comparison` tables covering Region vs Profit Margin, Category vs YoY Growth %, and Segment vs Revenue Contribution.
* **`task3_dashboard.pbix`** — Interactive Power BI Desktop report with 5 KPI cards (`Total Sales`, `Total Profit`, `Profit Margin`, `Growth %`, `Total Customers`), 5 visuals including a Segment Donut Chart and `Category Contribution %` tooltip measure, and 4 slicers (`Region`, `Product_Category`, `Year`, `Month_Num`).
* **`task3_dashboard_screenshot.png`** — Full-view snapshot of the final executive dashboard.
* **`Task3_Business_Recommendation_Report.pdf`** — Structured 2–3 page management report addressing month-over-month growth, regional underperformance, category growth, discount impact, segment contribution, and strategic actions.

---

### Key Findings at a Glance
* **Overall KPIs:** **$2,296,919.49** total sales, **$286,409.08** total profit (**12.47%** margin), and **793** unique customers.
* **Monthly Variance & Seasonality:** Calendar-month revenue peaks in **November ($352,461.07, +75.95% MoM)** and **December ($325,293.50)**, troughs in **February ($59,751.25, -37.05% MoM)**, and posts its sharpest rebound in **March ($205,005.49, +243.10% MoM)**.
* **Regional Margin Gap:** **East** leads profit margin (**15.46%**), followed by **West (12.82%)** and **Central (12.27%)**, while **South** lags at **7.51%** (`$30,175.14` profit in Excel / `$30,175.53` on CSV import).
* **Category YoY Growth (2017 vs 2016):** **Office Supplies** leads growth at **+33.79%**, followed by **Technology (+20.04%)** and **Furniture (+8.29%)**.
* **Segment Contribution:** **Consumer** contributes **50.56%** (`$1,161,401.35`), **Corporate** **30.74%** (`$706,146.37`), and **Home Office** **18.69%** (`$429,371.78`).
