# From Prep to Profit: La Chambre Royale

**A Business Analyst case study on food cost and food waste in a restaurant kitchen, built by a former chef.**

> **Simulated case study.** La Chambre Royale is a fictional restaurant. All data, stakeholder input, observations, and results in this repository are simulated for portfolio purposes. No real business and no real interviews are involved.

## In three sentences

La Chambre Royale, a fictional 60-seat restaurant with a small delivery arm, has food cost above its 30% target and no clear view of where ingredients are lost between purchase and sale. Acting as the Business Analyst, I framed the problem, mapped the kitchen process as it runs today and as it should run, defined a small set of KPIs, and built a simulated 8-week dataset to compare a 4-week baseline with a 4-week pilot of simple controls. I designed the process and the data using what I learned running real kitchen operations.

## Headline results (simulated)

- **Net sales:** ₹2,438,730.00
- **Purchases:** ₹796,167.04 (used as a COGS proxy)
- **Total waste:** ₹81,479.70

| Metric | Baseline (W1–W4) | Pilot (W5–W8) | Improvement |
|---|---:|---:|---:|
| Food Cost % (target ≤ 30.0%) | 34.86% | 30.44% | -4.42 pp |
| Waste Cost | ₹68,445.56 | ₹13,034.14 | 81.0% reduction |
| Receiving Short-Weight Loss | ₹9,259.80 | ₹747.53 | 91.9% reduction |
| Excess Trim (8 perishables) | 70.57 kg | 15.76 kg | 77.7% reduction |
| True Stock-outs | 22 | 3 | 86.4% reduction |

Food cost fell below 30.0% in Week 7 (29.8%) and Week 8 (29.1%). Four Baseline POS rows had mismatched `is_86_flagged` tags (₹2,940.00) and were audited separately.

## Project status

| Area | Status | Repository location |
|---|---|---|
| Business context, scope, and stakeholders | Complete — Portfolio Artifact | `01_business_context/` |
| KPI dictionary (5 KPIs + 1 guardrail) | Complete — Portfolio Artifact | `01_business_context/kpi_dictionary.docx` |
| Elicitation approach | Complete — Portfolio Artifact | `01_business_context/` |
| As-Is and To-Be process maps | Complete — Portfolio Artifact | `04_process_maps/` |
| Simulated dataset, dictionary, assumptions | Complete — Portfolio Artifact | `02_data/` |
| SQL analysis and findings | Complete — Portfolio Artifact | `03_analysis/` |
| Three-page Power BI dashboard | Complete — Portfolio Artifact | `06_dashboard/` |
| BRD, rules, stories, RTM, RAM, UAT, risks, change plan | Complete — Portfolio Artifact | `05_requirements/` |
| Final report | Complete — Portfolio Artifact | `07_final_report/final.md` |

## Key limitations

- Simulated data; no physical stock counts (purchases act as COGS proxy).
- `Other Purchases` bridge gap (~₹11.5k) remains an unreconciled bridge item; Waste % of Purchases (16.13% -> 3.50%) is verified against `03_analysis/results/` exports.
- `waste_log` mixes `kg` and `litre` units; prep log covers 8 perishables.
- Scale-check and pilot comparisons show association, not proven causation.

## Connect

- **Email:** mimansha2kalpasi@gmail.com
- **LinkedIn:** [Mimansha Kalpasi](https://www.linkedin.com/in/mimansha-kalpasi-541956167/)
- **GitHub:** [MimanshaK](https://github.com/MimanshaK) 