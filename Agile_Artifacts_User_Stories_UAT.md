1. 6 INVEST User Stories & MoSCoW Prioritization
   US-1 (Must Have): As a Pricing Manager, I want the system to validate Net Price - Cost ≥ Min Margin before applying a 20% promo, so no Electronics SKU sells at a loss.
   US-2 (Must Have): As a Category Manager, I want aging Mobiles/Laptops (>90 days) capped at a 10% discount, so depreciation + promos don't erode margins.
   US-3 (Must Have): As a Finance Analyst, I want blocked >15% promo requests routed to me for exception approval, so high-risk discounts are audited in real time.
   US-4 (Should Have): As a Marketing Lead, I want blocked 20% promos to auto-suggest a value-add bundle (accessories/warranty), so conversion stays competitive.
   US-5 (Should Have): As a Business Analyst, I want automated Power BI margin alerts for sub-threshold SKUs, so leaks are caught daily instead of month-end.
   US-6 (Could Have): As a Category Head, I want an alert if category conversion drops >5% post-cap, so we protect sales volume.

3. Gherkin Acceptance Criteria (Key Examples)
   US-1: Given a 20% promo is submitted for a Laptop SKU, When (Base Price × 0.80) - Cost < Min Margin, Then the system blocks the promo and logs a margin alert.
   US-2: Given a Mobile SKU is >90 days old, When a 20% discount is applied, Then the system caps it at 10% and prompts for Finance approval.

4. UAT Test Cases

   Test ID,Scenario,Expected Result
UAT-01,"Apply 20% promo on new, high-margin Mobile",Auto-approved; price published live.
UAT-02,Apply 20% promo on depreciated Laptop (below margin floor),Blocked; triggers 10% cap / bundle fallback & Power BI alert.
UAT-03,Submit exception request for blocked SKU to Finance,Finance receives ticket; approves/rejects with audit log.
