
# From Prep to Profit: La Chambre Royale
## Final Business Analysis & Analytics Project Report

**Project type:** Business Analyst / Business Analytics portfolio case study  
**Business scenario:** Simulated 60-seat contemporary restaurant with Continental cuisine and Indian influences  
**Analysis platform:** BigQuery SQL and Power BI  
**Reporting periods:** Baseline W1–W4 (19 Oct–15 Nov 2026); Pilot W5–W8 (16 Nov–13 Dec 2026)  
**Data status:** Simulated data; findings are analytical results within the case study, not verified outcomes from a real restaurant.

---

## 1. Executive Summary

This project examines how restaurant operations and purchasing controls can be analyzed to improve food-cost performance. The case study uses a simulated dataset for La Chambre Royale and compares a four-week baseline period with a four-week pilot period.

The analysis focused on food cost, waste, prep yield, receiving short-weight loss, and stock-outs. During the pilot period, the reported food cost percentage decreased from **34.86% to 30.44%**, a reduction of **4.42 percentage points**. Waste as a percentage of purchases decreased from **16.13% to 3.50%**, and recorded waste cost decreased from **₹68,445.56 to ₹13,034.14**. Receiving short-weight loss decreased from **₹9,259.80 to ₹747.53**, while scale-check coverage increased from **41% to 91%**. Stock-outs decreased from **22 to 3**.

These results indicate improvement within the simulated scenario. They do not establish causality or demonstrate that the same results would occur in a live restaurant. The datasets are not fully reconciled, and purchases are used as a proxy for cost of goods sold.

## 2. Business Context

Restaurant profitability can be affected by purchasing variance, waste, inconsistent preparation yields, stock availability, and limited visibility into operational performance. The case study models a restaurant that needs a structured way to monitor food-cost drivers and compare operating periods.

### Business problem

The restaurant lacks a consolidated analytical view connecting food-cost performance with waste, receiving checks, preparation yields, and stock-outs. This limits the ability to identify operational leakage and prioritize corrective actions.

### Project objective

Use business analysis and analytics to:
- Establish a baseline and pilot-period comparison.
- Monitor key food-cost and kitchen-operational KPIs.
- Identify major waste and receiving-loss patterns.
- Translate findings into actionable recommendations.
- Define business requirements, rules, user stories, traceability, roles, UAT cases, risks, and change-management considerations.
- Present findings through a Power BI dashboard.

## 3. Scope

### In scope
- Food Cost %
- Waste % of purchases and waste cost
- Prep yield / excess trim indicators
- Receiving short-weight loss and scale-check coverage
- Stock-out count
- Baseline-versus-pilot analysis
- SQL analysis in BigQuery
- Power BI dashboard with three pages:
  1. Executive Overview
  2. Waste & Receiving
  3. Prep & Kitchen Ops
- Business analysis documentation and process mapping

### Out of scope
- Live restaurant data collection
- Actual stakeholder interviews or sign-off
- Inventory-count-based COGS reconciliation
- Production deployment or operational system integration
- Proving causal impact of the pilot interventions

## 4. Methodology

1. **Business framing:** Define the problem, objectives, scope, stakeholders, and success measures.
2. **Data preparation:** Use simulated operational datasets for purchases, waste, receiving, preparation, stock-outs, and supporting analysis.
3. **SQL analysis:** Aggregate and compare baseline and pilot measures in BigQuery.
4. **KPI definition:** Document calculation logic and business rules.
5. **Process analysis:** Describe the As-Is workflow and propose a To-Be workflow.
6. **Requirements analysis:** Develop the BRD, business rules, user stories, RTM, RAM, UAT plan, risk register, and change-management plan.
7. **Visualization:** Build a three-page Power BI dashboard.
8. **Interpretation:** Convert analysis into operational recommendations and document limitations.

## 5. KPI Results

| KPI | Baseline (W1–W4) | Pilot (W5–W8) | Change / Observation |
|---|---:|---:|---|
| Food Cost % | 34.86% | 30.44% | −4.42 percentage points |
| Waste % of purchases | 16.13% | 3.50% | Decreased by 12.63 percentage points |
| Waste cost | ₹68,445.56 | ₹13,034.14 | Decreased by ₹55,411.42 |
| Excess trim quantity | 70.57 kg | 15.76 kg | Decreased by 54.81 kg |
| Yield gap vs. standard | −6.97 pp | −1.71 pp | Gap narrowed by 5.26 pp |
| Receiving short-weight loss | ₹9,259.80 | ₹747.53 | Decreased by ₹8,512.27 |
| Scale-check coverage | 41% | 91% | Increased by 50 percentage points |
| Stock-outs | 22 | 3 | Decreased by 19 |
| Supporting comparisons | ₹26,890 | ₹8,780 | Decreased by ₹18,110 |

