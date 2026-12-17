# KPI reference — verified metrics, definitions and ownership

This folder is the single catalogue of the verified KPIs used in this case study. It connects each metric to its **definition**, **scope**, **evidence type**, **primary stakeholder**, and **source query**. It is a companion to the [metric audit](../docs/metric_audit.md), not a replacement for it.

> **Read this first**
> - All values were recomputed from the public dataset or reconciled against the Power BI exports. Where the v8 PBIX narrative differs, the README and [metric audit](../docs/metric_audit.md) are authoritative.
> - **Currency units:** the source data carries no currency label; amounts are shown as *currency units*, not as a currency.
> - **Stakeholders are target roles** in a typical subscription business, not named people or an actual client organisation.
> - **Product hypotheses** are kept in the separate [product analysis lens](../product-analysis/README.md) and are labelled as hypotheses, not findings.

## Evidence types used below

| Label | Meaning | Examples |
|---|---|---|
| **Observed / derived** | Direct count, sum, ratio, or group-by from the dataset | Churn rate, tenure-bucket churn, monthly charges lost, contract churn |
| **Heuristic** | Transparent rule-based segment or score; not a validated predictive model | Active-base segments (Q2), Pre-Churn risk tiers (Q3) |
| **Modelled proxy / scenario** | Assumption-driven estimate; not a forecast or observed outcome | CLV proxy (Q6), conversion scenarios (Q5), retention ROI (Q7) |

## A. Outcome and lifecycle KPIs

| ID | KPI | Definition & scope | Verified value | Evidence | Primary stakeholder | Source |
|---|---|---|---|---|---|---|
| K01 | Total customers | `COUNT(*)`; all rows, one per `CustomerID` | **7,043** | Observed / derived | Data / BI & Analytics | [metric audit](../docs/metric_audit.md), [data notes](../data/README.md) |
| K02 | Churned customers | `Churn Value = 1`; all rows | **1,869** | Observed / derived | CRO / Head of Retention | [metric audit](../docs/metric_audit.md) |
| K03 | Active customers | `Churn Value = 0`; all rows | **5,174** | Observed / derived | Retention / Customer Success Ops | [metric audit](../docs/metric_audit.md) |
| K04 | Overall churn rate | Churned ÷ total customers = 1,869 ÷ 7,043 | **26.54%** | Observed / derived | CRO / Head of Retention | [metric audit](../docs/metric_audit.md) |
| K05 | Early-tenure churn (0–3 months) | `Tenure Months <= 3`; churned ÷ bucket customers | **56.21%** (597 ÷ 1,062) | Observed / derived | Product & Onboarding Lead | [01_early_churn_revenue_leak.sql](../sql/01_early_churn_revenue_leak.sql) |
| K06 | Mid-tenure churn (4–12 months) | `Tenure Months` 4–12 | **39.15%** (440 ÷ 1,124) | Observed / derived | Retention / Customer Success Ops | [01_early_churn_revenue_leak.sql](../sql/01_early_churn_revenue_leak.sql) |
| K07 | Late-tenure churn (13+ months) | `Tenure Months > 12`; labelled "Late (12+ months)" in the SQL | **17.13%** (832 ÷ 4,857) | Observed / derived | Retention / Customer Success Ops | [01_early_churn_revenue_leak.sql](../sql/01_early_churn_revenue_leak.sql) |
| K08 | Monthly charges lost to churn | `SUM(Monthly Charges)` for churned customers; all churned | **139,130.85** currency units (early 36,428.70 · mid 32,525.55 · late 70,176.60) | Observed / derived | CRO / Finance | [01_early_churn_revenue_leak.sql](../sql/01_early_churn_revenue_leak.sql) |
| K09 | Early high-risk cell | Month-to-month + electronic check, tenure 0–3 months | **70.56%** churn (350 ÷ 496); **23,928.50** monthly charges lost | Observed / derived | Product & Onboarding Lead | [01_early_churn_revenue_leak.sql](../sql/01_early_churn_revenue_leak.sql) |
| K10 | Early churners using Tech Support | Early churners with `Tech Support = Yes` | **6.53%** (39 ÷ 597) | Observed / derived | Product & Onboarding Lead; Customer Support | [01_early_churn_revenue_leak.sql](../sql/01_early_churn_revenue_leak.sql) |
| K11 | Contract churn rates (whole base) | Whole-base churn by contract: month-to-month / one year / two year | **42.71%** (1,655 ÷ 3,875) · **11.27%** (166 ÷ 1,473) · **2.83%** (48 ÷ 1,695) | Observed / derived | CRO / Head of Retention | [04_acquisition_quality_by_contract_payment.sql](../sql/04_acquisition_quality_by_contract_payment.sql) |
| K12 | Early-tenure churn by contract | Tenure 0–3 months, by contract | Month-to-month **58.05%** (595 ÷ 1,025) · One year **9.52%** (2 ÷ 21) · Two year **0.00%** (0 ÷ 16, small sample) | Observed / derived | Product & Onboarding Lead | [04_acquisition_quality_by_contract_payment.sql](../sql/04_acquisition_quality_by_contract_payment.sql) |

