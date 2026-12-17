# Stakeholder map and decision rights

This map makes the analysis answerable to the roles that would own each decision in a subscription business. The roles are **target personas**, not named people or an actual client organisation. KPI IDs refer to the [KPI reference](../kpi/README.md); every figure is tied to the [metric audit](../docs/metric_audit.md).

## How to read this

- **Accountable** means the role owns the decision and the outcome.
- **Consulted** means the role must review the evidence or assumptions before the decision.
- **Informed** means the role receives the result and the refresh.
- **Observed** means a count, sum, or ratio from the dataset. **Heuristic** means a transparent rule, not a validated model. **Modelled** means an assumption-driven scenario, not a forecast.

## Accountability map

| Stakeholder | Decisions owned | KPIs to see first | Cadence | What they need from the analysis | Guardrail |
|---|---|---|---|---|---|
| **CRO / Head of Retention** | Retention target, budget envelope, pilot approval, save-spend trade-offs | K02–K04, K08, K11, K19–K21 | Monthly and quarterly | Churn baseline, revenue lost, contract mix, scenario range, cost per retained customer | Do not present the 23.90× ROI as a forecast; Finance must sign off the assumptions |
| **Retention / Customer Success Ops** | Weekly outreach list, tier service levels, save offers, team capacity | K02–K04, K06–K08, K13–K18 | Weekly | Ranked lists, tier definitions, contact capacity, save definition, refresh date | Q2/Q3 segments are heuristics; validate against next-period churn before budget use |
| **Product & Onboarding Lead** | Onboarding journey, plan and payment experience, product experiments | K05, K09, K10, K12–K14, K22 | Sprint and monthly | Early-life churn evidence, payment/plan profiles, experiment design, guardrails | Association is not causation; no product claim without a control group |
| **Customer Support / Service Ops** | Assisted setup, support outreach, contact reasons and quality | K09, K10 | Weekly | Early-churn profile, Tech Support adoption, contact outcome, queue capacity | Low support adoption is a signal, not proof that support caused churn |
| **Marketing / Acquisition Lead** | Acquisition targeting, channel tests, lead scoring, commitment screening | K11, K12, K22 | Monthly | Contract/payment proxies, low-value profiles, data gaps, test design | The dataset has no acquisition channel or CAC; do not call a customer unprofitable |
| **Finance / FP&A** | Assumption sign-off, budget envelope, cost ceiling, realisation rate | K08, K19–K21 | Quarterly | Observed vs modelled split, sensitivity, cost per save, downside case | The ROI model is a prioritisation tool, not evidence that spend will return |
| **Data / BI & Analytics** | Metric definitions, QA, refresh, dashboard versioning | All K01–K22 | Every release | Metric audit, source mapping, reconciliation, change log | Freeze definitions during a reporting cycle; publish changes explicitly |

## Decision rights

| Decision | Accountable | Consulted | Informed | Evidence required |
|---|---|---|---|---|
| Set the annual retention target | CRO / Head of Retention | Finance, Data / BI | Retention Ops, Product | K04 baseline, K02/K08 trend, segment mix, capacity |
| Approve the retention budget and pilot | CRO / Head of Retention | Finance, Retention Ops | Product, Data / BI | K08, K19–K21 with sensitivity and cost ceiling |
| Prioritise the weekly outreach list | Retention / CS Ops | Data / BI, CRO | Product, Support | K13–K18 tier definitions, capacity, contact outcomes |
| Change onboarding, plan, or payment experience | Product & Onboarding Lead | CRO, Support, Data / BI | Finance, Marketing | K05, K09, K10, K12; experiment design and guardrails |
| Launch an acquisition or channel test | Marketing / Acquisition Lead | Finance, Data / BI, Product | CRO, Sales | K11, K12, K22; channel/CAC fields or an explicit data gap |
| Certify a KPI definition | Data / BI & Analytics | Business owner, Finance | All users | Metric audit, SQL source, reconciliation, scope note |
| Approve scenario assumptions | Finance / FP&A | CRO, Data / BI | Product, Marketing | K19–K21; observed inputs separated from assumptions |
| Publish a dashboard refresh | Data / BI & Analytics | Metric owner | All users | Refreshed source, QA check, version note |

## Stakeholder briefs

### CRO / Head of Retention

**Owns:** the retention number, the budget, and the choice between competing save programmes.

**Start with:** K04 (26.54% overall churn), K08 (139,130.85 monthly charges lost), K11 (contract churn 42.71% / 11.27% / 2.83%), K19–K21 (scenario range and ROI).

