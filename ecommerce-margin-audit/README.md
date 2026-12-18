# E-Commerce Margin & Discount Audit (SQL + Power BI)

## 1. Business Problem
While overall retail sales appear strong, heavy promotional discounting may be eroding net profitability. This audit identifies **which discount tiers and product sub-categories generate negative margins**.

## 2. Key Findings
* **Discount Tipping Point:** Orders with **0% to 20% discounts** remain profitable, while discounts **above 20%** push profit margins deeply into the negative.
* **Unprofitable Sub-Categories:** **Tables**, **Bookcases**, and **Supplies** generate high sales volume but result in net financial losses due to excessive discounting (averaging 25%+).
* **Regional Pressure:** Certain regions rely heavily on aggressive promotions in Furniture, dragging down overall company margin.

## 3. Interactive Dashboard Preview
![E-Commerce Dashboard](images/dashboard_overview.png)

## 4. Data Validation & Tools Used
* **Data Quality Audit:** Verified via Power Query (`Column quality` check) that all 9,994 records contained 0% missing values, 0% type errors, and valid multi-item `Order ID` structures prior to aggregation.
* `sql/margin_analysis.sql` — SQL queries for KPI aggregation, discount tier bucketing, and loss-leader identification.
* `dashboard.pbix` — Interactive Power BI report with regional and category slicers.

## 5. Business Recommendations
1. **Cap Standard Discounts at 20%:** Require manager approval for any discount exceeding 20% on Furniture items.
2. **Audit Pricing on Tables & Bookcases:** Renegotiate supplier costs or bundle low-margin furniture with high-margin Office Supplies.
