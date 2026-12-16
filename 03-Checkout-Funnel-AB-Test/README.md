-- ============================================================================
-- PROJECT: E-Commerce Checkout Funnel & A/B Experiment Analysis
-- AUTHOR: Logeshwaran M
-- PURPOSE: Diagnose checkout drop-offs, slice by payment mode, and evaluate
--          Guest Checkout (Variant B) vs. Mandatory Signup (Control A).
-- ============================================================================

-- 1. OVERALL CHECKOUT FUNNEL CONVERSION (VIEW CART -> PURCHASE)
WITH user_funnel AS (
    SELECT
        user_id,
        MAX(CASE WHEN event_name = 'view_cart' THEN 1 ELSE 0 END) AS reached_cart,
        MAX(CASE WHEN event_name = 'signup_gate' THEN 1 ELSE 0 END) AS reached_gate,
        MAX(CASE WHEN event_name = 'address_added' THEN 1 ELSE 0 END) AS reached_address,
        MAX(CASE WHEN event_name = 'payment_initiated' THEN 1 ELSE 0 END) AS reached_payment,
        MAX(CASE WHEN event_name = 'purchase_completed' THEN 1 ELSE 0 END) AS completed_purchase
    FROM checkout_events
    WHERE event_date BETWEEN '2026-01-01' AND '2026-01-31'
    GROUP BY user_id
)
SELECT
    SUM(reached_cart) AS cart_users,
    SUM(reached_gate) AS gate_users,
    SUM(reached_address) AS address_users,
    SUM(reached_payment) AS payment_users,
    SUM(completed_purchase) AS purchase_users,
    ROUND(SUM(reached_address) * 100.0 / NULLIF(SUM(reached_gate), 0), 2) AS gate_to_address_pct,
    ROUND(SUM(completed_purchase) * 100.0 / NULLIF(SUM(reached_cart), 0), 2) AS overall_cart_to_purchase_pct
FROM user_funnel;


-- 2. PAYMENT MODE SUCCESS & DROP-OFF BREAKDOWN (UPI vs. CARDS vs. COD)
SELECT
    payment_method,
    COUNT(DISTINCT transaction_id) AS total_attempts,
    SUM(CASE WHEN status = 'SUCCESS' THEN 1 ELSE 0 END) AS successful_txns,
    SUM(CASE WHEN status = 'FAILED' THEN 1 ELSE 0 END) AS failed_txns,
    ROUND(SUM(CASE WHEN status = 'SUCCESS' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS success_rate_pct,
    ROUND(AVG(latency_seconds), 2) AS avg_gateway_latency_sec
FROM payment_transactions
WHERE txn_date BETWEEN '2026-01-01' AND '2026-01-31'
GROUP BY payment_method
ORDER BY total_attempts DESC;


-- 3. A/B TEST EVALUATION: CONTROL (MANDATORY SIGNUP) VS. VARIANT B (GUEST CHECKOUT)
WITH experiment_metrics AS (
    SELECT
        ab.variant,
        COUNT(DISTINCT ab.user_id) AS exposed_users,
        COUNT(DISTINCT o.order_id) AS converted_orders,
        COALESCE(SUM(o.order_value), 0) AS total_revenue,
        ROUND(AVG(o.checkout_duration_sec), 1) AS avg_checkout_sec
    FROM ab_assignment ab
    LEFT JOIN orders o
        ON ab.user_id = o.user_id
        AND o.order_timestamp >= ab.assigned_at
    WHERE ab.experiment_name = 'guest_checkout_v1'
    GROUP BY ab.variant
)
SELECT
    variant,
    exposed_users,
    converted_orders,
    ROUND(converted_orders * 100.0 / NULLIF(exposed_users, 0), 2) AS conversion_rate_pct,
    ROUND(total_revenue / NULLIF(exposed_users, 0), 2) AS revenue_per_exposed_user,
    avg_checkout_sec
FROM experiment_metrics
ORDER BY variant;
