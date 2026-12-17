# Product analysis lens

This is a **hypothesis register**, not a product analytics study. The dataset is a customer snapshot with no event telemetry, funnel, support tickets, NPS/CSAT, acquisition channel, CAC, or margin. It can show **where** churn is concentrated and which profiles look high-value or high-risk. It cannot show **why** a customer left or whether a product change caused retention.

The purpose of this page is to keep the product angle honest: use the data to frame testable hypotheses, state what would count as evidence, and stop before the analysis becomes a story the dataset cannot support.

## What the data can and cannot support

| Question | Supported? | Why |
|---|---|---|
| Who churns early? | **Yes — observed** | Tenure and churn label are recorded; 56.21% churn in 0–3 months |
| Which contract/payment profiles are associated with churn? | **Yes — observed association** | Contract, payment method, and churn are recorded; month-to-month + electronic check is the highest-risk early cell |
| Which active customers look ready to expand or at risk of downgrading? | **Partly — heuristic** | Terciles and an additive risk score create transparent segments, not validated predictions |
| Did onboarding or support cause churn? | **No** | No before/after usage trail, contact reasons, or experiment assignment |
| Would a discount or annual-plan offer work? | **Not from this data** | Needs a randomised pilot with incremental conversion and net revenue |
| Which acquisition channel produces poor customers? | **No** | No channel, CAC, or margin field; contract/payment are proxies only |
| What is the true incremental ROI of retention spend? | **No** | The ROI is a scenario model with assumed realisation and cost per save |

## Hypothesis register

| ID | Opportunity | What the data shows | Hypothesis | Smallest useful test | Primary metric | Guardrail |
|---|---|---|---|---|---|---|
| P01 | First-90-day activation | 56.21% churn in 0–3 months; 70.56% in month-to-month + electronic check; only 6.53% of early churners used Tech Support | New customers who receive assisted setup and a plan/payment review in the first two weeks will retain better at 90 days | Offer a Day-0/Day-14 onboarding and assisted-setup path to high-risk new accounts, with a randomised control group | 90-day churn; activation milestone completion | Do not claim causation from the observational profile; track contact quality and avoid discounting as the default |
| P02 | Payment and plan-fit friction | Month-to-month + electronic check is the highest-risk early cell (70.56%, 350 of 496) | Payment friction or plan mismatch contributes to early churn; autopay or a plan review may reduce it | Test an autopay incentive plus a short plan review at Day 14 against the current journey | 90-day churn; autopay conversion | Finance must approve any fee or incentive change; payment-failure data is not in the dataset |
| P03 | Warning Zone outreach | 1,324 active customers in Warning Zone hold 83,794.75 monthly charges, more than the 74,519.15 in Pre-Churn | Earlier human outreach to Warning Zone customers may produce more retained revenue per contact than waiting for Pre-Churn | Compare a Warning-Zone-first queue with the current Pre-Churn-first queue for one cycle | Saves; revenue retained; cost per save | Protect capacity; do not reallocate the entire team before the test reads out |
| P04 | Expansion Ready | 428 active customers, 8.27% of the active base, holding 13.44% of active monthly charges; average monthly charge 99.60 | A value review can increase expansion or protect revenue among high-value, low-risk customers | CSM-led value review versus self-serve plan information, measured over one quarter | Expansion rate; revenue per account; churn | Do not upsell customers who are high-risk; check margin before incentives |
| P05 | Downgrade Risk | 568 active customers with low value, high risk, and low engagement; average churn score 70.73; average monthly charge 23.17 | Right-sizing or a save offer can reduce churn without destroying margin | Proactive outreach offering a plan review and a lower-cost option versus control | Churn; revenue retained; margin | Avoid subsidising accounts that are structurally unprofitable |
| P06 | Annual contract conversion | 2,417 month-to-month accounts with Churn Score ≥ 60 hold 168,479 monthly charges; the 30% scenario protects 545,871.96 annually | A value-led annual-plan offer can improve retention among high-risk month-to-month customers | Randomised offer versus control, filtered to **active** accounts; measure incremental conversion and retention net of discount | Conversion; 12-month retention; net revenue | The current scenario includes churned accounts and assumes a uniform conversion rate; do not treat it as a forecast |
| P07 | Acquisition fit | 857 churned customers have both CLTV and tenure below the full-base averages; the top profile is month-to-month + fibre + electronic check + no add-on services (221 customers, 6.71 months average tenure) | Capturing commitment intent and service needs at acquisition can improve 90-day retention | Add a short commitment/needs questionnaire to acquisition and compare cohorts; do not deny service | 90-day churn; CAC payback once CAC exists | The dataset has no CAC or channel; “low-value” is a proxy, not proof of unprofitability |

