# Customer Churn Prediction & Retention Analytics

**Dataset:** IBM Telco Customer Churn (`7,043` records)  
**Tech Stack:** Python (Pandas, Scikit-learn), SQL (CTEs, Window/Case Aggregations), Power BI (DAX)  
**Model Performance:** Logistic Regression achieving **~80.6% accuracy** and **~0.84 ROC-AUC**

---

## Business Problem & Objective
Customer acquisition costs far exceed retention costs in subscription telecom services. The objective was to identify high-risk customer segments and quantify monthly recurring revenue (MRR) at risk before churn occurs.

## Key Findings
* **Contract Type & Tenure:** Month-to-month contracts—especially within the first 0–12 months—show substantially higher churn than 1- or 2-year contracts.
* **Billing & Payment Friction:** Electronic check users and higher monthly charge tiers correlate with elevated churn risk.
* **Retention Lever:** Targeted early-tenure retention offers and auto-pay / annual contract incentives protect high-ARPU cohorts without inflating acquisition spend.

## Files in This Folder
* `02_telco_churn_analysis.sql` — SQL cohort churn and revenue-at-risk queries by contract, tenure bucket, and payment method.
* `02_telco_churn_model.py` — End-to-end Scikit-learn preprocessing, stratified train/test split, Logistic Regression training, and evaluation script.
