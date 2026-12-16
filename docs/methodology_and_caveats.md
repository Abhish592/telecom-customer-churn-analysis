# Methodology and caveats

This document explains how the analysis was built and how to interpret each layer responsibly.

## 1. Analytical flow

```text
Raw Telco dataset (7,043 customers)
        │
        ▼
BigQuery SQL: 8 business questions
        │
        ├── Q1  Early churn & monthly revenue leak
        ├── Q2  Active-base expansion / downgrade segments
        ├── Q3  Active-base risk tiers (heuristic score)
        ├── Q4  Contract & payment quality profiles
        ├── Q5  Annual-conversion scenarios
        ├── Q6  Segment CLV & revenue loss
        ├── Q7  Retention ROI scenarios
        └── Q8  Low-value churn pattern analysis
        │
        ▼
Aggregated CSV exports (query results only)
        │
        ▼
Power BI report: 9 pages (cover + 8 decision areas)
        │
        ▼
Independent QA in Python/pandas → README and docs
```

## 2. What was verified independently

I loaded the original customer-level CSV and recomputed the headline numbers in Python, then compared them with the SQL exports used by Power BI. This caught several claims from early drafts that would have been misleading if published:

| Early-draft claim | What the data actually shows | How it is handled here |
|---|---|---|
| "~70% early churn" | Overall 0–3 month churn is 56.21%; 70.56% applies to the early month-to-month + electronic-check cell (350 / 496) | Both figures are stated with their exact scope |
| "Month-to-month 24.3% early churn vs 2.8% two-year" | Whole-base churn is 42.71% vs 2.83%; in the 0–3 month bucket it is 58.05% (595 / 1,025) vs 0% (0 / 16) | The unsupported 24.3% statement is not repeated |
| "1.33M of 3.39M estimated CLV lost (39%)" | 3.39M is 21.57% of 15.72M total estimated value; 1.33M is 39.29% of the lost value, from one segment | Both proportions are stated clearly |
| "716 low-value churned customers" | 857 customers meet the SQL's worst-customer definition; the top 30 returned profile groups cover 716 | Distinguishes qualifying population from top-30 groups |
| "Average tenure 9.11 months" for those customers | 9.11 is the unweighted mean of row averages; the customer-weighted average is 8.11 months | Weighted figure used for customer-level statements |
| "Retention ROI 25.38×" | 25.38× is the unweighted mean of segment ROI; aggregate profit ÷ investment is 23.90× | Reports both, labelled by method |
| "Q5 protects 545.87K for high-risk month-to-month customers" | The query does not filter active customers, so it includes churned accounts | Labelled as a portfolio-level scenario; pilot must filter to active accounts |
| "Tech support usage near zero" among early churners | 39 of 597 early churners (6.53%) had Tech Support = Yes | Reported as "low" with the exact share; no zero claim |
| Currency shown as ₹ / Rs. | Source data has no currency label; IBM sample is normally USD; SQL comments used ₹ | README uses "currency units" and avoids an assumed symbol |

## 3. Model assumptions

### CLV proxy (Q6)
- `estimated_clv = AVG(Monthly Charges) × AVG(Tenure Months)` per segment.
- This is an undiscounted, historical proxy. It ignores margin, cost to serve, discounting, expansion revenue, and the timing of churn.
- `revenue_lost = estimated_clv × churned_customers` is an estimate of value attributed to churn, not a cash-flow forecast.

### Retention ROI (Q7)
- Scope: the 1,869 customers who already churned in the dataset.
- Scenario: save 10%, 20%, or 30% of those customers.
- Recovery: `total CLTV lost × scenario share × 0.6`, where 0.6 is a "realisation" assumption; it is not derived from observed data.
- Investment: 100 currency units per saved customer, also an assumption.
- Profit: recovery − investment; ROI: profit ÷ investment.
- Sensitivity: at 500 units per saved customer, most segments turn loss-making. The model should be rerun with finance-validated costs and realisation before budget use.

### Risk scoring (Q3)
- Additive heuristic weights: month-to-month +3; electronic check +2; tenure ≤ 12 +2; Churn Score > 70 +3; engagement ≤ 2 +2; fibre optic +1.
- Tiers: ≥ 7 Pre-Churn, 4–6 Warning Zone, ≤ 3 Safe.
- It is transparent and easy to explain, but it has not been validated on a holdout period (none exists in the snapshot) and the weights are expert judgement.

### Active-base segmentation (Q2)
- Uses `NTILE(3)` over monthly charges and churn score to create relative value/risk terciles, plus a six-service engagement count threshold of 3.
- Because terciles are relative, the segment thresholds move if the customer base changes. Recompute them on each refresh rather than hard-coding values.

## 4. Known issues in the original dashboard copy

The Power BI report is preserved as the delivered artifact. During documentation QA I found a small number of narrative inconsistencies inside it (listed in the table above). They are documented here rather than silently edited out of the dashboard. The README and metric audit use the verified figures. If the report is updated later, align the dashboard copy with this table.

For the public preview, I included only screenshots captured from the v8 dark-theme report (early churn, risk tiers, retention ROI). Older light-theme captures from the v6 design were excluded because they showed superseded labels and values (for example, 716 "bad customers" and 9.11 average tenure).

## 5. Privacy and publication decisions

- Raw customer-level data is **not** published. The source contains customer identifiers and location fields.
- The original query PDF referenced a personal cloud project path. The public SQL uses `your_project.your_dataset.telco_customers` instead.
- The PBIX/PBIT include local Windows file paths in their Power Query definitions for refreshing the SQL-exported CSVs. Those are not credentials, but they reflect the author's machine; update them before refreshing or sharing a refreshed copy.
- No credentials or API keys are stored in this repository.

## 6. How to extend the analysis

1. Add time-series data to test whether the risk tiers and churn patterns hold out of sample.
2. Join acquisition channel, CAC, and offer-cost data to move Q4/Q8 from proxies to measured acquisition quality.
3. Replace the CLV proxy with margin-based, discounted CLV and test sensitivity to discount rate and retention horizon.
4. Run a controlled pilot for annual conversion and onboarding before accepting the Q5/Q7 scenario economics.
5. Track model performance: precision/recall of Pre-Churn flags and actual ROI of retention campaigns.
