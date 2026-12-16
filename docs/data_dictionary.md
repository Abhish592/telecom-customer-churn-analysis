# Data dictionary — derived fields

This dictionary covers the derived fields and labels created by the SQL queries and used in the dashboard. Source fields are listed in [data/README.md](../data/README.md).

## Q1 — Early churn and revenue leak

| Derived field | Definition |
|---|---|
| `tenure_bucket` | `Tenure Months <= 3` → "Early (0-3 months)"; `4–12` → "Mid (4-12 months)"; otherwise → "Late (12+ months)" (effectively 13+ months) |
| `churned_customers` | Count of customers with `Churn Value = 1` |
| `churn_rate_pct` | Churned customers ÷ total customers × 100, rounded to 2 decimals |
| `monthly_revenue_lost` | Sum of `Monthly Charges` for churned customers |
| `avg_charge_of_churned` | Average `Monthly Charges` among churned customers |
| `tech_support_users` | Churned customers with `Tech Support = 'Yes'` |
| `male_users`, `female_users` | Churned customers by gender |

## Q2 — Active customer segments

| Derived field | Definition |
|---|---|
| `value_bucket` | `NTILE(3)` over `Monthly Charges`, ordered ascending; 3 = highest-value tercile |
| `risk_bucket` | `NTILE(3)` over `Churn Score`, ordered ascending; 3 = highest-risk tercile |
| `total_services_used` | Count of "Yes" across Online Security, Online Backup, Device Protection, Tech Support, Streaming TV, Streaming Movies (0–6) |
| `value_level` | High Value (bucket 3), Medium Value (2), Low Value (1) |
| `risk_level` | High Risk (bucket 3), Medium Risk (2), Low Risk (1) |
| `engagement_level` | High Engagement if `total_services_used >= 3`, else Low Engagement |
| `customer_segment` | Expansion Ready = High Value + Low Risk + High Engagement; Downgrade Risk = Low Value + High Risk + Low Engagement; all others Passive / Stable |

Scope: active customers only (`Churn Value = 0`).

## Q3 — Pre-Churn risk tiers

| Derived field | Definition |
|---|---|
| `engagement_score` | Count of "Yes" across the six service fields (0–6) |
| `risk_score` | +3 month-to-month; +2 electronic check; +2 tenure ≤ 12; +3 Churn Score > 70; +2 engagement ≤ 2; +1 fibre optic (0–13) |
| `risk_segment` | `risk_score >= 7` → "Pre-Churn (0–60 Days)"; 4–6 → "Warning Zone"; ≤ 3 → "Safe" |

Scope: active customers only (`Churn Value = 0`). The "0–60 Days" wording is a business label, not an observed time-to-churn variable.

## Q4 — Acquisition quality flags

| Derived field | Definition |
|---|---|
| `bad_customer_flag` | 1 when churned, tenure ≤ 3 months, and at least one of: electronic check, month-to-month contract, engagement score ≤ 2 |
| `good_customer_flag` | 1 when active, tenure > 6 months, and at least one of: automatic payment (credit card or bank transfer), one/two-year contract, engagement score ≥ 3 |
| `bad_customer_pct`, `good_customer_pct` | Flagged customers ÷ total customers in that contract × payment group × 100 |

The labels "bad" and "good" are the original query's quality flags; the README uses neutral "early-churn flag" and "retained-profile flag" language. Contract and payment are proxies — the dataset has no acquisition-channel or CAC field.

## Q5 — Contract conversion scenarios

| Derived field | Definition |
|---|---|
| `high_risk_flag` | 1 when `Churn Score >= 60`, within month-to-month contracts |
| `total_risky_customers` | Count of qualifying customers (no active-customer filter) |
| `monthly_revenue_at_risk` | Sum of `Monthly Charges` for qualifying customers |
| `revenue_protected_20_pct` / `_30_pct` / `_40_pct` | `monthly_revenue_at_risk × conversion rate × 12 × 0.9` (10% discount) |

## Q6 — Segment CLV and revenue loss

| Derived field | Definition |
|---|---|
| `estimated_clv` | `AVG(Monthly Charges) × AVG(Tenure Months)` for the contract × internet service × payment method segment |
| `total_segment_value` | `estimated_clv × total_customers` |
| `revenue_lost` | `estimated_clv × churned_customers` |
| `clv_rank`, `loss_rank` | `RANK()` by estimated CLV and revenue lost |

This is a segment-level proxy, not a discounted cash-flow CLV.

## Q7 — Retention ROI scenarios

| Derived field | Definition |
|---|---|
| `churned_customers` | Count of churned customers in each segment |
| `total_cltv_lost` | Sum of `CLTV` for churned customers in the segment |
| `saved_10/20/30_pct` | `churned_customers × 0.10 / 0.20 / 0.30` |
| `recovery_10/20/30_pct` | `total_cltv_lost × 0.10/0.20/0.30 × 0.6` (60% realisation) |
| `investment_10/20/30_pct` | `saved_* × 100` (100 currency units per retained customer) |
| `profit_*` | Recovery − investment |
| `roi_*` | `SAFE_DIVIDE(profit, investment)` |
| `profit_rank` | `RANK()` by 30% scenario profit |

## Q8 — Low-value churn patterns

| Derived field | Definition |
|---|---|
| `worst_customers` (CTE) | Churned customers where `CLTV` is below the full-base average and `Tenure Months` is below the full-base average |
| `pattern_analysis` | Grouped by contract, internet service, payment method, Tech Support, Online Security, Online Backup, and Device Protection |
| `customer_count`, `avg_cltv`, `avg_tenure` | Count and averages within each profile |

The SQL returns the top 30 profile groups by customer count. In the dataset, 857 customers meet the CTE definition and the returned 30 groups cover 716 of them.
