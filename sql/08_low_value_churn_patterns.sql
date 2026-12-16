-- ============================================================
-- Q8 — Low-Value Churn Pattern Analysis
-- Business question: Which customers should we never have
-- acquired — and how do we stop acquiring them in the future?
--
-- Source: reconstructed from the original Queries.pdf.
-- Table path sanitized to a placeholder.
-- Definition: churned customers with both CLTV and tenure below
-- their full-dataset averages.
-- Output: top 30 profile groups by customer count (LIMIT 30).
-- Language note: the README reframes "worst customers" as
-- "low-value, short-tenure churn profiles"; the dataset has no
-- CAC or acquisition-channel data to prove unprofitability.
-- ============================================================

WITH base AS (
  SELECT
    CustomerID,
    Contract,
    `Internet Service`,
    `Payment Method`,
    `Tenure Months`,
    CLTV,
    `Churn Value`,
    `Tech Support`,
    `Online Security`,
    `Online Backup`,
    `Device Protection`
  FROM `your_project.your_dataset.telco_customers`
),

-- Identify low-value, short-tenure churned customers
worst_customers AS (
  SELECT *
  FROM base
  WHERE `Churn Value` = 1
    AND CLTV < (SELECT AVG(CLTV) FROM base)
    AND `Tenure Months` < (SELECT AVG(`Tenure Months`) FROM base)
),

-- Find recurring profiles inside that group
pattern_analysis AS (
  SELECT
    Contract,
    `Internet Service`,
    `Payment Method`,
    `Tech Support`,
    `Online Security`,
    `Online Backup`,
    `Device Protection`,
    COUNT(*) AS customer_count,
    ROUND(AVG(CLTV), 2) AS avg_cltv,
    ROUND(AVG(`Tenure Months`), 2) AS avg_tenure
  FROM worst_customers
  GROUP BY
    Contract,
    `Internet Service`,
    `Payment Method`,
    `Tech Support`,
    `Online Security`,
    `Online Backup`,
    `Device Protection`
)

SELECT *
FROM pattern_analysis
ORDER BY customer_count DESC
LIMIT 30;
