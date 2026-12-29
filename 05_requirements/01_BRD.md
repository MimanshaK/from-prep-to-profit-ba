# Business Requirements Document (BRD)
## From Prep to Profit: La Chambre Royale

**Project:** Food Cost and Food Waste Control  
**Document Version:** 1.0  
**Status:** Draft  
**Author:** Mimansha Kalpasi  
**Project Type:** Simulated Business Analyst Case Study

---

## 1. Business Requirements

The following business requirements define the capabilities needed to improve food cost visibility, reduce operational waste, strengthen receiving controls, and support data-driven kitchen decisions.

| Requirement ID | Business Requirement | Business Value | Priority |
|---|---|---|---|
| BR-01 | The restaurant must monitor food cost percentage against the defined 30% target. | Improve cost visibility and profitability control. | Must Have |
| BR-02 | The restaurant must identify and quantify food waste by reason and ingredient. | Identify major sources of cost leakage. | Must Have |
| BR-03 | The receiving process must identify shortages between invoiced and actual received quantities. | Reduce losses from short-weight deliveries. | Must Have |
| BR-04 | The kitchen must improve preparation planning using historical demand and standard yields. | Reduce over-preparation and excess trim. | Must Have |
| BR-05 | The restaurant must monitor stock-out incidents alongside waste reduction initiatives. | Prevent waste controls from negatively affecting service availability. | Must Have |
| BR-06 | Management must be able to compare Baseline and Pilot performance through a consolidated dashboard. | Support timely, evidence-based business decisions. | Must Have |

---

## 2. Business Context

La Chambre Royale is a fictional 60-seat restaurant with a small delivery operation.

The restaurant experiences food cost above its defined target, inconsistent waste recording, preparation inefficiencies, and receiving discrepancies.

The business requires a structured approach to measuring operational performance and identifying areas of improvement.

This project simulates an eight-week period consisting of four weeks of Baseline performance and four weeks of Pilot performance.

All business data, stakeholder perspectives, observations, and results are simulated for portfolio purposes.

---

## 3. Business Objectives

The objectives of this project are:

- Establish a measurable baseline for food cost and waste performance.
- Improve food cost percentage toward the defined 30% target.
- Identify the primary drivers of food waste and operational cost leakage.
- Improve receiving accuracy through supplier delivery verification.
- Reduce excess preparation and trim through demand-based planning.
- Monitor stock-out incidents to protect service availability.
- Provide management with a consolidated Power BI dashboard.
- Define business requirements and operational controls that can be tested and evaluated.

---

## 4. Project Scope

### 4.1 In Scope

- Food cost percentage monitoring.
- Waste cost analysis by reason and ingredient.
- Receiving shortage analysis.
- Preparation yield and excess trim monitoring.
- Stock-out incident monitoring.
- Baseline versus Pilot performance comparison.
- As-Is and To-Be process modelling.
- Business requirements documentation.
- Business rules and user stories.
- Requirements traceability.
- User acceptance testing planning.
- Power BI dashboard development.

### 4.2 Out of Scope

- Implementation in a real restaurant.
- Integration with live POS or inventory systems.
- Real-time inventory tracking.
- Automated supplier payments.
- Actual procurement system implementation.
- Financial forecasting beyond the simulated dataset.
- Validation of simulated results through real stakeholder interviews.

---

## 5. Stakeholders

| Stakeholder | Responsibility | Interest |
|---|---|---|
| Restaurant Owner | Business oversight and profitability decisions. | Food cost and overall financial performance. |
| Executive Chef | Kitchen operations and food cost control. | Waste reduction, preparation efficiency, and food quality. |
| Receiving Personnel | Verify supplier deliveries. | Receiving accuracy and shortage prevention. |
| Kitchen Team | Execute preparation and waste controls. | Clear procedures and efficient daily operations. |
| Business Analyst | Analyse requirements, processes, KPIs, and business performance. | Requirements quality and measurable outcomes. |

Stakeholder perspectives are assumed for this simulated case study.

---

## 6. Success Criteria

The simulated Pilot will be evaluated against the following criteria:

| Metric | Baseline | Pilot | Evaluation |
|---|---:|---:|---|
| Food Cost % | 34.86% | 30.44% | Improved by 4.42 percentage points. |
| Waste Cost | ₹68,445.56 | ₹13,034.14 | Reduced by approximately 81.0%. |
| Receiving Short-Weight Loss | ₹9,259.80 | ₹747.53 | Reduced by approximately 91.9%. |
| Excess Trim Quantity | 70.57 kg | 15.76 kg | Reduced by approximately 77.7%. |
| True Stock-Out Incidents | 22 | 3 | Reduced by approximately 86.4%. |

**Important:** These results are illustrative and are based entirely on simulated data. They demonstrate the analytical approach rather than proven real-world business outcomes.

---

## 7. Assumptions

- The restaurant operates with a defined food cost target of 30%.
- Purchases are used as a proxy for Cost of Goods Sold (COGS) because stock count data is unavailable.
- The Baseline period represents weeks 1–4.
- The Pilot period represents weeks 5–8.
- Operational controls are assumed to be introduced during the Pilot.
- Stakeholder input is based on simulated perspectives informed by kitchen operational experience.
- The simulated dataset is sufficiently structured for comparative analysis.

---

## 8. Constraints

- All data is simulated.
- No real stakeholder interviews were conducted.
- Purchases and waste are not fully reconciled.
- Inventory stock counts are unavailable.
- The dataset covers a limited eight-week period.
- Recipe quantities are reference data and are not reconciled against actual purchases.
- The 30% food cost target is an assumption requiring external validation.

---

## 9. Business Analysis Approach

The project follows a structured Business Analysis approach:

1. Define the business problem and project scope.
2. Identify stakeholders and their assumed needs.
3. Document the As-Is operational process.
4. Identify process gaps and improvement opportunities.
5. Design the To-Be process with operational controls.
6. Define business KPIs and requirements.
7. Prepare and validate the simulated dataset using SQL.
8. Analyse Baseline versus Pilot performance.
9. Visualise business insights using Power BI.
10. Develop requirements traceability and testing documentation.

---

## 10. Document Status

This BRD is a draft for a simulated Business Analyst portfolio project. Requirements and assumptions may be refined as the project progresses.