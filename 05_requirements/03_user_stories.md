# User Stories & Acceptance Criteria
## From Prep to Profit: La Chambre Royale

**Project:** Food Cost and Food Waste Control  
**Document Version:** 1.0  
**Author:** Mimansha Kalpasi  
**Status:** Draft  
**Project Type:** Simulated Business Analyst Case Study

---

## 1. Purpose

This document defines user stories and acceptance criteria for the La Chambre Royale food cost control initiative.

User stories describe business capabilities from the perspective of key stakeholders. Acceptance criteria establish the conditions that must be met for each story to be considered complete.

All stakeholders and requirements are simulated for portfolio purposes.

---

## 2. User Stories

### US-01: Monitor Food Cost Performance

**User Story**

As a Restaurant Owner, I want to monitor food cost percentage against the 30% target so that I can identify cost overruns and make informed business decisions.

**Related Requirement:** BR-01

**Priority:** Must Have

**Acceptance Criteria**

- Given the reporting dataset is available, when food cost percentage is calculated, then purchases cost must be divided by net sales and multiplied by 100.
- Given the food cost percentage exceeds 30%, when the KPI is displayed, then the value must be identified as above target.
- Given the food cost percentage is at or below 30%, when the KPI is displayed, then the value must be identified as meeting the target.
- Given Baseline and Pilot data are available, when management reviews the dashboard, then both periods must be distinguishable.

---

### US-02: Identify Waste Drivers

**User Story**

As an Executive Chef, I want to analyse waste cost by reason and ingredient so that I can identify the biggest sources of kitchen cost leakage.

**Related Requirement:** BR-02

**Priority:** Must Have

**Acceptance Criteria**

- Given waste records are available, when waste cost is analysed, then each record must be associated with a valid waste reason.
- Given multiple ingredients contribute to waste, when the analysis is displayed, then waste cost must be comparable by ingredient.
- Given multiple waste reasons exist, when the analysis is displayed, then waste cost must be comparable by reason.
- Given Baseline and Pilot periods are selected, when waste performance is compared, then the respective values must be displayed separately.

---

### US-03: Detect Receiving Shortages

**User Story**

As a Receiving Personnel member, I want to compare invoiced quantities with actual received quantities so that I can identify supplier delivery discrepancies.

**Related Requirement:** BR-03

**Priority:** Must Have

**Acceptance Criteria**

- Given a supplier delivery is recorded, when invoiced quantity is compared with actual received quantity, then the shortage quantity must be calculated.
- Given a shortage quantity is greater than zero, when the discrepancy is evaluated, then the delivery must be identified as a shortage.
- Given a shortage exists, when shortage value is calculated, then the shortage quantity must be multiplied by the applicable unit price.
- Given delivery verification data is available, when receiving performance is analysed, then scale-check completion must be measurable.

---

### US-04: Improve Preparation Yield

**User Story**

As an Executive Chef, I want to compare actual preparation yield with standard yield so that I can identify excessive trimming and improve ingredient utilisation.

**Related Requirement:** BR-04

**Priority:** Must Have

**Acceptance Criteria**

- Given preparation data is available, when actual yield is calculated, then usable quantity must be divided by raw quantity and multiplied by 100.
- Given standard yield data is available, when actual yield is compared with standard yield, then the yield gap must be calculated in percentage points.
- Given excess trim is recorded, when ingredient-level performance is analysed, then excess trim quantity must be measurable.
- Given Baseline and Pilot preparation data are available, when the results are compared, then excess trim performance must be distinguishable by period.

---

### US-05: Monitor Stock-Out Incidents

**User Story**

As an Executive Chef, I want to monitor stock-out incidents alongside waste reduction so that cost-saving initiatives do not negatively affect menu availability.

**Related Requirement:** BR-05

**Priority:** Must Have

**Acceptance Criteria**

- Given service exception records are available, when stock-out incidents are counted, then only records coded as 'Stock-out' must be included.
- Given stock-out performance is available for both periods, when the comparison is displayed, then Baseline and Pilot incidents must be distinguishable.
- Given POS 86'd flags do not match service reason codes, when the records are audited, then the mismatches must be identifiable.
- Given waste reduction is evaluated, when management reviews the results, then stock-out performance must also be considered.

---

### US-06: Compare Baseline and Pilot Performance

**User Story**

As a Restaurant Owner, I want to compare Baseline and Pilot KPIs in a consolidated dashboard so that I can evaluate the simulated impact of operational controls.

**Related Requirement:** BR-06

**Priority:** Must Have

**Acceptance Criteria**

- Given eight weeks of simulated data are available, when the dashboard is loaded, then Weeks 1–4 must be classified as Baseline and Weeks 5–8 as Pilot.
- Given the KPI dataset is available, when the dashboard is displayed, then food cost, waste, receiving shortage, excess trim, and stock-out metrics must be accessible.
- Given Baseline and Pilot metrics are displayed, when a comparison is performed, then consistent KPI calculation logic must be used.
- Given dashboard insights are presented, when the results are interpreted, then simulated data limitations must be clearly disclosed.

---

### US-07: Review Waste Performance Weekly

**User Story**

As an Executive Chef, I want to review weekly waste performance so that I can identify recurring operational issues and take corrective action.

**Related Requirement:** BR-02, BR-06

**Priority:** Should Have

**Acceptance Criteria**

- Given weekly waste records are available, when the dashboard is reviewed, then waste cost must be visible by reporting week.
- Given waste costs vary across weeks, when the trend is displayed, then higher and lower waste periods must be identifiable.
- Given a recurring waste reason is identified, when the findings are reviewed, then the reason must be available for operational investigation.

---

### US-08: Maintain KPI Reporting Consistency

**User Story**

As a Business Analyst, I want KPI definitions and calculation logic to remain consistent across all reporting periods so that the analysis is reliable and traceable.

**Related Requirement:** BR-06

**Priority:** Must Have

**Acceptance Criteria**

- Given a KPI is calculated for the Baseline period, when the same KPI is calculated for the Pilot period, then the same calculation definition must be applied.
- Given KPI definitions are documented, when the dashboard is validated, then displayed metrics must align with the KPI dictionary.
- Given source data is simulated, when findings are documented, then the simulated nature of the data must be disclosed.
- Given a KPI result is presented, when it is reviewed, then its calculation basis must be traceable to the documented KPI definition.

---

## 3. User Story Summary

| User Story ID | User Story | Priority | Related Requirement |
|---|---|---|---|
| US-01 | Monitor Food Cost Performance | Must Have | BR-01 |
| US-02 | Identify Waste Drivers | Must Have | BR-02 |
| US-03 | Detect Receiving Shortages | Must Have | BR-03 |
| US-04 | Improve Preparation Yield | Must Have | BR-04 |
| US-05 | Monitor Stock-Out Incidents | Must Have | BR-05 |
| US-06 | Compare Baseline and Pilot Performance | Must Have | BR-06 |
| US-07 | Review Waste Performance Weekly | Should Have | BR-02, BR-06 |
| US-08 | Maintain KPI Reporting Consistency | Must Have | BR-06 |

---

## 4. Document Status

This document defines the proposed user stories and acceptance criteria for the simulated La Chambre Royale case study.

The acceptance criteria will be used as the basis for requirements traceability and User Acceptance Testing.
