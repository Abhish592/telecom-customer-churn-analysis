# SQL queries

Eight BigQuery Standard SQL queries, one per business question. Each file is a **clean reconstruction from the original query PDF**, not the originally saved query file, and uses a placeholder table path:

```sql
`your_project.your_dataset.telco_customers`
```

Replace that placeholder with your fully qualified BigQuery table before running. Column names match the original IBM Telco field names (spaces and mixed case are escaped with backticks).

## Query index

| File | Question | Grain / scope | Verified headline |
|---|---|---|---|
| [01_early_churn_revenue_leak.sql](01_early_churn_revenue_leak.sql) | How much revenue is lost in the first 90 days? | Tenure bucket; all customers | 56.21% churn in 0–3 months; 139,130.85 total monthly charges lost |
| [02_active_customer_segments.sql](02_active_customer_segments.sql) | Who is ready to expand or at risk of downgrading? | Active customers only; segment | 428 Expansion Ready, 568 Downgrade Risk, 4,178 Passive/Stable |
| [03_pre_churn_risk_tiers.sql](03_pre_churn_risk_tiers.sql) | Can we flag customers close to churn? | Active customers only; heuristic tier | 1,378 Pre-Churn, 1,324 Warning Zone, 2,472 Safe |
| [04_acquisition_quality_by_contract_payment.sql](04_acquisition_quality_by_contract_payment.sql) | Which commitment profiles produce early churn? | Contract × payment method; all customers | Month-to-month 42.71% overall churn vs 2.83% for two-year |
| [05_contract_conversion_scenarios.sql](05_contract_conversion_scenarios.sql) | What could annual conversion protect? | Month-to-month, Churn Score ≥ 60; no active filter | 2,417 customers; 30% scenario = 545,871.96 annually |
| [06_segment_clv_and_revenue_loss.sql](06_segment_clv_and_revenue_loss.sql) | Where is estimated CLV created and lost? | Contract × internet × payment; all customers | 3,391,705.04 lost (21.57% of estimated value) |
| [07_retention_roi_scenarios.sql](07_retention_roi_scenarios.sql) | Which retention investments are justified? | Churned customers; segment | 30% scenario profit 1,339,876.08; aggregate ROI 23.90× |
| [08_low_value_churn_patterns.sql](08_low_value_churn_patterns.sql) | What do low-value, short-tenure churners share? | Churned customers below base averages; top 30 profiles | 857 qualifying; top 30 groups cover 716; top profile = 221 |

## Before you run

1. Run the queries in numeric order in BigQuery Standard SQL.
2. Store the outputs in tables or export them as CSV for Power BI. The Power BI report uses local CSV exports named `bquxjob_*.csv` and requires its Power Query source paths to be updated.
3. Do not publish raw customer-level rows. The published analysis only uses aggregated outputs.

## Reconciliation notes

- **Q1 grain:** the public Q1 file groups by tenure bucket only. The Power BI Q1 extract adds `Contract` and `Payment Method`; totals still reconcile exactly to 1,062 early customers / 597 churned / 36,428.70 early monthly charges lost.
- **Q3 column name:** `total_revenue_at_risk` is `SUM(Monthly Charges)` for every tier, including Safe. It should be read as monthly charges represented in that tier, not all "at risk".
- **Q5 filter:** the original query has no `Churn Value = 0` filter. Its 2,417 accounts include already-churned records. Treat the annual protection outputs as illustrative scenarios, and add an active-customer filter for a live conversion pilot.
- **Q7 assumptions:** 60% realisation of lost CLTV and 100 currency units per retained customer are planning assumptions, not observed results. `SAFE_DIVIDE` returns `NULL` when investment is zero (not observed here).
- **Q8 population:** `LIMIT 30` returns the top 30 profiles by customer count. The 716 customers in those rows are not the full qualifying population (857).
- **Table path sanitization:** the original PDF used a personal BigQuery project path; it has been replaced everywhere in this repository.