## B. Segment, risk and model KPIs

| ID | KPI | Definition & scope | Verified value | Evidence | Primary stakeholder | Source |
|---|---|---|---|---|---|---|
| K13 | Expansion Ready | Active only; High Value + Low Risk + High Engagement (NTILE terciles; engagement ≥ 3 of six services) | **428** customers · avg monthly **99.60** · total monthly **42,630.65** · **8.27%** of active base / **13.44%** of active monthly charges | Heuristic | Retention / CS Ops; Product | [02_active_customer_segments.sql](../sql/02_active_customer_segments.sql) |
| K14 | Downgrade Risk | Active only; Low Value + High Risk + Low Engagement | **568** customers · avg monthly **23.17** · total monthly **13,160.25** · avg churn score **70.73** | Heuristic | Retention / CS Ops | [02_active_customer_segments.sql](../sql/02_active_customer_segments.sql) |
| K15 | Passive / Stable | Active only; all other active customers | **4,178** customers · avg monthly **62.52** · total monthly **261,194.85** · **80.75%** of active base | Heuristic | Retention / CS Ops | [02_active_customer_segments.sql](../sql/02_active_customer_segments.sql) |
| K16 | Pre-Churn tier | Active only; additive risk score ≥ 7 (labelled "0–60 Days" in the query) | **1,378** customers · monthly charges **74,519.15** · avg churn score **53.44** · avg CLTV **4,105.80** | Heuristic | Retention / CS Ops | [03_pre_churn_risk_tiers.sql](../sql/03_pre_churn_risk_tiers.sql) |
| K17 | Warning Zone | Active only; risk score 4–6 | **1,324** customers · monthly charges **83,794.75** · avg churn score **52.84** · avg CLTV **4,417.07** | Heuristic | Retention / CS Ops | [03_pre_churn_risk_tiers.sql](../sql/03_pre_churn_risk_tiers.sql) |
| K18 | Safe | Active only; risk score ≤ 3 | **2,472** customers · monthly charges **158,671.85** · avg churn score **46.77** · avg CLTV **4,745.16** | Heuristic | Retention / CS Ops | [03_pre_churn_risk_tiers.sql](../sql/03_pre_churn_risk_tiers.sql) |
| K19 | 30% contract-conversion scenario | Month-to-month, `Churn Score >= 60`, **no active filter**; monthly revenue 168,479.00; formula `monthly revenue × rate × 12 × 0.9` (10% discount) | **545,871.96** annual protection (20%: 363,914.64 · 40%: 727,829.28) | Modelled scenario | CRO / Finance | [05_contract_conversion_scenarios.sql](../sql/05_contract_conversion_scenarios.sql) |
| K20 | Estimated CLV lost to churn | Segment CLV proxy = avg monthly charges × avg tenure; all churned customers | **3,391,705.04** (**21.57%** of 15,722,512.12 estimated segment value); top segment month-to-month + fibre optic + electronic check: **1,332,537.58** (39.29% of lost CLV; 1,307 customers / 789 churned, 60.37%) | Modelled proxy | Finance / FP&A; CRO | [06_segment_clv_and_revenue_loss.sql](../sql/06_segment_clv_and_revenue_loss.sql) |
| K21 | Retention ROI (30% scenario) | Churned customers; save 30%; recovery = lost CLTV × 30% × 60% realisation; investment = saved customers × 100 currency units | **23.90×** aggregate (profit **1,339,876.08** ÷ investment **56,070.00**; recovery **1,395,946.08**; 560.7 customers saved); unweighted mean of 34 segment ROIs **25.38×** | Modelled scenario | Finance / FP&A; CRO | [07_retention_roi_scenarios.sql](../sql/07_retention_roi_scenarios.sql) |
| K22 | Low-value churners | Churned with CLTV and tenure below full-base averages; top 30 profiles by customer count | **857** qualifying; top 30 profile rows cover **716**; top profile **221** customers, avg CLTV **3,097.18**, avg tenure **6.71** months; customer-weighted across 30 rows: **8.11** months / **3,201.56** CLTV | Observed / derived | Marketing / Acquisition Lead; Product & Onboarding | [08_low_value_churn_patterns.sql](../sql/08_low_value_churn_patterns.sql) |