**Food-cost target:** ≤30%. The pilot average of 30.44% remained 0.44 percentage points above target. Weeks 7 and 8 recorded 29.8% and 29.1%, respectively, meeting the target.

*Note: These are simulated case-study figures. KPI definitions and dataset caveats should be reviewed alongside the data dictionary and assumptions register.*

## 6. Key Analytical Findings

### 6.1 Food-cost performance

Food Cost % decreased from 34.86% in the baseline to 30.44% in the pilot, improving by 4.42 percentage points. The pilot average did not fully meet the 30% target, although the final two pilot weeks were below target.

### 6.2 Waste

Waste % of purchases decreased from 16.13% to 3.50%, with waste cost moving from ₹68,445.56 to ₹13,034.14. In the pilot, spoilage/FIFO represented the largest waste category share at 49.0%. Over-preparation represented 27% of pilot waste share, with over-prep cost of ₹3,517 compared with ₹6,901 in the baseline.

Salmon Fillet was the largest baseline waste-cost item, at ₹28,923 (approximately 35.5% of baseline waste cost).

### 6.3 Prep yield and excess trim

Recorded excess trim quantity decreased from 70.57 kg to 15.76 kg. The yield gap versus standard narrowed from −6.97 percentage points to −1.71 percentage points. These measures suggest improved alignment with preparation standards in the simulated pilot.

### 6.4 Receiving and short-weight

Receiving short-weight loss decreased from ₹9,259.80 to ₹747.53. Scale-check coverage rose from 41% to 91%. However, the analysis does not demonstrate that scale checks caused the reduction: the pilot short-weight rate was approximately 11.1% for unchecked deliveries (n=9) and 11.0% for checked deliveries.

### 6.5 Stock-outs

Recorded stock-outs decreased from 22 in the baseline to 3 in the pilot. This supports further investigation into stock availability and prep planning. Four baseline POS rows totaling ₹2,940 were flagged with `is_86_flagged`, but their reason was not classified as Stock-out; they should not be counted as confirmed stock-out events without additional validation.

### 6.6 Food-cost bridge

The reported food-cost bridge components were:
- Waste: −4.54 percentage points
- Short-weight: −0.70 percentage points
- Other purchases: +0.81 percentage points
- Net change: −4.42 percentage points

The “other purchases” component is not fully explained and represents approximately ₹11.5k in the current analysis. This should be treated as a reconciliation item, not a confirmed driver.

### 6.7 Cost of inaction

Within the simulated baseline, purchases were **₹59,185.27 above** the amount implied by a 30% food-cost target over the four-week period. This is a scenario-based estimate, not a realized loss or a forecast.

## 7. Process Analysis

### As-Is process

The current-state workflow represents a largely operational process in which purchasing, receiving, storage, preparation, waste recording, and sales information are captured across separate activities. Limited consolidated monitoring makes it difficult to quickly connect food-cost outcomes to process-level drivers.

### To-Be process

The proposed future-state workflow introduces more consistent receiving checks, scale verification, FIFO and spoilage monitoring, prep-yield tracking, standardized waste recording, and regular KPI review. The dashboard is intended to support exception-based review and follow-up actions by the relevant operational owners.

*The process maps are conceptual proposals for the simulated case study; they are not validated against a real restaurant’s procedures.*

## 8. Recommendations

### R1 — Strengthen FIFO and spoilage controls
- Standardize date labeling and FIFO checks.
- Track spoilage by item, reason, and period.
- Review high-waste ingredients during a recurring kitchen review.

### R2 — Standardize prep-yield monitoring
- Use recipe and yield standards for selected high-impact ingredients.
- Record actual usable yield and excess trim.
- Investigate recurring deviations and coach teams on preparation standards.

### R3 — Improve receiving verification
- Continue scale-check coverage and document exceptions.
- Record ordered, received, and accepted quantities consistently.
- Escalate supplier variances and review them by supplier and ingredient.

### R4 — Improve stock-out visibility
- Standardize stock-out event definitions and reason codes.
- Link stock-outs to item availability and prep planning where data permits.
- Review recurring stock-outs and their operational consequences.

