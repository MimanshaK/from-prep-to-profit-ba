# From Prep to Profit: La Chambre Royale
## Final Business Analysis & Analytics Project Report

**Project Type:** Simulated Business Analyst / Business Analytics portfolio case study  
**Scenario:** Fictional 60-seat contemporary continental restaurant with Indian influences (8 dishes, 15 ingredients)  
**Period:** Baseline W1–W4 (19 Oct–15 Nov 2026) | Pilot W5–W8 (16 Nov–13 Dec 2026)  
**Stack:** BigQuery SQL, Power BI (3 pages), Excel, draw.io  
**Author:** Mimansha Kalpasi

> **Simulation Notice:** All data, stakeholder inputs, and outcomes are simulated for portfolio demonstration. Results do not establish real-world causality or verified financial savings.

## 1. Headline KPIs (Simulated)

| KPI | Baseline (W1–W4) | Pilot (W5–W8) | Change |
|---|---:|---:|---:|
| Food Cost % (target ≤ 30.0%) | 34.86% | 30.44% | -4.42 pp (W7: 29.8%, W8: 29.1%) |
| Waste Cost | ₹68,445.56 | ₹13,034.14 | -81.0% |
| Waste % of Purchases | 16.13% | 3.50% | -12.63 pp |
| Receiving Short-Weight Loss | ₹9,259.80 | ₹747.53 | -91.9% |
| Scale-Check Coverage | 41% | 91% | +50 pp (association only) |
| Excess Trim (8 perishables) | 70.57 kg | 15.76 kg | -77.7% |
| Yield Gap vs. Standard | -6.97 pp | -1.71 pp | +5.26 pp |
| True Stock-Outs (`GR-01`) | 22 | 3 | -86.4% |

## 2. Key Findings & Bridge

- **Waste drivers:** Salmon Fillet was the largest overall waste contributor across the 8-week study at ₹28,923 (~35.5% of ₹81,480 total waste; ₹24,978 Baseline + ₹3,945 Pilot). Spoilage/FIFO remained 49.0% of pilot waste; over-prep was 27% (₹3,517 vs. ₹6,901 baseline).
- **POS audit:** Four Baseline POS rows totaling ₹2,940.00 had mismatched `is_86_flagged` tags and were excluded from `GR-01`.
- **Food cost bridge:** Waste (-4.54 pp) and short-weight (-0.70 pp) outweighed `Other Purchases` (+0.81 pp), netting -4.42 pp. `Other Purchases` (~₹11.5k) remains an unreconciled bridge item.
- **Cost of inaction (scenario):** Baseline purchases were ₹59,185.27 above the 30.0% target-implied spend.

## 3. Recommendations & Governance

- **R1–R5:** Demand-based prep guides, FIFO/date labeling, prioritized scale checks, enforced POS reason codes, and a Monday 15-minute KPI review.
- **Artifacts:** BRD, Business Rules, User Stories, RTM, RAM, UAT Plan, Risk Register, Change Management Plan, As-Is/To-Be maps, BigQuery SQL, and 3-page Power BI dashboard (Executive Overview, Waste & Receiving, Prep & Kitchen Ops).