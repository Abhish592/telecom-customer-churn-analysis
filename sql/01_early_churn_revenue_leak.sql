-- ============================================================
-- Q1 — The Revenue Leak Nobody Sees
-- Business question: How much revenue are we losing in the first
-- 90 days — and is it a sales problem or a product problem?
--
-- Source: reconstructed from the original Queries.pdf.
-- Table path sanitized to a placeholder.
-- Grain: tenure bucket. The Power BI extract adds Contract and
-- Payment Method dimensions; headline totals reconcile.
-- Note: the ELSE bucket covers tenure > 12 months and is labelled
-- "Late (12+ months)" in the original query.
-- ============================================================

SELECT
  CASE
    WHEN `Tenure Months` <= 3 THEN 'Early (0-3 months)'
    WHEN `Tenure Months` BETWEEN 4 AND 12 THEN 'Mid (4-12 months)'
    ELSE 'Late (12+ months)'
  END AS tenure_bucket,

  COUNT(*) AS total_customers,

  SUM(CASE WHEN `Churn Value` = 1 THEN 1 ELSE 0 END) AS churned_customers,

  ROUND(
    SUM(CASE WHEN `Churn Value` = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
    2
  ) AS churn_rate_pct,

  ROUND(
    SUM(CASE WHEN `Churn Value` = 1 THEN `Monthly Charges` ELSE 0 END),
    2
  ) AS monthly_revenue_lost,

  ROUND(
    AVG(CASE WHEN `Churn Value` = 1 THEN `Monthly Charges` END),
    2
  ) AS avg_charge_of_churned,

  -- Tech Support among churned customers
  SUM(
    CASE
      WHEN `Churn Value` = 1 AND `Tech Support` = 'Yes' THEN 1
      ELSE 0
    END
  ) AS tech_support_users,

  -- Male churned
  SUM(
    CASE
      WHEN `Churn Value` = 1 AND Gender = 'Male' THEN 1
      ELSE 0
    END
  ) AS male_users,

  -- Female churned
  SUM(
    CASE
      WHEN `Churn Value` = 1 AND Gender = 'Female' THEN 1
      ELSE 0
    END
  ) AS female_users

FROM `your_project.your_dataset.telco_customers`
GROUP BY tenure_bucket
ORDER BY monthly_revenue_lost DESC;
