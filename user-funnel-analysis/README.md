# D2C Website Funnel & Conversion Analysis (SQL + Excel)

## 1. Business Problem
A Direct-to-Consumer (D2C) e-commerce brand attracts 120,000 website sessions, but only **6.82%** convert into paying customers. The goal of this project is to pinpoint **where users drop off in the purchase journey** and compare **conversion performance across marketing channels and devices**.

## 2. Key Findings
* **Overall Performance:** Out of **120,000 sessions**, **8,181** completed a purchase (**6.82%** overall conversion rate), generating **₹17.02M** in total revenue.
* **#1 Funnel Bottleneck (Product Page → Cart):** **65.1%** of users who view a product leave without adding it to their cart (`77,870` down to `27,156`).
* **#2 Checkout Abandonment:** **49.6%** of users who begin checkout fail to complete payment (`16,234` down to `8,181`).
* **Channel Performance (Volume vs. Efficiency):** **Email** delivers the highest conversion rate at **7.31%** (`884` purchases from `12,092` sessions), whereas **Paid Ads** drives the largest share of total revenue (**₹7.54M**) across `53,891` sessions at a **6.72%** conversion rate.
* **Device & User Type Trends:** **Desktop New users** convert highest at **7.04%**, while **Mobile** accounts for the majority of traffic (`84,006` sessions) with slightly lower conversion rates (**6.87%** New / **6.59%** Returning) and a **₹2,083** average order value among returning mobile buyers.

## 3. Visual Analysis

### Overall Conversion Funnel & Drop-Offs
![D2C Website Conversion Funnel](images/funnel_chart.png)

### Conversion Rate by Marketing Channel
![Conversion Rate by Channel](images/channel_conversion.png)

## 4. Tools & Files Included
* `sql/funnel_analysis.sql` — SQL queries computing stage-by-stage drop-off rates, channel ROI, and device/user-type breakdowns.
* `funnel_dashboard.xlsx` — Excel summary tables with `% of Top` and `Step Drop-Off %` formulas and visual charts.

## 5. Business Recommendations
1. **Optimize Product Pages to Boost Add-to-Cart:** Improve product imagery, customer reviews, and clear pricing/delivery estimates to reduce the **65.1%** product-to-cart drop-off.
2. **Streamline Mobile Checkout Flow:** Simplify mobile payment steps and clarify shipping fees early to recover part of the **49.6%** checkout abandonment across high-volume mobile traffic.
3. **Scale Email Retention & Refine Paid Ad Landing Pages:** Expand automated email campaigns (highest converter at **7.31%**) and A/B test Paid Ads landing pages to lift conversion efficiency on the brand's largest traffic driver.
