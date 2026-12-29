# Business Requirements Document (BRD)
## From Prep to Profit: La Chambre Royale

**Project:** Food Cost and Food Waste Control  
**Document Version:** 1.1  
**Status:** Complete — Portfolio Artifact  
**Author:** Mimansha Kalpasi  
**Project Type:** Simulated Business Analyst Case Study

---

## 1. Business Requirements

| Requirement ID | Business Requirement | Business Value | Priority |
|---|---|---|---|
| BR-01 | Monitor Food Cost % against the 30.0% target (Purchases / Net Sales × 100). | Improve cost visibility and profitability control. | Must Have |
| BR-02 | Identify and quantify food waste by reason code and ingredient. | Isolate major sources of cost leakage. | Must Have |
| BR-03 | Detect shortages between invoiced and received quantities during receiving. | Reduce losses from short-weight deliveries. | Must Have |
| BR-04 | Improve prep planning using historical demand and standard yields. | Reduce over-prep and excess trim. | Must Have |
| BR-05 | Monitor stock-outs alongside waste reduction and audit POS `is_86_flagged` mismatches. | Protect menu availability and reporting integrity. | Must Have |
| BR-06 | Compare Baseline (W1–W4) and Pilot (W5–W8) performance in a consolidated dashboard. | Support timely, evidence-based decisions. | Must Have |

---

## 2. Business Context

La Chambre Royale is a fictional 60-seat restaurant with a small delivery arm (8 dishes, 15 ingredients, 56 days: Baseline 19 Oct–15 Nov 2026; Pilot 16 Nov–13 Dec 2026). All data, stakeholder perspectives, and results are simulated for portfolio purposes.

---

## 3. Business Objectives

- Establish measurable Baseline vs. Pilot KPIs.
- Track Food Cost % toward ≤ 30.0% (met in simulated Weeks 7 at 29.8% and 8 at 29.1%, though the 4-week Pilot average remained 30.44%).
- Quantify waste, receiving shortages, prep trim/yield gaps, and stock-outs.
- Audit data-quality exceptions (including 4 Baseline POS rows totaling ₹2,940.00 with mismatched `is_86_flagged` tags).

---

## 4. Scope

### 4.1 In Scope
Food Cost %, waste cost/share, receiving shortages & scale-check rates, prep yield & excess trim (8 perishables), stock-out guardrail, Baseline vs. Pilot comparison, As-Is/To-Be maps, BA artifacts, and 3-page Power BI dashboard.

### 4.2 Out of Scope
Live POS/inventory integration, real stakeholder sign-off, physical stock-count COGS reconciliation, verified financial savings, and causal proof of pilot interventions.

---

## 5. Stakeholders

| Stakeholder | Responsibility | Interest |
|---|---|---|
| Restaurant Owner | Business oversight and approvals | Food cost and profitability |
| Executive Chef | Kitchen standards, prep, and waste control | Yield, quality, and controllable waste |
| Receiving Personnel | Delivery verification and scale checks | Shortage detection and invoice accuracy |
| Kitchen Team | FIFO, prep sheets, and waste logging | Low-friction daily execution |
| Business Analyst | Requirements, SQL validation, traceability, BI | Accuracy, governance, and transparency |

---

## 6. Success Criteria (Simulated)

| Metric | Baseline (W1–W4) | Pilot (W5–W8) | Evaluation |
|---|---:|---:|---|
| Food Cost % | 34.86% | 30.44% | -4.42 pp (Weeks 7–8 < 30%) |
| Waste Cost | ₹68,445.56 | ₹13,034.14 | -81.0% (Waste % of purchases: 16.13% -> 3.50%) |
| Receiving Short-Weight Loss | ₹9,259.80 | ₹747.53 | -91.9% (association, not proven causation) |
| Excess Trim (8 perishables) | 70.57 kg | 15.76 kg | -77.7% |
| True Stock-Out Incidents | 22 | 3 | -86.4% (4 POS rows / ₹2,940.00 audited separately) |

---

## 7. Assumptions & Constraints

- Purchases act as a COGS proxy (no physical stock counts).
- Purchases and waste do not reconcile rupee-for-rupee (`Other Purchases` bridge gap ~₹11.5k).
- Recipe quantities are reference data and are not reconciled to purchases.
- The 30.0% food cost target is an assumption pending external benchmark validation.