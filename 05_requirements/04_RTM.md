# Requirements Traceability Matrix (RTM)
## From Prep to Profit: La Chambre Royale

**Project:** Food Cost and Food Waste Control  
**Document Version:** 1.0  
**Status:** Draft  
**Author:** Mimansha Kalpasi  
**Project Type:** Simulated Business Analyst Case Study

---

## 1. Purpose

This Requirements Traceability Matrix maps each business requirement (`BR-01`–`BR-06`) to business rules, user stories, KPI/SQL/Power BI deliverables, and UAT test cases.

---

## 2. Traceability Matrix

| BR ID | Business Requirement | Business Rules | User Stories | KPI / Analytics Basis | Power BI Page | UAT ID |
|---|---|---|---|---|---|---|
| BR-01 | Monitor Food Cost % against 30.0% target | BRL-01, BRL-02, BRL-14, BRL-15 | US-01, US-06, US-08 | KPI-01 (`purchases / net_sales * 100`) | Executive Overview | UAT-01 |
| BR-02 | Identify and quantify waste by reason and ingredient | BRL-03, BRL-04, BRL-05, BRL-10, BRL-17 | US-02, US-07 | KPI-02, KPI-03 | Waste & Receiving | UAT-02, UAT-03 |
| BR-03 | Detect receiving shortages vs. invoiced quantities | BRL-06, BRL-07, BRL-08 | US-03 | KPI-05 + scale-check rate | Waste & Receiving | UAT-04 |
| BR-04 | Improve prep planning using demand & standard yields | BRL-09, BRL-10 | US-04 | KPI-04 + excess trim (kg) | Prep & Kitchen Ops | UAT-05 |
| BR-05 | Monitor stock-outs alongside waste reduction | BRL-11, BRL-12, BRL-13 | US-05, US-09 | GR-01 + POS `is_86_flagged` audit | Prep & Kitchen Ops | UAT-06 |
| BR-06 | Compare Baseline (W1–W4) vs. Pilot (W5–W8) | BRL-14, BRL-15, BRL-16 | US-06, US-07, US-08 | All KPIs + bridge & caveats | All 3 pages | UAT-07, UAT-08 |
