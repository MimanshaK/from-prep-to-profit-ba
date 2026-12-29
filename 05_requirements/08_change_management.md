# From Prep to Profit: La Chambre Royale
## Final Business Analysis & Analytics Project Report

**Project Title:** Using Business Analytics to Improve Restaurant Food Cost and Profitability  
**Business:** La Chambre Royale — Simulated Restaurant  
**Project Type:** Business Analyst Portfolio Case Study  
**Analysis Period:** Baseline: 19 October–15 November 2026 | Pilot: 16 November–13 December 2026  
**Tools:** SQL, BigQuery, Power BI, Excel, draw.io  
**Prepared by:** Mimansha Kalpasi  
**Project Status:** Completed — simulated case study

---

# 1. Executive Summary

La Chambre Royale is a simulated 60-seat contemporary continental restaurant with Indian influences. The project explores how business analysis and operational analytics can help improve food cost control, reduce food waste, strengthen receiving practices, improve preparation consistency, and increase stock-out visibility.

The baseline food cost was 34.86%, above the assumed target of 30%. The project examined operational data across purchasing, receiving, prep, waste, and sales to identify potential sources of cost leakage and process inefficiency.

Using SQL analysis and a three-page Power BI dashboard, the project compared a four-week baseline period with a four-week pilot period.

Key simulated results included:

- Food cost percentage decreased from 34.86% to 30.44%.
- Waste cost decreased from ₹68,445.56 to ₹13,034.14.
- Waste percentage of purchases decreased from 16.13% to 3.50%.
- Short-weight loss decreased from ₹9,259.80 to ₹747.53.
- Recorded stock-outs decreased from 22 to 3.

The analysis informed proposed improvements such as demand-based prep planning, FIFO labeling, delivery weight checks, standardized yield controls, structured waste logging, and weekly KPI reviews.

The project demonstrates an end-to-end Business Analyst workflow: problem definition, process mapping, KPI design, SQL analysis, requirements documentation, dashboard development, traceability, UAT planning, risk assessment, and change management.

**Important:** The dataset and restaurant scenario are simulated. These results are analytical outputs, not verified real-world improvements or evidence of causality.

# 2. Business Context

Restaurant profitability depends on effective purchasing, storage, preparation, portioning, and inventory availability.

Food cost leakage can arise from:
- Excess purchasing and over-preparation.
- Spoilage and inconsistent FIFO practices.
- Receiving quantities that differ from supplier invoices.
- Unmeasured preparation trim and inconsistent yields.
- Portion variation and unrecorded remakes.
- Stock-outs and incomplete POS reason coding.
- Delayed review of operational performance.

The simulated restaurant's assumed food cost target is 30% of sales. The project was designed to examine how operational data and standardized processes could support more timely food cost control.

## 2.1 Problem Statement

La Chambre Royale's simulated baseline food cost of 34.86% exceeds the assumed 30% target. Limited visibility into waste, receiving shortages, preparation yields, and stock-outs makes it difficult for management to identify operational leakage and prioritize corrective action.

The project aims to establish a data-supported view of operational performance and define practical, low-cost process controls.

## 2.2 Business Objectives

- Monitor food cost against the target.
- Identify and quantify waste by reason and ingredient.
- Analyze receiving shortages and scale-check coverage.
- Examine prep yield and excess trim.
- Monitor stock-outs alongside waste.
- Compare baseline and pilot performance.
- Translate analytical findings into requirements and actionable recommendations.

## 2.3 Business Questions

1. Where in the kitchen workflow is value potentially being lost?
2. Which ingredients and waste reasons contribute most to waste cost?
3. Are the key issues related to process, people, tools, or data quality?
4. Which operational controls could reduce leakage, and how could their effectiveness be monitored?

# 3. Project Scope

## 3.1 In Scope

- Business context and problem definition.
- KPI framework and data design.
- Simulated restaurant operational data.
- As-Is and To-Be process mapping.
- SQL-based analysis and validation.
- Food cost, waste, receiving, prep yield, and stock-out analysis.
- Power BI dashboard development.
- Business requirements and rules.
- User stories and acceptance criteria.
- Requirements Traceability Matrix.
- UAT Plan, RAM, Risk Register, and Change Management Plan.
- Recommendations and proposed monitoring approach.