**Questions to ask:**
- Is churn concentrated in a lifecycle stage or spread across the base?
- How much monthly revenue is attached to churned customers, and which segments carry it?
- What is the downside case if the realisation rate or cost per save is worse than assumed?
- Which pilot can be stopped cheaply if the leading indicator does not move?

**Decision rule:** approve a pilot only when the target segment, success metric, cost ceiling, and stop rule are written down.

### Retention / Customer Success Ops

**Owns:** the weekly outreach list, tier service levels, and the operational definition of a save.

**Start with:** K02–K04, K06–K08, K13–K18.

**Questions to ask:**
- Who should be contacted first: Pre-Churn or Warning Zone?
- How many contacts can the team actually make this week?
- What counts as a save, and how will it be measured after 30 and 90 days?
- Are the tiers stable enough to use for weekly capacity planning?

**Decision rule:** use the tiers as a prioritisation aid, not as a prediction. Track contact outcome and refresh the segments monthly.

### Product & Onboarding Lead

**Owns:** the first-90-day experience, plan fit, payment experience, and product experiments.

**Start with:** K05 (56.21% early churn), K09 (70.56% month-to-month + electronic check), K10 (6.53% Tech Support adoption among early churners), K12–K14, K22.

**Questions to ask:**
- Is the early-churn problem concentrated in a plan, payment method, or service mix?
- Which onboarding moment is most likely to change behaviour?
- What is the smallest test that can separate a real effect from selection?
- What would we do differently if the test shows no effect?

**Decision rule:** treat the product lens as a hypothesis register. Do not claim that onboarding, support, or plan design caused churn without an experiment.

### Customer Support / Service Ops

**Owns:** assisted setup, support outreach, contact reasons, and service quality.

**Start with:** K09 and K10.

**Questions to ask:**
- Are early churners reaching support before they leave?
- What contact reasons are missing from the data?
- Would assisted setup be offered to all new high-risk accounts or only those who ask?
- How will we avoid measuring support adoption as if it were the cause of retention?

**Decision rule:** run assisted setup as a bounded pilot with a control group and a clear contact script.

### Marketing / Acquisition Lead

**Owns:** acquisition targeting, channel tests, lead scoring, and the commitment signal captured at acquisition.

**Start with:** K11, K12, K22.

**Questions to ask:**
- Which acquisition profiles look expensive to retain?
- Are contract and payment behaviour usable proxies for acquisition intent?
- What channel and CAC fields are missing, and who can supply them?
- Can a short commitment or needs questionnaire improve 90-day retention without shrinking the funnel too much?

**Decision rule:** do not call a segment “unprofitable” without CAC and margin. Test screening or messaging, not exclusion.

### Finance / FP&A

**Owns:** assumption sign-off, the budget envelope, the cost ceiling, and the difference between observed and modelled value.

**Start with:** K08, K19–K21.

**Questions to ask:**
- Which inputs are observed, and which are assumptions?
- What happens at a cost of 300 or 500 currency units per retained customer?
- Is the recovery gross or net of discount and operating cost?
- What is the payback period, and what is the downside case?

**Decision rule:** certify the scenario assumptions before any number leaves the analysis. Label every scenario with its formula and scope.

### Data / BI & Analytics

**Owns:** definitions, QA, refresh, dashboard versioning, and the audit trail.

**Start with:** all K01–K22, plus the [metric audit](../docs/metric_audit.md) and [data dictionary](../docs/data_dictionary.md).

**Questions to ask:**
- Is the denominator correct for this KPI?
- Does the dashboard use the same filter as the SQL?
- Is the PBIX refreshed from the latest export?
- Has the definition changed since the last release?

**Decision rule:** publish the definition, scope, and source with the number. If a definition changes, version it rather than silently replacing the old value.

## Handoff rules

1. **Definition first.** Every KPI handoff includes the definition, scope, denominator, source query, and refresh date.
2. **Label the evidence.** Use *observed*, *heuristic*, or *modelled* in the handoff. Never let a scenario inherit the authority of an observed metric.
3. **Keep the active-base filter visible.** K13–K18 are active-customer views. K19 is a portfolio-level scenario without an active filter.
4. **Do not circulate raw records.** Share aggregates, segment lists, and the PBIX; raw customer data stays out of the repository and chat.
5. **Refresh on a cadence.** Weekly for outreach, monthly for retention review, quarterly for budget and scenario sign-off.
6. **Escalate definition conflicts to Data / BI.** Business owners propose; Data / BI certifies; Finance signs off on money metrics.

## What this map does not claim

- It does not describe a real client's org chart or decision rights.
- It does not prove that any stakeholder acted on these recommendations.
- It does not turn the heuristic tiers into production risk scores.
- It does not make the ROI model a forecast.
