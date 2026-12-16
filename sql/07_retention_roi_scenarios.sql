-- ============================================================
-- Q7 — Retention ROI and Profit Optimization
-- Business question: If the retention team reduces churn by 10%,
-- 20% and 30%, what is the revenue recovery, and what retention
-- investment is financially justified?
--
-- Source: reconstructed from the original Queries.pdf.
-- Table path sanitized to a placeholder.
-- Scope: customers who already churned (Churn Value = 1).
-- Model assumptions:
--   * Recovery = lost CLTV * scenario share * 0.6 (60% realisation)
--   * Investment = saved customers * 100 currency units
--   * ROI = profit / investment (SAFE_DIVIDE)
-- These are planning assumptions, not observed outcomes.
-- ============================================================

WITH segment_base AS (
  SELECT
    Contract,
    `Internet Service`,
    `Payment Method`,
    COUNT(*) AS churned_customers,

    -- Total CLTV lost in the segment
    SUM(CLTV) AS total_cltv_lost

  FROM `your_project.your_dataset.telco_customers`
  WHERE `Churn Value` = 1
  GROUP BY Contract, `Internet Service`, `Payment Method`
),

scenarios AS (
  SELECT
    *,

    -- Customers saved
    churned_customers * 0.10 AS saved_10_pct,
    churned_customers * 0.20 AS saved_20_pct,
    churned_customers * 0.30 AS saved_30_pct,

    -- Recovery with 60% realisation
    total_cltv_lost * 0.10 * 0.6 AS recovery_10_pct,
    total_cltv_lost * 0.20 * 0.6 AS recovery_20_pct,
    total_cltv_lost * 0.30 * 0.6 AS recovery_30_pct

  FROM segment_base
),

final_calc AS (
  SELECT
    *,

    -- Investment: 100 currency units per retained customer
    saved_10_pct * 100 AS investment_10_pct,
    saved_20_pct * 100 AS investment_20_pct,
    saved_30_pct * 100 AS investment_30_pct,

    -- Profit
    recovery_10_pct - (saved_10_pct * 100) AS profit_10_pct,
    recovery_20_pct - (saved_20_pct * 100) AS profit_20_pct,
    recovery_30_pct - (saved_30_pct * 100) AS profit_30_pct

  FROM scenarios
),

roi_calc AS (
  SELECT
    *,
    SAFE_DIVIDE(profit_10_pct, investment_10_pct) AS roi_10_pct,
    SAFE_DIVIDE(profit_20_pct, investment_20_pct) AS roi_20_pct,
    SAFE_DIVIDE(profit_30_pct, investment_30_pct) AS roi_30_pct
  FROM final_calc
),

ranked AS (
  SELECT
    *,
    RANK() OVER (ORDER BY profit_30_pct DESC) AS profit_rank
  FROM roi_calc
)

SELECT
  Contract,
  `Internet Service`,
  `Payment Method`,
  churned_customers,
  ROUND(total_cltv_lost, 2) AS total_cltv_lost,

  -- Customers saved
  ROUND(saved_10_pct, 2) AS saved_10_pct,
  ROUND(saved_20_pct, 2) AS saved_20_pct,
  ROUND(saved_30_pct, 2) AS saved_30_pct,

  -- Recovery
  ROUND(recovery_10_pct, 2) AS recovery_10_pct,
  ROUND(recovery_20_pct, 2) AS recovery_20_pct,
  ROUND(recovery_30_pct, 2) AS recovery_30_pct,

  -- Investment
  ROUND(investment_10_pct, 2) AS investment_10_pct,
  ROUND(investment_20_pct, 2) AS investment_20_pct,
  ROUND(investment_30_pct, 2) AS investment_30_pct,

  -- Profit
  ROUND(profit_10_pct, 2) AS profit_10_pct,
  ROUND(profit_20_pct, 2) AS profit_20_pct,
  ROUND(profit_30_pct, 2) AS profit_30_pct,

  -- ROI
  ROUND(roi_10_pct, 2) AS roi_10_pct,
  ROUND(roi_20_pct, 2) AS roi_20_pct,
  ROUND(roi_30_pct, 2) AS roi_30_pct,

  profit_rank

FROM ranked
ORDER BY profit_30_pct DESC;
