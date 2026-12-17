# Telecom Customer Churn & Revenue Intelligence

**Business Analyst case study | SQL + Power BI | Abhishek Kumar**

[github.com/Abhish592](https://github.com/Abhish592) · [Repository](https://github.com/Abhish592/telecom-customer-churn-analysis)

---

## Project snapshot

A telecom subscription business is losing customers early, and the dashboard shows where the revenue leak is concentrated. I analysed **7,043 customer records** in SQL, built a **9-page Power BI report**, and translated the results into retention and acquisition actions.

| Verified headline | Result |
|---|---|
| Customers / churned / active | 7,043 / 1,869 / 5,174 |
| Overall churn rate | 26.54% |
| Churn in first 3 months | **56.21%** (597 of 1,062) |
| Churn after 12 months (13+ month bucket) | 17.13% (832 of 4,857) |
| Monthly charges lost to churn | **139,130.85** currency units |
| Highest-risk early-tenure cell | Month-to-month + electronic check, 0–3 months: **70.56%** churn |
| Active-base segments | **428** Expansion Ready · **568** Downgrade Risk · 4,178 Passive/Stable |
| Active-base risk tiers | **1,378** Pre-Churn · 1,324 Warning Zone · 2,472 Safe |
| 30% contract-conversion scenario | **545,871.96** protected annually *(modelled, not a forecast)* |
| Estimated CLV lost to churn | **3,391,705.04**, or **21.57%** of estimated segment value |

> **Currency note:** the source data carries no currency label. The original project notes used ₹/Rs., while the IBM Telco sample is normally quoted in USD. To avoid inventing precision, this README reports amounts as **currency units** and focuses on the relative comparison.

## KPI, stakeholder and product lens

The [KPI reference](kpi/README.md) catalogues every verified metric with its definition, scope, evidence type, primary stakeholder, and source query. The [stakeholder map](stakeholders/README.md) shows who is accountable for each decision and what they need from the analysis. The [product analysis lens](product-analysis/README.md) separates genuine product hypotheses and experiments from what this dataset cannot prove.

---

## 1. Introduction

Most churn dashboards stop at "how many customers left." This project asks the next questions a business team needs answered: **where in the customer lifecycle does value leak, which active customers are worth growing or protecting, and which retention investments are economically sensible?**

I used a public telecom customer dataset, wrote eight SQL analyses in Google BigQuery, and designed a Power BI report to make the findings usable by a revenue, retention, or product team. I then independently recomputed the headline metrics in Python to catch inconsistencies before presenting them.

The result is both a technical portfolio piece and a worked example of how I frame an ambiguous commercial problem, separate facts from models, and turn analysis into a practical action list.

---

## 2. Business problem

Subscription businesses spend to acquire customers and then earn returns over the customer's lifetime. When customers leave early, the acquisition and onboarding investment is not recovered. When high-value customers leave later, the loss is larger per customer even if churn rates are lower.

The business needs a single view of four decisions:

1. **Where is churn most expensive?** Early tenure, specific contract/payment profiles, or high-CLV segments.
2. **Who should the retention team contact first?** Which active customers are ready to expand, and which are quietly disengaging.
3. **What commercial levers could change the outcome?** For example, converting high-risk month-to-month customers to annual contracts.
4. **Which actions are defensible?** Recommendations should show their assumptions, sensitivities, and limits.

---

## 3. Objectives

- Measure churn and lost monthly revenue across tenure, contract, payment, and service-engagement dimensions.
- Segment the active customer base into expansion, downgrade-risk, and risk-tier groups.
- Estimate lifetime value by segment and quantify where estimated CLV is lost.
- Model retention and contract-conversion scenarios with explicit assumptions.
- Identify repeatable short-tenure, low-value churn patterns to inform acquisition quality discussions.
- Present the findings in a recruiter-friendly, reproducible case study rather than an undocumented dashboard dump.

---

## 4. Dataset overview

| Item | Detail |
|---|---|
| Dataset | IBM Telco Customer Churn public sample dataset, as named in the project's written report |
| Grain | One row per customer (`CustomerID`), 7,043 unique customers |
| Columns | 33 fields covering demographics, services, contract, billing, tenure, charges, churn label/value, churn score, CLTV, and churn reason |
| Outcome | `Churn Value`: 1 = churned (1,869), 0 = active (5,174) |
| Time | `Tenure Months` only — no transaction dates or calendar periods |
| Financial fields | `Monthly Charges`, `Total Charges` (11 missing values), `CLTV`, `Churn Score` |
| Raw data | **Not redistributed** — it contains customer identifiers and location fields. See [data/README.md](data/README.md) |

**Data-quality checks performed:** unique customer count, churn distribution, missing values, numerical ranges, and reconciliation of query outputs against Power BI source extracts. `Total Charges` has 11 missing rows; none of the headline analyses depend on that field. The `Churn Score` and `CLTV` fields are taken as given from the dataset; their vendor methodology is not documented here and they are not treated as validated production models.

---

## 5. Tools

| Layer | Tool | Use |
|---|---|---|
| Analysis | Google BigQuery / SQL | Eight business-question queries, segmentation, scenario modelling |
| Visualisation | Power BI Desktop | 9-page interactive report, DAX measures, slicers, KPI cards |
| Documentation | Markdown | Case study, query guide, data dictionary, assumptions |
| Independent QA | Python + pandas | Recalculation of headline counts, rates, sums, and model outputs |

---

## 6. Methodology

1. **Frame the commercial question first.** Each query maps to one decision: early churn, expansion, pre-churn risk, acquisition quality, contract conversion, CLV, retention ROI, or low-value churn patterns.
2. **Segment by lifecycle and commitment.** Tenure buckets (0–3, 4–12, 13+ months), contract type, payment method, internet service, and a six-service engagement count.
3. **Separate active-base analysis from all-customer analysis.** The active-base queries filter `Churn Value = 0`; scenario queries that do not apply that filter are clearly labelled as portfolio-level scenarios.
4. **Build transparent heuristics.** The active-base segmentation uses monthly-charge and churn-score terciles plus engagement; the Pre-Churn tier uses a documented additive risk score. These are decision heuristics, not machine-learning predictions.
5. **Model the economics with stated assumptions.** CLV is approximated as average monthly charges × average tenure by segment. Retention ROI uses 60% realisation of lost CLTV and 100 currency units of cost per retained customer, across 10%, 20%, and 30% churn-reduction scenarios.
6. **Visualise for a non-technical audience.** The Power BI report uses nine pages that follow the order of the eight business questions, with a cover/executive overview.
7. **QA before publishing.** I independently recomputed the headline numbers, documented label ambiguities, and removed unsupported claims from the narrative.

The public SQL files are **clean reconstructions** from the original query PDF, with personal cloud project identifiers replaced by placeholders. They are not claimed to be the original saved query files.

---

## 7. Dashboard preview

The Power BI report is the v8 deliverable: **9 pages**, built from SQL outputs exported to CSV. The three screenshots below are genuine v8 captures from that report, not mockups; earlier-version screenshots were excluded so every preview matches the published PBIX.

![Early churn and revenue leak page from the v8 Power BI report](dashboard/previews/01-early-churn-revenue-leak.png)

| Risk tiers | Retention ROI model |
|---|---|
| ![Risk tiers from the v8 Power BI report](dashboard/previews/03-risk-tiers.png) | ![Retention ROI model from the v8 Power BI report](dashboard/previews/06-retention-roi.png) |

**Reading the screenshots:** the early-churn page shows the 56% vs 17% contrast and 139.13K monthly revenue lost. The risk page shows the Pre-Churn, Warning Zone, and Safe tiers. The ROI page displays the **25.38×** segment-level average KPI; the portfolio-level aggregate ROI is **23.90×** (modelled profit ÷ investment), as explained in the metric audit. The full nine-page report is in the PBIX.

**Power BI files**

- [`powerbi/Teleco_Churn_Enterprise_v8.pbix`](powerbi/Teleco_Churn_Enterprise_v8.pbix) — main report
- [`powerbi/Teleco_Churn_Enterprise_v8.pbit`](powerbi/Teleco_Churn_Enterprise_v8.pbit) — companion template

> **Refresh note:** the report was built from SQL-exported CSV files stored locally on the author's machine. Opening the PBIX shows the existing visuals; refreshing the data requires updating the source paths in Power Query and re-exporting the query outputs. No credentials or raw customer records are included.

---

## 8. Business questions and verified answers

| # | Business question | Query | Verified answer |
|---|---|---|---|
| Q1 | How much revenue is lost in the first 90 days, and where? | [01_early_churn_revenue_leak.sql](sql/01_early_churn_revenue_leak.sql) | 56.21% churn in 0–3 months; 36,428.70 monthly charges lost in that bucket out of 139,130.85 total |
| Q2 | Which retained customers are ready to expand or at risk of downgrading? | [02_active_customer_segments.sql](sql/02_active_customer_segments.sql) | 428 Expansion Ready (avg monthly 99.60), 568 Downgrade Risk (avg monthly 23.17), 4,178 Passive/Stable |
| Q3 | Can we flag customers likely to be close to churn? | [03_pre_churn_risk_tiers.sql](sql/03_pre_churn_risk_tiers.sql) | 1,378 Pre-Churn, 1,324 Warning Zone, 2,472 Safe; Warning Zone holds more monthly charges (83,794.75) than Pre-Churn (74,519.15) |
| Q4 | Which commitment profiles produce early churn? | [04_acquisition_quality_by_contract_payment.sql](sql/04_acquisition_quality_by_contract_payment.sql) | Whole-base churn: month-to-month 42.71%, one-year 11.27%, two-year 2.83%. Dataset has no real acquisition-channel field |
| Q5 | What could annual conversion protect? | [05_contract_conversion_scenarios.sql](sql/05_contract_conversion_scenarios.sql) | 2,417 month-to-month accounts with Churn Score ≥ 60 hold 168,479 monthly charges; 20/30/40% scenarios protect 363,914.64 / 545,871.96 / 727,829.28 annually |
| Q6 | Which segments create lifetime value, and where is CLV lost? | [06_segment_clv_and_revenue_loss.sql](sql/06_segment_clv_and_revenue_loss.sql) | Estimated segment value 15,722,512.12; lost 3,391,705.04 (21.57%). Top segment accounts for 1,332,537.58 of lost CLV |
| Q7 | Which retention investments are financially justified? | [07_retention_roi_scenarios.sql](sql/07_retention_roi_scenarios.sql) | 30% scenario: 1,395,946.08 recovery, 56,070 investment, 1,339,876.08 modelled profit; aggregate ROI 23.90× |
| Q8 | What do low-value, short-tenure churners have in common? | [08_low_value_churn_patterns.sql](sql/08_low_value_churn_patterns.sql) | 857 churned customers have both CLTV and tenure below dataset averages; top 30 profile rows cover 716, led by month-to-month + fibre + electronic check with no add-on services |

### Q1 — Early churn is the sharpest lifecycle leak

| Tenure bucket | Customers | Churned | Churn rate | Monthly charges lost |
|---|---:|---:|---:|---:|
| Early (0–3 months) | 1,062 | 597 | **56.21%** | 36,428.70 |
| Mid (4–12 months) | 1,124 | 440 | 39.15% | 32,525.55 |
| Late (13+ months; labelled "12+" in the query) | 4,857 | 832 | 17.13% | 70,176.60 |
| **Total** | **7,043** | **1,869** | **26.54%** | **139,130.85** |

- The early bucket is the highest-rate problem; the late bucket loses more absolute revenue because it is much larger and carries higher average charges among churners (84.35 vs 61.02 in the early bucket).
- The highest-rate early-tenure cell is **month-to-month + electronic check**: 350 of 496 churned (70.56%).
- Only **39 of 597** early churners (6.53%) had `Tech Support = Yes`. This is consistent with an onboarding/activation hypothesis, but it does not prove causation — the dataset has no before-and-after usage trail.

### Q2 — The active base contains both growth and downgrade risk

| Active segment | Customers | Avg monthly charges | Avg churn score | Total monthly charges |
|---|---:|---:|---:|---:|
| Expansion Ready | 428 | 99.60 | 29.38 | 42,630.65 |
| Downgrade Risk | 568 | 23.17 | 70.73 | 13,160.25 |
| Passive / Stable | 4,178 | 62.52 | 49.41 | 261,194.85 |

Expansion Ready is 8.27% of the active base but holds 13.44% of active monthly charges. Passive/Stable is large (80.75%) — a low-cost engagement opportunity, though the data cannot tell us whether nudges would actually move them.

### Q3 — A simple risk score surfaces a large "Pre-Churn" group

- **Pre-Churn (0–60 days label):** 1,378 active customers, 74,519.15 monthly charges.
- **Warning Zone:** 1,324 active customers, 83,794.75 monthly charges.
- **Safe:** 2,472 active customers, 158,671.85 monthly charges.

The Warning Zone holds more revenue than Pre-Churn and offers more response time. The risk score is a transparent additive heuristic (contract, payment, tenure, churn score, engagement, internet service); the "0–60 days" label is a business label, not an observed time-to-churn measurement.

### Q4 — Commitment profile is a strong churn differentiator; acquisition channel is not in the data

- Whole-base churn by contract: **month-to-month 42.71%**, **one-year 11.27%**, **two-year 2.83%**.
- Within 0–3 months: month-to-month 58.05% (595 / 1,025), one-year 9.52% (2 / 21), two-year 0% (0 / 16 — small sample).
- Month-to-month + electronic check is the highest-revenue month-to-month payment cell (138,730.55 total monthly charges) and also has a high early-churn concentration.
- **Important:** the dataset does not contain an acquisition channel, CAC, or sales-touch field. "Channel/quality" conclusions are therefore proxies based on contract and payment behaviour, not proof about marketing channels.

### Q5 — Contract conversion could protect meaningful revenue, if the assumptions hold

- Scope: month-to-month customers with `Churn Score >= 60`, **without** an active-customer filter → 2,417 customers, 168,479 monthly charges.
- Scenario formula: `monthly revenue × conversion rate × 12 months × 0.9` (10% discount).
- Modelled annual protection: **363,914.64** (20%), **545,871.96** (30%), **727,829.28** (40%).
- Because the query includes churned accounts and assumes uniform conversion rates, treat these as illustrative scenarios and an upper-bound range. A production pilot should filter to active accounts and measure incremental conversion.

### Q6 — A small number of high-CLV segments account for a large share of lost value

- Estimated segment CLV = average monthly charges × average tenure for each contract × internet service × payment method segment.
- Total estimated segment value: **15,722,512.12**; value attributed to churned customers: **3,391,705.04** (**21.57%**).
- Largest-loss segment: **month-to-month + fibre optic + electronic check** — 1,307 customers, 789 churned (60.37%), estimated CLV 1,688.89 per customer, **1,332,537.58** lost. That is **39.29% of all estimated CLV lost** and 8.48% of total estimated segment value.

### Q7 — Retention ROI is concentrated; the model is assumption-sensitive

30% churn-reduction scenario (saving 30% of already-churned customers):

| Metric | Modelled result |
|---|---:|
| Customers saved (30% of 1,869) | 560.7 |
| Recovery (30% of lost CLTV × 0.6 realisation) | 1,395,946.08 |
| Investment (100 units per saved customer) | 56,070.00 |
| Modelled profit | 1,339,876.08 |
| Aggregate ROI (profit ÷ investment) | **23.90×** |
| Unweighted mean of segment ROI | 25.38× |
| Top segment's share of modelled profit | 41.35% |
| Top three segments' share of modelled profit | 59.63% |

All 34 churned segments show positive modelled profit at 100 units per saved customer, but the result is highly sensitive to cost per retained customer and the 60% realisation assumption. This is a prioritisation model, not evidence that spending will produce that return. The full 10%/20%/30% outputs are in the SQL file.

### Q8 — Low-value churn follows a repeatable profile

- Definition: churned customers with `CLTV` below the full-dataset average and `Tenure Months` below the full-dataset average → **857 customers**.
- The query returns the **top 30 profile groups** (contract × internet × payment × four service flags), covering **716 customers** (83.5% of the qualifying group).
- Top profile: month-to-month + fibre optic + electronic check + no Tech Support/Online Security/Online Backup/Device Protection — **221 customers**, average CLTV 3,097.18, average tenure 6.71 months.
- Customer-weighted averages across the 30 groups: **8.11 months** tenure, **3,201.56** CLTV. (The unweighted average of the 30 row-level averages is 9.11 months; use the weighted figure when describing customers.)

The pattern suggests an acquisition-quality hypothesis: certain low-commitment, low-engagement profiles churn quickly. Without CAC or acquisition-channel data, the dataset cannot prove these customers were unprofitable or "should never have been acquired."

---

## 9. Recommendations

| Priority | Recommendation | Evidence from analysis | Next step / guardrail |
|---|---|---|---|
| 1 | **Treat first-90-day activation as the primary churn lever** | 56.21% early churn; 70.56% in early month-to-month + electronic check; only 6.53% of early churners used Tech Support | Define a Day-14/Day-30 activation milestone, test onboarding and assisted-setup outreach for high-risk new accounts, measure 90-day retention vs a control group |
| 2 | **Run a named expansion and downgrade playbook for active accounts** | 428 Expansion Ready (avg monthly 99.60, churn score 29.38); 568 Downgrade Risk (avg monthly 23.17, churn score 70.73) | Start with Expansion Ready for upsell conversations and Downgrade Risk for proactive outreach; refresh segments monthly and track conversion/revenue retained |
| 3 | **Operationalise weekly risk tiers, starting with the Warning Zone** | 1,378 Pre-Churn and 1,324 Warning Zone; Warning Zone holds 83,794.75 monthly charges vs 74,519.15 in Pre-Churn | Assign service-level follow-up by tier; validate the heuristic against next-quarter churn before using it for budget decisions |
| 4 | **Pilot annual conversion on active high-risk month-to-month accounts** | 2,417 accounts / 168,479 monthly charges under the current filter; 30% scenario protects 545,871.96 annually before considering churn timing | Filter to active accounts, randomise offer vs control, test value-led messaging before discounting, measure incremental conversion net of discount |
| 5 | **Concentrate retention budget on high-CLV segments, with a cost ceiling** | Top segment accounts for 1,332,537.58 (39.29%) of estimated lost CLV; top segment drives 41.35% of modelled profit | Validate the 60% realisation and 100-unit cost assumptions with finance; set a cost-per-retained-customer ceiling and stop-loss rules |
| 6 | **Add acquisition-quality signals to CRM and lead scoring** | Top low-value churn profile: month-to-month + fibre + electronic check + no add-on services (221 customers, 6.71 months avg tenure) | Capture contract intent, payment preference, and service interest at acquisition; add CAC and channel fields; test whether a commitment score predicts 90-day retention |

---

## 10. Limitations and responsible use

- **Observational public sample, not a live company.** Findings describe this dataset; they should be validated against real CRM and billing data before operational use.
- **No time series.** `Tenure Months` is a snapshot, not month-by-month history, so trends, seasonality, and intervention timing cannot be tested.
- **No CAC, margin, acquisition channel, or offer-cost data.** "Low-value" and "acquisition quality" conclusions are proxies. The dataset cannot support claims that a customer was unprofitable or should never have been acquired.
- **Heuristics are not validated predictive models.** The Q2 segments, Q3 risk score, and Q8 thresholds are transparent rules. They need back-testing and calibration before production use.
- **The Q5 conversion query does not filter active customers.** Its 2,417 accounts and annual protection figures include already-churned records and are illustrative, not a forecast.
- **CLV is a proxy.** `avg monthly charges × avg tenure` ignores discounting, margin, expansion, and timing of churn.
- **ROI model assumptions dominate the answer.** A 60% realisation rate and 100 units per retained customer are planning assumptions, not observed costs. Results change materially if cost rises closer to 500 units.
- **Currency is unstated.** Amounts are shown without a currency symbol; do not present them as audited USD or INR.
- **Known label mismatch:** the 13+ month bucket is labelled "Late (12+ months)" in the query and source extract. This documentation uses "13+ months" for clarity.

More detail: [docs/methodology_and_caveats.md](docs/methodology_and_caveats.md) · [docs/metric_audit.md](docs/metric_audit.md)

---

## 11. Repository guide

```text
telecom-customer-churn-analysis/
├── README.md
├── .gitignore
├── kpi/
│   ├── README.md                  # KPI catalogue: definitions, scope, owners, sources
│   └── kpi_summary.csv            # Machine-readable KPI register
├── stakeholders/
│   └── README.md                  # Accountability map, decision rights, stakeholder briefs
├── product-analysis/
│   └── README.md                  # Product hypotheses, instrumentation, experiment backlog
├── dashboard/
│   └── previews/                  # 3 genuine screenshots from the v8 PBIX
├── powerbi/
│   ├── Teleco_Churn_Enterprise_v8.pbix
│   └── Teleco_Churn_Enterprise_v8.pbit
├── sql/
│   ├── README.md
│   ├── 01_early_churn_revenue_leak.sql
│   ├── 02_active_customer_segments.sql
│   ├── 03_pre_churn_risk_tiers.sql
│   ├── 04_acquisition_quality_by_contract_payment.sql
│   ├── 05_contract_conversion_scenarios.sql
│   ├── 06_segment_clv_and_revenue_loss.sql
│   ├── 07_retention_roi_scenarios.sql
│   └── 08_low_value_churn_patterns.sql
├── docs/
│   ├── data_dictionary.md
│   ├── methodology_and_caveats.md
│   └── metric_audit.md
└── data/
    └── README.md                  # Dataset provenance and fields; raw data excluded
```

- New to the project? Read the [methodology and caveats](docs/methodology_and_caveats.md), then open the [PBIX](powerbi/Teleco_Churn_Enterprise_v8.pbix).
- Reviewing the analysis? Start with the [SQL guide](sql/README.md).
- Checking a number? See the [metric audit](docs/metric_audit.md) and the [KPI reference](kpi/README.md).
- Mapping the decision? See the [stakeholder map](stakeholders/README.md).
- Looking for product opportunities? See the [product analysis lens](product-analysis/README.md).

---

## 12. Reproducibility

1. Obtain the IBM Telco Customer Churn dataset from its official/public distribution and confirm its current licence terms before use. Raw records are not included in this repository.
2. Load the data into a BigQuery table with the original column names (spaces and mixed case are supported with backticks in the SQL).
3. Replace `` `your_project.your_dataset.telco_customers` `` in each SQL file with your fully qualified table path.
4. Run the queries in numeric order. Export each result, or connect Power BI directly to the resulting tables.
5. Open [`powerbi/Teleco_Churn_Enterprise_v8.pbix`](powerbi/Teleco_Churn_Enterprise_v8.pbix). The report currently references local CSV exports in Power Query; update those paths to your exports and refresh. No credentials are embedded.
6. Reconcile your outputs with the verified figures in the [metric audit](docs/metric_audit.md) before drawing conclusions.
7. If you change assumptions (realisation rate, cost per retained customer, filters), label the outputs as a new scenario rather than mixing them with the figures above.

---

## Author

**Abhishek Kumar** — Business Analyst portfolio project

I am targeting Business Analyst roles with adjacent interests in Data, BI, Product, Business Operations, Customer Insights, and Analytics. This project demonstrates SQL analysis, commercial framing, dashboard storytelling, metric QA, and honest communication of model limits.

- GitHub: [@Abhish592](https://github.com/Abhish592)
- Project repository: [telecom-customer-churn-analysis](https://github.com/Abhish592/telecom-customer-churn-analysis)
