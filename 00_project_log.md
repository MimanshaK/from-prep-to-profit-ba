# Project Log: From Prep to Profit: La Chambre Royale

**Case Study:** La Chambre Royale (60-seat restaurant with a small delivery arm; contemporary continental with Indian influence; 8 dishes, 15 ingredients; simulated portfolio data)  
**Study Window (Simulated, 56 days):** Weeks 1–4 (19 Oct–15 Nov 2026) Baseline via manual waste audit | Weeks 5–8 (16 Nov–13 Dec 2026) Pilot of To-Be controls  
**Target Benchmark:** Food Cost % ≤ 30.0% (tracked weekly; all monetary figures in Indian Rupees, ₹)  
**Last Updated:** December 29, 2026  

---

## Final Milestone Summary

* **Business Context & KPIs (`01_business_context/`):** Complete. Harmonized `business_fact_sheet.md`, `problem_statement_and_scope.docx`, `project_charter.docx` (updated to three-page Power BI dashboard), and `kpi_dictionary.docx` (populated Baseline/Pilot results for `KPI-01`–`KPI-05` and aligned `GR-01`).

* **Elicitation & Discovery (`01_business_context/`):** Complete. `interview_guide.docx`, `observation_checklist.docx`, and `simulated_elicitation_notes.docx` labeled as assumed/simulated.

* **Data & Analysis (`02_data/`, `03_analysis/`):** Complete. Six simulated CSVs loaded into BigQuery (`from-prep-to-profit.la_chambre_royale`), SQL scripts (`00`–`06`) executed, and exports verified for Baseline vs. Pilot parity (including Waste % of Purchases: 16.13% Baseline → 3.50% Pilot).

* **Process Maps (`04_process_maps/`):** Complete. As-Is and To-Be draw.io workflows plus `process_walkthrough.md` updated with `BR-01`–`BR-06` links.

* **Requirements & Governance (`05_requirements/`):** Complete — Portfolio Artifact (`01_BRD.md` through `08_change_management.md`), including RTM, RAM, UAT Plan, Risk Register, and Change Management Plan.

* **Dashboard (`06_dashboard/`):** Complete. Three-page Power BI dashboard (`Executive Overview`, `Waste & Receiving`, `Prep & Kitchen Ops`).

* **Final Report (`07_final_report/final.md`):** Complete. Consolidated findings, bridge caveats, recommendations, and governance summary.

---

## Pending / Future Work (Out of Scope for v1)

* Physical inventory counts and reconciliation of the `Other Purchases` food-cost bridge item (~₹11.5k).
* Live restaurant implementation, real stakeholder interviews, and causal evaluation of scale checks.
* Schema cleanup of the 4 Baseline POS `is_86_flagged` mismatch rows (`ORD-00002`, `ORD-00060`, `ORD-00217`, `ORD-00271`).
