-- ============================================================
-- Q3 — The Silent Killer Before Churn
-- Business question: Can we identify customers who are 60 days
-- away from churning — before they actually churn?
--
-- Source: reconstructed from the original Queries.pdf.
-- Table path sanitized to a placeholder.
-- Scope: active customers only (Churn Value = 0).
-- Note: this is a transparent heuristic score, not a validated
-- predictive model. "0-60 Days" is a business label.
-- ============================================================

WITH base AS (
  SELECT
    CustomerID,
    `Tenure Months`,
    `Monthly Charges`,
    Contract,
    `Payment Method`,
    `Internet Service`,
    `Churn Score`,
    CLTV,

    -- Engagement score: count of "Yes" across six services
    (
      CASE WHEN `Online Security` = 'Yes' THEN 1 ELSE 0 END +
      CASE WHEN `Online Backup` = 'Yes' THEN 1 ELSE 0 END +
      CASE WHEN `Device Protection` = 'Yes' THEN 1 ELSE 0 END +
      CASE WHEN `Tech Support` = 'Yes' THEN 1 ELSE 0 END +
      CASE WHEN `Streaming TV` = 'Yes' THEN 1 ELSE 0 END +
      CASE WHEN `Streaming Movies` = 'Yes' THEN 1 ELSE 0 END
    ) AS engagement_score

  FROM `your_project.your_dataset.telco_customers`
  WHERE `Churn Value` = 0
),

risk_scoring AS (
  SELECT
    *,
    (
      CASE WHEN Contract = 'Month-to-month' THEN 3 ELSE 0 END +
      CASE WHEN `Payment Method` = 'Electronic check' THEN 2 ELSE 0 END +
      CASE WHEN `Tenure Months` <= 12 THEN 2 ELSE 0 END +
      CASE WHEN `Churn Score` > 70 THEN 3 ELSE 0 END +
      CASE WHEN engagement_score <= 2 THEN 2 ELSE 0 END +
      CASE WHEN `Internet Service` = 'Fiber optic' THEN 1 ELSE 0 END
    ) AS risk_score
  FROM base
),

risk_tiered AS (
  SELECT
    *,
    CASE
      WHEN risk_score >= 7 THEN 'Pre-Churn (0–60 Days)'
      WHEN risk_score BETWEEN 4 AND 6 THEN 'Warning Zone'
      ELSE 'Safe'
    END AS risk_segment
  FROM risk_scoring
)

SELECT
  risk_segment,
  COUNT(*) AS total_customers,
  ROUND(AVG(`Churn Score`), 2) AS avg_churn_score,
  ROUND(AVG(`Monthly Charges`), 2) AS avg_monthly_value,
  ROUND(AVG(CLTV), 2) AS avg_cltv,
  ROUND(SUM(`Monthly Charges`), 2) AS total_revenue_at_risk

FROM risk_tiered
GROUP BY risk_segment
ORDER BY total_revenue_at_risk DESC;
