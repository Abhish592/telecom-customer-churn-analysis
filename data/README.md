# Data — provenance and fields

## What is included

**No raw customer data is included in this repository.** The source file contains customer identifiers, location fields, and other customer-level attributes, so it is intentionally excluded. This folder documents the dataset and how it was used so the analysis can be understood and reproduced without redistributing personal or licensed records.

## Source

- **Dataset:** IBM Telco Customer Churn sample dataset (as named in the original project report: "IBM Telco Customer Churn (Premium)").
- **Rows:** 7,043 customer records.
- **Columns:** 33.
- **Grain:** one row per `CustomerID`.
- **Access:** obtain the dataset from its public distribution and confirm the current terms of use before downloading or reusing it. This repository does not grant any rights to the raw data.

## Fields used in the analysis

| Field | Role in the analysis |
|---|---|
| `CustomerID` | Unique customer identifier; used for counts and distinct checks |
| `Tenure Months` | Lifecycle stage; bucketed into 0–3, 4–12, and 13+ months |
| `Monthly Charges` | Revenue-at-risk and monthly value calculations |
| `Total Charges` | Not central to the headline analyses; contains 11 missing values |
| `Churn Value` | Outcome flag: 1 = churned, 0 = active |
| `Churn Label` | Text version of the churn outcome |
| `Churn Score` | Risk input for active-base segmentation and the Pre-Churn heuristic |
| `CLTV` | Lifetime-value input for CLV loss and retention ROI models |
| `Contract` | Month-to-month, one-year, or two-year commitment |
| `Payment Method` | Electronic check, mailed check, bank transfer (automatic), credit card (automatic) |
| `Internet Service` | DSL, fibre optic, or none |
| `Online Security`, `Online Backup`, `Device Protection`, `Tech Support`, `Streaming TV`, `Streaming Movies` | Six-service engagement count (`Yes` = 1) |
| `Tech Support`, `Online Security`, `Online Backup`, `Device Protection` | Profile fields in the low-value churn pattern query |
| `Gender` | Early-churn profile split (male/female churn counts) |
| `Churn Reason` | Present only for churned customers; not used in the SQL analyses |

## Other available fields (not central to the published queries)

Demographics and geography: `Count`, `Country`, `State`, `City`, `Zip Code`, `Lat Long`, `Longitude`, `Latitude`, `Gender`, `Senior Citizen`, `Partner`, `Dependents`.
Subscription and billing: `Phone Service`, `Multiple Lines`, `Paperless Billing`.

These fields are deliberately not surfaced in the public project outputs because they are either unnecessary for the business questions or could increase privacy risk if customer-level data were exposed.

## Verified data-quality notes

- 7,043 rows and 7,043 unique `CustomerID` values.
- Churn distribution: **1,869** churned and **5,174** active (26.54% overall churn).
- Missing values: `Total Charges` has 11 missing entries; `Churn Reason` is populated only for churned customers (as expected).
- The 0–3 month bucket has 1,062 customers; the 4–12 month bucket has 1,124; the 13+ month bucket has 4,857.
- The dataset has no currency label. Amounts in the README are therefore reported as **currency units** rather than with an assumed symbol.

## Power BI source extracts

The Power BI report was built from SQL-exported CSV files (`bquxjob_*.csv`) containing **aggregated** query results. Those extracts are not included in the repository, and the PBIX references local paths from the author's machine. To refresh the report, run the SQL queries against your own warehouse and update the Power Query source paths.

One nuance for anyone reconciling outputs: the Power BI Q1 extract groups by `tenure_bucket`, `Contract`, and `Payment Method`, while the public Q1 SQL file groups by `tenure_bucket` only. Both roll up to the same headline totals (1,062 / 597 / 36,428.70 for early tenure).