## 3.2 Out of Scope

- Live POS or inventory integration.
- Actual restaurant implementation.
- Real stakeholder interviews or sign-off.
- Physical inventory reconciliation.
- Verified financial savings.
- Causal evaluation of operational interventions.

# 4. Methodology

The project followed a structured Business Analyst approach.

| Phase | Activities | Deliverables |
|---|---|---|
| Business framing | Define problem, objectives, scope, and stakeholders | Project charter, problem statement |
| KPI and data design | Define metrics, formulas, sources, and data model | KPI dictionary, data model |
| Data preparation | Develop simulated datasets and document assumptions | Dataset, data dictionary, assumptions register |
| Process analysis | Map current workflow and operational pain points | As-Is process map |
| Data analysis | Use SQL to examine food cost, waste, receiving, prep, and stock-outs | SQL scripts, findings |
| Dashboard development | Build consolidated performance views | Power BI dashboard |
| Future-state design | Propose controls and map process gaps | To-Be process map, gap analysis |
| Requirements | Document requirements, rules, stories, and traceability | BRD, business rules, stories, RTM |
| Validation and governance | Define UAT, roles, risks, and change approach | UAT Plan, RAM, Risk Register, Change Management Plan |
| Reporting | Consolidate findings and recommendations | Final report |

# 5. KPI Framework

| KPI ID | KPI | Definition / Purpose | Target |
|---|---|---|---|
| KPI-01 | Food Cost % | Purchases used as a food cost proxy divided by net sales | ≤ 30% |
| KPI-02 | Waste % of Purchases | Waste cost as a percentage of purchases | Monitor |
| KPI-03 | Waste Cost | Total recorded waste cost in INR | Reduce |
| KPI-04 | Prep Yield / Excess Trim | Monitor preparation yield and trim variance against standard | Improve |
| KPI-05 | Receiving Short-Weight Loss | Quantify shortage-related loss from receiving variance | Reduce |
| GR-01 | Stock-outs | Monitor recorded stock-out events | Reduce |

Purchases are used as a proxy for food cost because opening and closing inventory counts are unavailable in the simulated dataset.

# 6. Analytical Findings

## 6.1 Food Cost Performance

| Metric | Baseline | Pilot |
|---|---:|---:|
| Food Cost % | 34.86% | 30.44% |
| Target | 30.00% | 30.00% |
| Gap to Target | 4.86 pp | 0.44 pp |

Food cost improved by 4.42 percentage points between the baseline and pilot periods.

The pilot average remained slightly above the target. However, Week 7 reached 29.8% and Week 8 reached 29.1%, indicating that the target was achieved in those individual weeks within the simulated data.

## 6.2 Waste Performance

| Metric | Baseline | Pilot |
|---|---:|---:|
| Waste Cost | ₹68,445.56 | ₹13,034.14 |
| Waste % of Purchases | 16.13% | 3.50% |

Waste cost and waste percentage decreased during the pilot period.

Spoilage/FIFO remained a major waste category, accounting for 49.0% of pilot waste cost. This suggests that storage rotation and short-life ingredient ordering are important areas for operational attention.

Salmon Fillet was the largest waste-cost ingredient in the baseline period, contributing ₹28,923, or approximately 35.5% of baseline waste cost.

## 6.3 Receiving Shortages

| Metric | Baseline | Pilot |
|---|---:|---:|
| Short-Weight Loss | ₹9,259.80 | ₹747.53 |
| Deliveries with Scale Checks | 41 / 100 | 91 / 100 |

The pilot period showed lower recorded shortage-related loss and higher scale-check coverage.

The data does not establish that scale checks caused the reduction. In the pilot, shortage rates among checked and unchecked deliveries were similar. Scale checks are therefore recommended as a control and measurement practice, not as a proven causal intervention.

## 6.4 Preparation Yield and Excess Trim

