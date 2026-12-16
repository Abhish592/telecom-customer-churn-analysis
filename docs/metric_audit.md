# Metric audit — verified figures

All figures below were recomputed from the customer-level dataset and/or reconciled against the aggregated SQL exports used in the Power BI report. Currency is shown in **source currency units** (no symbol) because the data has no currency label.

## Base counts

| Metric | Verified value |
|---|---:|
| Rows / unique `CustomerID` | 7,043 |
| Churned (`Churn Value = 1`) | 1,869 |
| Active (`Churn Value = 0`) | 5,174 |
| Overall churn rate | 26.54% |
| Missing `Total Charges` | 11 |

## Q1 — Tenure buckets

| Bucket (SQL definition) | Customers | Churned | Churn rate | Monthly charges lost | Avg charge of churned |
|---|---:|---:|---:|---:|---:|
| Early (`<= 3`) | 1,062 | 597 | 56.21% | 36,428.70 | 61.02 |
| Mid (`4–12`) | 1,124 | 440 | 39.15% | 32,525.55 | 73.92 |
| Late (`> 12`, labelled 12+) | 4,857 | 832 | 17.13% | 70,176.60 | 84.35 |
| **Total** | **7,043** | **1,869** | **26.54%** | **139,130.85** | — |

Early month-to-month + electronic check: 496 customers, 350 churned, **70.56%** churn, 23,928.50 monthly charges lost.

## Q2 — Active-base segments (`Churn Value = 0`)

| Segment | Customers | Total monthly charges | Avg monthly charges | Avg churn score |
|---|---:|---:|---:|---:|
| Expansion Ready | 428 | 42,630.65 | 99.60 | 29.38 |
| Downgrade Risk | 568 | 13,160.25 | 23.17 | 70.73 |
| Passive / Stable | 4,178 | 261,194.85 | 62.52 | 49.41 |
| **Total** | **5,174** | **316,985.75** | — | — |

## Q3 — Active-base risk tiers

| Tier | Customers | Avg churn score | Avg monthly charges | Avg CLTV | Monthly charges represented |
|---|---:|---:|---:|---:|---:|
| Pre-Churn (0–60 Days) | 1,378 | 53.44 | 54.08 | 4,105.80 | 74,519.15 |
| Warning Zone | 1,324 | 52.84 | 63.29 | 4,417.07 | 83,794.75 |
| Safe | 2,472 | 46.77 | 64.19 | 4,745.16 | 158,671.85 |

Note: the query column is named `total_revenue_at_risk`, but in the SQL it is `SUM(Monthly Charges)` for every tier, including Safe. The table above labels it as monthly charges represented in each tier.

## Q4 — Contract churn (recomputed)

| Contract | Customers | Churned | Overall churn |
|---|---:|---:|---:|
| Month-to-month | 3,875 | 1,655 | 42.71% |
| One year | 1,473 | 166 | 11.27% |
| Two year | 1,695 | 48 | 2.83% |

Within 0–3 months: month-to-month 595 / 1,025 = 58.05%; one-year 2 / 21 = 9.52%; two-year 0 / 16 = 0.00%.

## Q5 — Conversion scenario (no active filter)

| Metric | Value |
|---|---:|
| Qualifying customers (month-to-month, Churn Score ≥ 60) | 2,417 |
| Monthly revenue at risk | 168,479.00 |
| Revenue protected @ 20% | 363,914.64 |
| Revenue protected @ 30% | 545,871.96 |
| Revenue protected @ 40% | 727,829.28 |

## Q6 — Segment CLV

| Metric | Value |
|---|---:|
| Total estimated segment value | 15,722,512.12 |
| Estimated CLV attributed to churn | 3,391,705.04 |
| Share of estimated value lost | 21.57% |
| Top-loss segment | Month-to-month + Fiber optic + Electronic check |
| Top segment customers / churned | 1,307 / 789 (60.37%) |
| Top segment estimated CLV per customer | 1,688.89 |
| Top segment revenue lost | 1,332,537.58 |
| Top segment share of all lost CLV | 39.29% |
| Top segment share of total estimated value | 8.48% |

## Q7 — Retention ROI scenarios (all churned segments)

| Scenario | Customers saved | Recovery | Investment | Profit |
|---|---:|---:|---:|---:|
| 10% | 186.9 | 465,315.36 | 18,690.00 | 446,625.36 |
| 20% | 373.8 | 930,630.72 | 37,380.00 | 893,250.72 |
| 30% | 560.7 | 1,395,946.08 | 56,070.00 | 1,339,876.08 |

- Total CLTV lost across churned customers: 7,755,256.00.
- 30% scenario aggregate ROI = 1,339,876.08 ÷ 56,070.00 = **23.90×**.
- Unweighted mean of the 34 segment ROI values = 25.38×.
- All 34 segments have positive profit at the 100-unit cost assumption; the model is highly sensitive to the cost assumption.
- Top segment profit share at 30%: 41.35%; top three segments: 59.63%.

## Q8 — Low-value churn patterns

| Metric | Verified value |
|---|---:|
| Qualifying customers (churned, CLTV below base avg, tenure below base avg) | 857 |
| Customers covered by top 30 profile rows | 716 |
| Top profile | Month-to-month + Fiber optic + Electronic check + no Tech Support / Online Security / Online Backup / Device Protection |
| Top profile customers | 221 |
| Top profile avg CLTV / avg tenure | 3,097.18 / 6.71 months |
| Customer-weighted avg tenure across 30 rows | 8.11 months |
| Customer-weighted avg CLTV across 30 rows | 3,201.56 |
| Simple (unweighted) mean of the 30 row avg tenures | 9.11 months |
