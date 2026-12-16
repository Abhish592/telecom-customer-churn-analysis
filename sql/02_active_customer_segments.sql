-- ============================================================
-- Q2 — The Expansion Revenue Nobody Is Tracking
-- Business question: Which retained customers are showing signals
-- of being ready to expand and which are silently downgrading?
--
-- Source: reconstructed from the original Queries.pdf.
-- Table path sanitized to a placeholder.
-- Scope: active customers only (Churn Value = 0).
-- ============================================================

WITH base AS (
  SELECT
    CustomerID,
    `Monthly Charges`,
    `Churn Score`,
    `Churn Value`,

    -- Value bucket (data-driven tercile)
    NTILE(3) OVER (ORDER BY `Monthly Charges`) AS value_bucket,

    -- Risk bucket (data-driven tercile)
    NTILE(3) OVER (ORDER BY `Churn Score`) AS risk_bucket,

    -- Engagement score: count of "Yes" across six services
    (
      CASE WHEN `Online Security` = 'Yes' THEN 1 ELSE 0 END +
      CASE WHEN `Online Backup` = 'Yes' THEN 1 ELSE 0 END +
      CASE WHEN `Device Protection` = 'Yes' THEN 1 ELSE 0 END +
      CASE WHEN `Tech Support` = 'Yes' THEN 1 ELSE 0 END +
      CASE WHEN `Streaming TV` = 'Yes' THEN 1 ELSE 0 END +
      CASE WHEN `Streaming Movies` = 'Yes' THEN 1 ELSE 0 END
    ) AS total_services_used

  FROM `your_project.your_dataset.telco_customers`
  WHERE `Churn Value` = 0
),

labeled AS (
  SELECT
    *,
    CASE
      WHEN value_bucket = 3 THEN 'High Value'
      WHEN value_bucket = 2 THEN 'Medium Value'
      ELSE 'Low Value'
    END AS value_level,

    CASE
      WHEN risk_bucket = 3 THEN 'High Risk'
      WHEN risk_bucket = 2 THEN 'Medium Risk'
      ELSE 'Low Risk'
    END AS risk_level,

    CASE
      WHEN total_services_used >= 3 THEN 'High Engagement'
      ELSE 'Low Engagement'
    END AS engagement_level

  FROM base
)

SELECT
  customer_segment,
  COUNT(*) AS total_customers,
  ROUND(SUM(`Monthly Charges`), 2) AS total_monthly_revenue,
  ROUND(AVG(`Monthly Charges`), 2) AS avg_monthly_value,
  ROUND(AVG(`Churn Score`), 2) AS avg_churn_risk

FROM (
  SELECT
    *,
    CASE
      WHEN value_level = 'High Value'
        AND risk_level = 'Low Risk'
        AND engagement_level = 'High Engagement'
        THEN 'Expansion Ready'
      WHEN value_level = 'Low Value'
        AND risk_level = 'High Risk'
        AND engagement_level = 'Low Engagement'
        THEN 'Downgrade Risk'
      ELSE 'Passive / Stable'
    END AS customer_segment
  FROM labeled
)

GROUP BY customer_segment
ORDER BY total_monthly_revenue DESC;