### R5 — Establish a regular KPI review
- Review Food Cost %, waste, receiving variance, yield gap, and stock-outs weekly.
- Assign an owner and action to each material exception.
- Monitor whether corrective actions are sustained over subsequent periods.

## 9. Power BI Dashboard

The dashboard contains three pages:

### Executive Overview
Provides a high-level view of Food Cost %, baseline-versus-pilot performance, target comparison, and principal KPI movements.

### Waste & Receiving
Focuses on waste cost and categories, receiving short-weight loss, scale-check coverage, and relevant supplier/item patterns.

### Prep & Kitchen Ops
Focuses on excess trim, yield gap versus standard, and stock-out indicators to support kitchen operations review.

The dashboard is designed for operational monitoring and comparison. It does not replace inventory reconciliation, supplier dispute documentation, or management review.

## 10. Business Analysis Deliverables

The project documentation package includes:
- Business Requirements Document (BRD)
- Business Rules
- User Stories
- Requirements Traceability Matrix (RTM)
- Responsibility Assignment Matrix (RAM)
- User Acceptance Testing (UAT) Plan
- Risk Register
- Change Management Plan
- Final Project Report
- As-Is and To-Be process maps
- SQL analysis and supporting outputs
- Power BI dashboard and screenshots

The UAT documentation describes analytical validation within the simulated case study. It is not evidence of real stakeholder acceptance or production testing.

## 11. Assumptions and Limitations

1. **Simulated data:** All operational data is fictional and created for a portfolio case study.
2. **Purchases as COGS proxy:** Purchases are used as a proxy for cost of goods sold; inventory counts and stock movement reconciliation are not available.
3. **Dataset reconciliation:** Purchase and waste datasets were independently generated and do not fully reconcile.
4. **Limited prep coverage:** Prep logs cover eight perishables and may not represent the full menu.
5. **Recipe standards:** Recipes are reference data and are not reconciled to the reported food-cost percentage; the implied recipe cost is approximately 20% compared with reported 32.6% in the relevant reference.
6. **Causality:** Baseline-versus-pilot differences do not establish causal impact.
7. **Stakeholders:** Stakeholder roles and review activities are assumed for the scenario; no real interviews or approvals occurred.
8. **Receiving analysis:** The checked-versus-unchecked comparison does not establish the effectiveness of scale checks.
9. **POS flags:** POS `is_86_flagged` records are not automatically equivalent to confirmed stock-out events.
10. **Unexplained bridge component:** “Other purchases” requires further reconciliation.

## 12. Proposed Monitoring Plan

| Cadence | Review | Owner (proposed) | Follow-up |
|---|---|---|---|
| Daily | Receiving exceptions, waste entries, stock-out events | Store/Purchase Manager; Head Chef | Record exceptions and immediate action |
| Weekly | Food Cost %, waste, yield gap, receiving variance, stock-outs | Head Chef; Restaurant Owner | Review KPI trends and assign corrective actions |
| Monthly | Supplier patterns, target performance, sustained improvement | Restaurant Owner; Store/Purchase Manager | Evaluate action effectiveness and adjust controls |

Owners and cadence are proposed for the simulated scenario and would need confirmation in a live business.

## 13. Conclusion

The La Chambre Royale case study demonstrates a structured Business Analyst approach to a restaurant food-cost problem: framing the business issue, defining measurable KPIs, analyzing operational data with SQL, designing a Power BI dashboard, documenting requirements and controls, and translating findings into recommendations.

The simulated baseline-to-pilot comparison shows substantial improvements in food cost, waste, receiving short-weight loss, prep-yield indicators, and stock-outs. The project also identifies important data-quality and interpretation limitations, including non-reconciled datasets, purchases used as a COGS proxy, and the absence of causal evidence.

The portfolio value lies in demonstrating an end-to-end analytical and business-analysis workflow while transparently distinguishing scenario results from real-world validation.

---

## Portfolio Skills Demonstrated

- Business problem framing and scope definition
- KPI definition and business rules
- SQL analysis and aggregation in BigQuery
- Baseline-versus-pilot comparison
- Data interpretation and caveat management
- Requirements elicitation artifacts (scenario-based)
- User stories and requirements traceability
- Stakeholder roles and responsibility mapping
- UAT planning and analytical validation
- Risk and change-management planning
- Process mapping (As-Is / To-Be)
- Power BI dashboard design
- Insight-to-recommendation communication