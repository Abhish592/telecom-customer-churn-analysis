-- ============================================================
-- Q5 — Contract Conversion Revenue Protection
-- Business question: If we convert our highest-risk month-to-month
-- customers to annual contracts, what is the revenue protection
-- and what incentive do we need to offer?
--
-- Source: reconstructed from the original Queries.pdf.
-- Table path sanitized to a placeholder.
-- IMPORTANT CAVEAT: there is no active-customer filter here.
-- The base includes churned accounts, so outputs are a
-- portfolio-level scenario and an upper bound, not a forecast.
-- Formula: monthly revenue * conversion rate * 12 * 0.9
-- (the 0.9 represents a 10% discount).
-- ============================================================

WITH m2m_risk AS (
  SELECT
    CustomerID,
    `Monthly Charges`,

    -- High-risk flag: Churn Score >= 60
    CASE
      WHEN `Churn Score` >= 60 THEN 1
      ELSE 0
    END AS high_risk_flag

  FROM `your_project.your_dataset.telco_customers`
  WHERE Contract = 'Month-to-month'
),

filtered AS (
  SELECT *
  FROM m2m_risk
  WHERE high_risk_flag = 1
),

base_calc AS (
  SELECT
    COUNT(*) AS total_risky_customers,
    SUM(`Monthly Charges`) AS monthly_revenue_at_risk
  FROM filtered
)

SELECT
  total_risky_customers,
  monthly_revenue_at_risk,

  -- 20% (conservative)
  ROUND(monthly_revenue_at_risk * 0.2 * 12 * 0.9, 2) AS revenue_protected_20_pct,

  -- 30% (realistic planning anchor)
  ROUND(monthly_revenue_at_risk * 0.3 * 12 * 0.9, 2) AS revenue_protected_30_pct,

  -- 40% (aggressive)
  ROUND(monthly_revenue_at_risk * 0.4 * 12 * 0.9, 2) AS revenue_protected_40_pct

FROM base_calc;
