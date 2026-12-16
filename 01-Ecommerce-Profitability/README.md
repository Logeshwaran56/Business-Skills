# E-Commerce Checkout Funnel & Guest Checkout A/B Test

**Tools:** SQL (CTEs, Window Functions, `CASE WHEN`), Microsoft Excel (Two-Proportion Z-Test Calculator)

## Problem & Hypothesis
* **Drop-off Diagnosis:** Funnel analysis across 12,000 cart sessions revealed a **38.0% drop-off** between *View Cart* and *Shipping Info*, driven by mandatory login on mobile.
* **Experiment:** 14-day 50/50 A/B test (`n = 24,000` sessions) comparing **Control (Mandatory Login)** vs. **Treatment (Guest Checkout + 1-Tap UPI Intent)**.

## Key Results
| Metric | Control | Treatment | Impact |
| :--- | :--- | :--- | :--- |
| **Cart-to-Order Conversion** | 32.50% | **38.75%** | **+6.25 pp (+19.23% lift, p < 0.001)** |
| **Average Order Value (Guardrail)** | ₹1,480 | ₹1,465 | -1.01% (Within -2% guardrail) |
| **Revenue per Cart Session** | ₹481.00 | **₹567.69** | **+₹86.69 (+18.02%)** |
| **Payment Failure Rate** | 6.40% | **4.10%** | **-230 bps improvement** |

## Files in This Folder
* `checkout_funnel_ab_test.sql` — Funnel conversion, A/B lift, and UPI/Card failure diagnostic queries.
* `Checkout_Funnel_AB_Test_Analysis.xlsx` — Interactive 4-tab Excel workbook with Z-test calculator, funnel breakdown, charts, and sample logs.