The simulated analysis showed improvements in excess trim quantity and yield gap versus standard during the pilot period.

These findings support the proposed use of:
- Standard prep sheets.
- Defined yield and trim targets.
- Consistent measurement practices.
- Routine review of preparation variance.

The prep dataset covers a limited set of perishables, so results should not be generalized across all menu items.

## 6.5 Stock-out Analysis

Recorded stock-outs decreased from 22 in the baseline period to 3 in the pilot period.

The analysis also identified POS records marked as stock-outs without a corresponding stock-out reason. These discrepancies may reduce reporting reliability and indicate a need for standardized POS reason coding.

## 6.6 Food Cost Bridge

The observed food cost change was decomposed into the following components:

| Component | Change |
|---|---:|
| Waste | -4.54 pp |
| Short-weight | -0.70 pp |
| Other Purchases | +0.81 pp |
| Net Change | -4.42 pp |

Waste and short-weight components contributed to the observed decrease, while other purchases offset part of the improvement.

The “Other Purchases” component remains unexplained and requires further reconciliation.

# 7. Process Analysis

## 7.1 As-Is Process

The current-state workflow identified operational bottlenecks across purchasing, receiving, storage, prep, cooking, service, and waste handling.

| Process Stage | Identified Pain Point |
|---|---|
| Purchasing & Ordering | Orders based on visual memory and routine habit; ad-hoc top-ups |
| Receiving | Invoices signed without full scale checks |
| Storage & Inventory | Missing date labels and inconsistent FIFO |
| Daily Prep | Mental prep targets and unmeasured trim |
| Cooking & Portioning | Portion drift, remakes, and unlogged discards |
| Service & Returns | Stock-outs, comps, and returns communicated verbally |
| Waste Handling & Close | Leftovers binned without systematic logging; delayed owner feedback |

## 7.2 To-Be Process

The proposed future-state workflow introduces lightweight controls using shared sheets, standardized practices, and regular review.

| Process Stage | Proposed Control |
|---|---|
| Purchasing & Ordering | Purchase list based on prior-week sales and stock buffer |
| Receiving | Weigh high-risk items and reconcile invoice variances |
| Storage & Inventory | Mandatory date/prep labels and FIFO placement |
| Daily Prep | Shared prep sheet tied to demand and standard yield/trim targets |
| Cooking & Portioning | Standard weights, scoops, and immediate logging of remakes/spoilage |
| Service & Returns | Standard reason-coded logging for stock-outs, comps, and returns |
| Waste Handling & Close | Waste log and weekly food cost review against target |

The future-state process prioritizes visibility, low-friction execution, and traceability to the relevant operational data.

# 8. Recommendations

| Priority | Recommendation | Proposed Owner | Business Rationale |
|---|---|---|---|
| R1 | Introduce a weekday prep guide using prior-week sales and demand | Head Chef | Reduce over-preparation while retaining chef judgement |
| R2 | Apply FIFO labels and smaller, more frequent orders for short-life items | Store / Purchase Manager | Address spoilage and storage rotation risks |
| R3 | Scale-check deliveries, prioritizing high-risk items | Store / Purchase Manager | Improve receiving visibility and shortage control |
| R4 | Require a valid reason code for POS stock-out flags | Restaurant Owner / POS Vendor | Improve stock-out reporting quality |
| R5 | Establish a weekly Monday KPI review | Restaurant Owner | Create regular performance feedback and action ownership |

These recommendations are proposed operational controls. Their real-world effectiveness would require implementation and validation.

# 9. Power BI Dashboard

The Power BI dashboard contains three pages designed for operational and management review.

| Dashboard Page | Purpose |
|---|---|
| Executive Overview | Present headline KPIs, food cost performance, and baseline-versus-pilot comparison |
| Waste & Receiving | Examine waste cost by reason and ingredient, receiving shortage, and scale-check coverage |
| Prep & Kitchen Ops | Monitor prep yield, excess trim, and stock-out performance |

The dashboard translates SQL analysis into visual reporting to support interpretation and decision-making.

