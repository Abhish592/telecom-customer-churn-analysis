-- ============================================================
-- Q6 — Customer Lifetime Value and Revenue Loss
-- Business question: Which customer segments generate the highest
-- lifetime value — and are we spending retention budget on the
-- right ones?
--
-- Source: reconstructed from the original Queries.pdf.
-- Table path sanitized to a placeholder.
-- Grain: Contract x Internet Service x Payment Method.
-- CLV here is a proxy: AVG(Monthly Charges) * AVG(Tenure Months).
-- ============================================================

WITH segment_base AS (
  SELECT
    Contract,
    `Internet Service`,
    `Payment Method`,
    COUNT(*) AS total_customers,
    AVG(`Monthly Charges`) AS avg_monthly_charges,
    AVG(`Tenure Months`) AS avg_tenure,

    -- Estimated CLV proxy
    AVG(`Monthly Charges`) * AVG(`Tenure Months`) AS estimated_clv,

    -- Churn count and rate
    SUM(`Churn Value`) AS churned_customers,
    ROUND(SUM(`Churn Value`) * 100.0 / COUNT(*), 2) AS churn_rate_pct

  FROM `your_project.your_dataset.telco_customers`
  GROUP BY Contract, `Internet Service`, `Payment Method`
),

financials AS (
  SELECT
    *,

    -- Total estimated segment value
    estimated_clv * total_customers AS total_segment_value,

    -- Estimated value lost to churn (original column name: revenue_lost)
    estimated_clv * churned_customers AS revenue_lost

  FROM segment_base
),

ranked AS (
  SELECT
    *,
    RANK() OVER (ORDER BY estimated_clv DESC) AS clv_rank,
    RANK() OVER (ORDER BY revenue_lost DESC) AS loss_rank
  FROM financials
)

SELECT
  Contract,
  `Internet Service`,
  `Payment Method`,
  total_customers,
  ROUND(avg_monthly_charges, 2) AS avg_monthly_charges,
  ROUND(avg_tenure, 2) AS avg_tenure,
  ROUND(estimated_clv, 2) AS estimated_clv,
  churned_customers,
  churn_rate_pct,
  ROUND(total_segment_value, 2) AS total_segment_value,
  ROUND(revenue_lost, 2) AS revenue_lost,
  clv_rank,
  loss_rank

FROM ranked
ORDER BY loss_rank;
