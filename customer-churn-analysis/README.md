# Customer Churn & Retention Analysis

## 1. Business Problem
A telecom provider is experiencing high customer turnover. The goal of this analysis is to identify **which customer segments are churning fastest**, quantify **monthly revenue at risk**, and recommend **targeted retention actions**.

## 2. Key Findings
* **Overall Churn Rate:** **26.5%** of customers churned, representing **$139,130.85** in lost monthly recurring revenue.
* **Contract Lock-In Matters:** Month-to-month customers churn at **42.7%**, compared to just **11.3%** for 1-year contracts and **2.8%** for 2-year contracts.
* **Early Onboarding Danger Zone:** Over **52%** of churn occurs within a customer's **first 6 months**.
* **Price Sensitivity:** Churned customers pay significantly higher median monthly bills (~$80/month) than retained customers (~$64/month), particularly on Fiber Optic plans.

## 3. Visual Analysis

### Churn by Contract Type
![Churn by Contract](images/churn_by_contract.png)

### Churn by Tenure Group
![Churn by Tenure](images/churn_by_tenure.png)

### Monthly Charges Distribution
![Monthly Charges](images/monthly_charges_churn.png)

## 4. Data Cleaning & Methodology
* **Tools Used:** Python (`pandas`, `numpy`, `matplotlib`, `seaborn`)
* **Cleaning Steps:** Converted `TotalCharges` from string to numeric, imputing `0` for 11 brand-new customers (`tenure = 0`), verified zero duplicate `customerID` records, and engineered tenure buckets.

## 5. Business Recommendations
1. **Incentivize Annual Upgrades:** Offer month-to-month users a 10–15% discount or free add-on if they switch to a 1-year contract at Month 3.
2. **90-Day Onboarding Check-Ins:** Launch proactive support outreach during the first 6 months to prevent early drop-off.
3. **Audit High-Tier Fiber Pricing:** Bundle tech support or loyalty credits for customers paying over $75/month.