# 10. Requirements and Validation

The project includes the following Business Analysis artifacts:

- Business Requirements Document (BRD).
- Business Rules.
- User Stories and Acceptance Criteria.
- Requirements Traceability Matrix (RTM).
- Responsibility Assignment Matrix (RAM).
- User Acceptance Testing (UAT) Plan.
- Risk Register.
- Change Management Plan.

The requirements are linked to findings, user stories, KPIs, and UAT test cases to establish traceability.

UAT represents simulated analytical validation of the calculations and dashboard outputs. It does not represent actual stakeholder testing or approval.

# 11. Risks and Limitations

## 11.1 Data Limitations

- The dataset is simulated and does not represent real restaurant transactions.
- Purchases are used as a food cost proxy; physical inventory counts are unavailable.
- Purchases and waste are independently generated and do not fully reconcile.
- Prep analysis covers a limited set of perishables.
- Recipe reference costs are not reconciled to the overall food-cost measure.
- The pilot comparison does not establish causality.
- Stakeholder perspectives and roles are assumed rather than validated through interviews.

## 11.2 Project Risks

| Risk | Mitigation |
|---|---|
| Incomplete or inaccurate operational data | Apply data quality checks and document assumptions |
| Inconsistent receiving and waste logging | Standardize process controls and review exceptions |
| Staff resistance to additional documentation | Keep logging lightweight and involve operational owners |
| Misinterpretation of simulated improvements as proven impact | Label the dataset clearly and avoid causal claims |
| Incorrect POS stock-out flags | Define and enforce reason-code rules |

# 12. Proposed Monitoring and Implementation Approach

If implemented in a real restaurant, the proposed controls could be introduced in stages:

| Stage | Activity |
|---|---|
| Prepare | Review findings and proposed controls with restaurant management |
| Approve | Confirm pilot scope, responsibilities, and success measures |
| Communicate | Explain changes to kitchen and store staff |
| Train | Demonstrate prep sheets, FIFO labels, receiving checks, and waste logging |
| Pilot | Introduce selected controls in daily operations |
| Monitor | Review KPIs and feedback weekly during the first four weeks |
| Improve | Refine processes based on observed exceptions and stakeholder feedback |

Adoption indicators would include prep sheet usage, FIFO compliance, receiving check coverage, waste log completeness, weekly KPI review completion, and POS reason-code quality.

This is a proposed implementation approach; it has not been executed.

# 13. Conclusion

The *From Prep to Profit: La Chambre Royale* project demonstrates how a structured Business Analyst approach can connect operational process understanding with data-driven analysis.

The simulated baseline-to-pilot comparison highlights potential improvement areas in food cost, waste, receiving, preparation yield, and stock-out visibility. Process mapping translates these findings into proposed controls, while requirements documentation establishes a structured path toward validation and implementation.

The project’s primary value is the demonstration of an end-to-end BA workflow:

- Define and frame a business problem.
- Understand and map operational processes.
- Establish KPIs and business rules.
- Analyze data using SQL.
- Develop a Power BI dashboard.
- Document requirements and traceability.
- Plan validation, risk management, and change adoption.
- Communicate findings and recommendations clearly.

The analytical results are illustrative because the dataset is simulated. The project demonstrates the method and artifacts that could be applied to a real restaurant improvement engagement.

# 14. Portfolio Skills Demonstrated

| Skill Area | Demonstrated Through |
|---|---|
| Business Analysis | Problem statement, objectives, scope, business questions |
| Process Analysis | As-Is and To-Be process maps, gap analysis |
| Requirements Engineering | BRD, business rules, user stories, acceptance criteria |
| Traceability & Testing | RTM and UAT Plan |
| Stakeholder & Governance | RAM, Risk Register, Change Management Plan |
| Data Analysis | SQL analysis in BigQuery |
| Data Visualization | Three-page Power BI dashboard |
| Business Insight | KPI comparison, waste and receiving analysis |
| Communication | Executive summary, final report, recommendations |

**Project classification:** Simulated Business Analyst / Business Analytics portfolio case study.