## What each hypothesis would need

| Hypothesis | Data we have | Data we would need | Decision it could unlock |
|---|---|---|---|
| P01 activation | Tenure, churn, services, charges | Activation events, onboarding completion, time-to-first-value, support contacts | Whether to scale assisted setup |
| P02 payment friction | Payment method, contract, churn | Payment failures, autopay status, billing contacts, offer exposure | Whether to change the payment journey |
| P03 Warning Zone | Risk score, charges, churn label | Contact attempts, contact outcome, save offers, capacity | How to allocate the outreach queue |
| P04 expansion | Segment, charges, churn score | Upgrade/downgrade events, ARPA, margin, sales touches | Whether a value review pays for itself |
| P05 downgrade | Segment, charges, churn score | Plan changes, save offers, margin, reason codes | Whether to right-size or defend revenue |
| P06 contract conversion | Contract, churn score, charges | Offer assignment, conversion, discount, renewal, incremental retention | Whether an annual-plan pilot is worth scaling |
| P07 acquisition fit | Contract, payment, services, CLTV, tenure | Acquisition channel, CAC, lead source, intent survey, margin | Whether to change targeting or screening |

## Instrumentation backlog

| Priority | Event or field | Why it matters | Owner |
|---|---|---|---|
| 1 | Acquisition channel and CAC | Separates acquisition quality from onboarding quality; enables payback analysis | Marketing + Finance |
| 2 | Activation milestones (Day 0, 7, 14, 30) | Turns the early-churn observation into a measurable product funnel | Product + Data |
| 3 | Payment failures and autopay status | Tests the payment-friction hypothesis behind the electronic-check cell | Billing + Data |
| 4 | Support contacts, reasons, and resolution | Tests whether assisted setup or support is reaching the right customers | Support + Data |
| 5 | Plan changes and upgrade/downgrade events | Measures expansion and downgrade behaviour, not just the snapshot segment | Product + Data |
| 6 | Cancellation reason and save outcome | Separates avoidable from unavoidable churn; measures save quality | Retention Ops + Data |
| 7 | NPS/CSAT and contact quality | Adds the customer-voice dimension the current data lacks | Customer Experience |
| 8 | Experiment assignment and exposure | Makes causal claims possible and prevents post-hoc storytelling | Data / BI |

## Suggested experiment sequence

1. **Fix measurement first.** Add activation, payment-failure, support-contact, and acquisition fields before scaling a retention programme.
2. **Run the early-activation test (P01/P02).** It addresses the largest churn pool and the highest-risk early cell.
3. **Test the Warning Zone queue (P03).** It is the fastest way to learn whether earlier outreach beats waiting for Pre-Churn.
4. **Pilot annual conversion on active accounts (P06).** Use a randomised offer and measure net revenue, not gross protection.
5. **Build expansion and downgrade playbooks (P04/P05).** Run them only after the measurement layer can attribute outcomes.
6. **Test acquisition fit (P07).** Add commitment and needs signals before changing targeting.

## Product guardrails

- **Do not confuse a segment with a causal explanation.** Month-to-month + electronic check is a profile, not a proven reason for churn.
- **Do not call a heuristic a model.** The Q2 segments and Q3 tiers are transparent rules; they have not been back-tested or calibrated.
- **Do not quote scenario output as a forecast.** K19–K21 are assumption-driven; the 30% conversion and 60% realisation inputs drive the answer.
- **Do not optimise for saves alone.** Track revenue retained, cost per save, margin, and customer experience together.
- **Do not use the dataset to judge people.** Country, gender, and age are not product levers in this analysis; the published queries do not build targeting on them.
- **Do not skip the control group.** Observational profiles can generate hypotheses, but only a controlled test can support a product decision.

## Related files

- [KPI reference](../kpi/README.md) — definitions, scope, and verified values
- [Stakeholder map](../stakeholders/README.md) — who owns each decision
- [Metric audit](../docs/metric_audit.md) — full reconciliation and caveats
- [Methodology and caveats](../docs/methodology_and_caveats.md) — analytical flow and limitations
