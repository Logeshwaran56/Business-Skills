# Agile & Business Analysis Artifacts — Electronics Margin Leak & Promo Governance

**Author:** Logeshwaran M  
**Portfolio:** [github.com/Logeshwaran56/Business-Skills](https://github.com/Logeshwaran56/Business-Skills)  
**Domain:** E-Commerce Pricing, Promotional Governance & Margin Analytics

---

## 1. INVEST User Stories & MoSCoW Prioritization

* **US-1 (Must Have):** As a **Pricing Manager**, I want the system to validate `Net Price - Cost >= Min Margin` before applying a 20% promo, so that no Electronics SKU is sold at a loss.
* **US-2 (Must Have):** As a **Category Manager**, I want aging Mobiles/Laptops (`> 90 days`) capped at a 10% discount, so that depreciation and promos do not erode margins.
* **US-3 (Must Have):** As a **Finance Analyst**, I want blocked `> 15%` promo requests routed to me for exception approval, so that high-risk discounts are audited in real time.
* **US-4 (Should Have):** As a **Marketing Lead**, I want blocked 20% promos to auto-suggest a value-add bundle (accessories/warranty), so that conversion stays competitive without discounting core margin.
* **US-5 (Should Have):** As a **Business Analyst**, I want automated Power BI margin alerts for sub-threshold SKUs, so that margin leaks are caught daily instead of at month-end.
* **US-6 (Could Have):** As a **Category Head**, I want an alert if category conversion drops `> 5%` post-cap, so that we protect sales volume.

---

## 2. Gherkin Acceptance Criteria

### Scenario 1: Promo Margin Validation (`US-1`)
* **Given** a 20% promo is submitted for a Laptop SKU
* **When** `(Base Price * 0.80) - Cost < Min Margin`
* **Then** the system blocks the promo and logs a margin alert

### Scenario 2: Aging Inventory Discount Cap (`US-2`)
* **Given** a Mobile SKU is `> 90 days` old
* **When** a 20% discount is applied
* **Then** the system caps the discount at 10% and prompts for Finance approval

### Scenario 3: Exception Routing & Fallback Bundle (`US-3` / `US-4`)
* **Given** a promotional request exceeds the allowed discount threshold
* **When** the discount is blocked by the pricing rule
* **Then** the system routes the request to Finance for review and offers an eligible accessory/warranty bundle to the shopper

---

## 3. Requirements Traceability Matrix (RTM) & UAT Test Cases

| Req ID | User Story | Test Case ID | Test Scenario | Expected Result | UAT Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **BR-01** | `US-1` | `TC-01` | 20% promo on SKU below min margin | Promo blocked; margin alert logged | Passed |
| **BR-02** | `US-2` | `TC-02` | 20% promo on `> 90-day` mobile SKU | Capped at 10%; Finance approval triggered | Passed |
| **BR-03** | `US-3` | `TC-03` | Discount request `> 15%` threshold | Routed to Finance queue with reason code | Passed |
| **BR-04** | `US-4` | `TC-04` | Blocked promo on eligible cart | Bundle suggestion shown; checkout continues | Passed |
| **BR-05** | `US-5` | `TC-05` | Daily refresh with sub-threshold SKU | Alert flagged in Power BI margin view | Passed |

---

## 4. UAT Sign-Off & Change Control Notes
* **UAT Gate:** All `TC-01`–`TC-05` scenarios verified in staging against Gherkin criteria with business/QA sign-off prior to release.
* **Scope Governance:** Any mid-sprint stakeholder request outside signed-off scope is logged as a **Change Request (CR)** for impact assessment and Product Owner approval rather than added ad hoc.