## Stakeholders at a glance

| Stakeholder | Decisions they own | KPIs to see first | Full brief |
|---|---|---|---|
| CRO / Head of Retention | Retention budget, target, pilot approval | K02–K04, K08, K11, K19–K21 | [Stakeholder map](../stakeholders/README.md#stakeholder-briefs) |
| Retention / Customer Success Ops | Weekly outreach lists, tier service levels | K02–K04, K06–K08, K13–K18 | [Stakeholder map](../stakeholders/README.md#stakeholder-briefs) |
| Product & Onboarding Lead | Onboarding, plan/payment experience, product experiments | K05, K09, K10, K12–K14, K22 | [Stakeholder map](../stakeholders/README.md#stakeholder-briefs) |
| Customer Support / Service Ops | Assisted setup, support outreach | K09, K10 | [Stakeholder map](../stakeholders/README.md#stakeholder-briefs) |
| Marketing / Acquisition Lead | Acquisition targeting, channel tests | K11, K12, K22 | [Stakeholder map](../stakeholders/README.md#stakeholder-briefs) |
| Finance / FP&A | Assumption sign-off, budget envelope | K08, K19–K21 | [Stakeholder map](../stakeholders/README.md#stakeholder-briefs) |
| Data / BI & Analytics | Metric definitions, QA, refresh | All K01–K22 | [Stakeholder map](../stakeholders/README.md#stakeholder-briefs) |

## Product analysis lens

Product analysis is included only where the data can genuinely support it:

- **Early-lifecycle churn (K05, K09, K10):** 56.21% churn in 0–3 months and only 6.53% Tech Support adoption among early churners point to an **onboarding/activation hypothesis** — not proof that support or onboarding caused churn.
- **Plan and payment experience (K09, K11, K12):** month-to-month + electronic check is the highest-risk early cell (70.56%). This suggests testing payment and plan-fit experiences, with a control group.
- **Segment-level product moves (K13, K14, K22):** Expansion Ready and Downgrade Risk are heuristics for product-led growth and save journeys; the low-value profile points to acquisition/onboarding fit questions.
- **What is missing:** no usage telemetry, feature events, support tickets, NPS/CSAT, acquisition channel, or CAC. The [product analysis lens](../product-analysis/README.md) lists the hypotheses, instrumentation, and experiments to run next.

## Files in this folder

- [`README.md`](README.md) — this KPI catalogue
- [`kpi_summary.csv`](kpi_summary.csv) — machine-readable version with stakeholder, decision, product lens, and source fields
- [`../stakeholders/README.md`](../stakeholders/README.md) — accountability map, stakeholder briefs, handoff rules
- [`../product-analysis/README.md`](../product-analysis/README.md) — product hypotheses, instrumentation, experiment backlog
- [`../docs/metric_audit.md`](../docs/metric_audit.md) — full verified figures and reconciliation notes

## Maintenance rule

When a SQL file, metric definition, or model assumption changes, update the metric audit first, then this catalogue and `kpi_summary.csv`. Do not overwrite a scenario label with a fact; add a new scenario name instead.
