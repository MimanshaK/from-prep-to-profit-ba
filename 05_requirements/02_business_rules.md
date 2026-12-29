# Business Rules
## From Prep to Profit: La Chambre Royale

**Project:** Food Cost and Food Waste Control  
**Document Version:** 1.0  
**Author:** Mimansha Kalpasi  
**Status:** Draft  
**Project Type:** Simulated Business Analyst Case Study

---

## 1. Purpose

This document defines the business rules governing food cost monitoring, waste management, receiving controls, preparation planning, stock-out tracking, and performance reporting at La Chambre Royale.

These rules translate business requirements into consistent operational and analytical standards.

All rules are defined for a simulated restaurant case study.

---

## 2. Business Rules Catalogue

| Rule ID | Business Rule | Related Requirement | Priority |
|---|---|---|---|
| BRL-01 | Food cost percentage must be calculated as purchases cost divided by net sales, multiplied by 100. | BR-01 | Must Have |
| BRL-02 | The food cost target is set at 30.0%. Values above the target must be flagged for management review. | BR-01 | Must Have |
| BRL-03 | Waste cost must be calculated using the recorded quantity and applicable ingredient unit cost. | BR-02 | Must Have |
| BRL-04 | Waste must be classified using predefined reason codes, including Spoilage/FIFO, Trim Waste, Over-prep, Portion Drift, Burnt/Remake, and Customer Return. | BR-02 | Must Have |
| BRL-05 | Waste analysis must support comparison by waste reason, ingredient, and reporting period. | BR-02 | Must Have |
| BRL-06 | Receiving shortage quantity must be calculated as invoiced quantity minus actual received quantity. | BR-03 | Must Have |
| BRL-07 | Receiving shortage value must be calculated using the shortage quantity and applicable unit price. | BR-03 | Must Have |
| BRL-08 | Supplier deliveries must be verified using a scale check or an appropriate quantity verification method. | BR-03 | Must Have |
| BRL-09 | Preparation planning must consider historical demand, standard yields, and ingredient shelf life. | BR-04 | Must Have |
| BRL-10 | Excess trim must be monitored by comparing actual trim quantity against the defined standard trim allowance. | BR-04 | Must Have |
| BRL-11 | Stock-out incidents must be identified using the service reason code 'Stock-out'. | BR-05 | Must Have |
| BRL-12 | POS records flagged as 86'd must be audited against the service reason code to identify data-quality mismatches. | BR-05 | Must Have |
| BRL-13 | Waste reduction must be evaluated alongside stock-out performance to ensure service availability is not adversely affected. | BR-05 | Must Have |
| BRL-14 | Performance reporting must distinguish the Baseline period (Weeks 1–4) from the Pilot period (Weeks 5–8). | BR-06 | Must Have |
| BRL-15 | KPI reporting must use consistent calculation logic across the Baseline and Pilot periods. | BR-06 | Must Have |
| BRL-16 | All dashboard findings must clearly identify the dataset as simulated. | BR-06 | Must Have |

---

## 3. KPI Calculation Rules

| KPI ID | KPI | Calculation Rule |
|---|---|---|
| KPI-01 | Food Cost % | Purchases Cost / Net Sales × 100 |
| KPI-02 | Waste % of Purchases | Waste Cost / Purchases Cost × 100 |
| KPI-03 | Waste Value per Week | Total Waste Cost for Period / Number of Weeks |
| KPI-04 | Prep Yield vs Standard | Actual Yield % − Standard Yield % |
| KPI-05 | Receiving Shortage (₹) | Shortage Quantity × Unit Price |
| GR-01 | Stock-Out Incidents | Count of service exceptions coded 'Stock-out' |

---

## 4. Reporting Rules

- All financial values must be reported in Indian Rupees (₹).
- Food cost and waste percentages must be displayed consistently.
- Baseline and Pilot results must be presented separately.
- KPI calculations must use the same definitions across reporting periods.
- Stock-out incidents must be audited separately from POS 86'd flag mismatches.
- Dashboard interpretations must distinguish observed associations from proven causation.
- Simulated results must not be represented as actual restaurant performance.

---

## 5. Rule Ownership

| Role | Responsibility |
|---|---|
| Restaurant Owner | Approves business targets and reviews performance. |
| Executive Chef | Ensures kitchen operational rules are followed. |
| Receiving Personnel | Performs delivery quantity verification. |
| Kitchen Team | Follows preparation, FIFO, and waste recording procedures. |
| Business Analyst | Defines, documents, and validates business rules and KPI calculations. |

---

## 6. Document Status

This document defines the proposed business rules for the simulated La Chambre Royale case study. Rules may be refined during requirements validation and user acceptance testing.