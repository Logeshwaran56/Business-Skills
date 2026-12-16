-- ============================================================================
-- PROJECT 2: CUSTOMER CHURN PREDICTION & RETENTION ANALYTICS (7,043 CUSTOMERS)
-- Dataset: IBM Telco Customer Churn
-- Author: Logeshwaran M | github.com/Logeshwaran56/Business-Skills
-- ============================================================================

-- 1. Churn Rate & Monthly Revenue at Risk by Contract Type and Tenure Cohort
WITH customer_cohorts AS (
    SELECT
        contract,
        internet_service,
        CASE
            WHEN tenure <= 12 THEN '0-12 Months (Early)'
            WHEN tenure <= 24 THEN '13-24 Months (Mid)'
            ELSE '25+ Months (Tenured)'
        END AS tenure_bucket,
        COUNT(*) AS total_customers,
        SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
        ROUND(AVG(monthly_charges), 2) AS avg_arpu,
        ROUND(SUM(CASE WHEN churn = 'Yes' THEN monthly_charges ELSE 0 END), 2) AS mrr_at_risk
    FROM telco_churn
    GROUP BY contract, internet_service, tenure_bucket
)
SELECT
    contract,
    internet_service,
    tenure_bucket,
    total_customers,
    churned_customers,
    ROUND(churned_customers * 100.0 / NULLIF(total_customers, 0), 2) AS churn_rate_pct,
    avg_arpu,
    mrr_at_risk
FROM customer_cohorts
ORDER BY churn_rate_pct DESC, mrr_at_risk DESC;

-- 2. Payment Method Friction & Churn Correlation
SELECT
    payment_method,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate_pct,
    ROUND(AVG(monthly_charges), 2) AS avg_monthly_charges
FROM telco_churn
GROUP BY payment_method
ORDER BY churn_rate_pct DESC;
