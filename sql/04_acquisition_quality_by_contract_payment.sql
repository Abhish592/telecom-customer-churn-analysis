-- ============================================================
-- Q4 — Customer Quality by Contract and Payment Profile
-- Business question: Which customer acquisition profiles bring
-- customers who actually stay — and which bring customers who
-- churn in 3 months?
--
-- Source: reconstructed from the original Queries.pdf.
-- Table path sanitized to a placeholder.
-- Caveat: the dataset has no real acquisition-channel field.
-- Contract and payment method are proxies for commitment profile.
-- "bad"/"good" are the original query's flag names.
-- ============================================================

WITH base AS (
  SELECT
    CustomerID,
    `Tenure Months`,
    `Monthly Charges`,
    Contract,
    `Payment Method`,
    `Churn Value`,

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
),

classified AS (
  SELECT
    *,

    -- Early-churn quality flag (original name: bad_customer_flag)
    CASE
      WHEN `Churn Value` = 1
        AND `Tenure Months` <= 3
        AND (
          `Payment Method` = 'Electronic check'
          OR Contract = 'Month-to-month'
          OR engagement_score <= 2
        )
        THEN 1
      ELSE 0
    END AS bad_customer_flag,

    -- Retained-profile quality flag (original name: good_customer_flag)
    CASE
      WHEN `Churn Value` = 0
        AND `Tenure Months` > 6
        AND (
          `Payment Method` IN ('Credit card (automatic)', 'Bank transfer (automatic)')
          OR Contract IN ('One year', 'Two year')
          OR engagement_score >= 3
        )
        THEN 1
      ELSE 0
    END AS good_customer_flag

  FROM base
)

SELECT
  Contract,
  `Payment Method`,
  COUNT(*) AS total_customers,

  -- Early-churn flag
  SUM(bad_customer_flag) AS bad_customers,
  ROUND(SUM(bad_customer_flag) * 100.0 / COUNT(*), 2) AS bad_customer_pct,

  -- Retained-profile flag
  SUM(good_customer_flag) AS good_customers,
  ROUND(SUM(good_customer_flag) * 100.0 / COUNT(*), 2) AS good_customer_pct,

  -- Revenue
  ROUND(SUM(`Monthly Charges`), 2) AS total_revenue,
  ROUND(AVG(`Monthly Charges`), 2) AS avg_customer_value

FROM classified
GROUP BY Contract, `Payment Method`
ORDER BY bad_customer_pct DESC;
