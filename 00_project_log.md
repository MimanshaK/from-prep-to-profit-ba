# Project Log: From Prep to Profit: La Chambre Royale

**Case Study:** La Chambre Royale (60-seat restaurant with a small delivery arm; contemporary continental with Indian influence; 8 dishes, 15 ingredients; simulated portfolio data)  
**Study Window (Simulated, 56 days):** Weeks 1–4 (19 Oct–15 Nov 2026) Baseline via manual waste audit | Weeks 5–8 (16 Nov–13 Dec 2026) Pilot of To-Be controls  
**Target Benchmark:** Food Cost % ≤ 30.0% (tracked weekly; all monetary figures in Indian Rupees, ₹)  
**Last Updated:** December 19, 2026  

---

## Current Status

* **Phases 1 & 2 (Business Context, Framing & KPIs):** Harmonized in place in `01_business_context/` (`business_fact_sheet.md`, `problem_statement_and_scope.docx`, `project_charter.docx`, `kpi_dictionary.docx` simplified to 5 headline KPIs + 1 guardrail).
* **Phase 3 (Elicitation & Discovery):** Relabeled with assumed/simulated framing (`interview_guide.docx`, `observation_checklist.docx`, `simulated_elicitation_notes.docx`).
* **Process & Data Alignment:** `process_walkthrough.md` updated with stage IDs (`P1–P7` / `C1–C7`), `daily_item_sales`, KPI IDs, and linked-requirement placeholders; original `02_data/` filenames preserved in place with original numeric values intact (`waste is not recorded routinely`; costs reviewed only once a month in monthly P&L).
* **Next Up:** Finalize `FUTURE_WORK.md`, verify repo hygiene, commit updates to `main`, and start SQL/Excel analysis + dashboard build.

---

## Milestone Log

### Phase 1 & Phase 2 — Business Context, Scope, Stakeholders & KPIs
* Updated `problem_statement_and_scope.docx` (title, cuisine, `"reviewed only once a month"`, 8 dishes / 15 ingredients scope note, ≤ 30.0% food cost target, post-baseline waste target, and simulated cost-of-inaction placeholder).
* Simplified `kpi_dictionary.docx` to `KPI-01`–`KPI-05` plus `GR-01` (stock-out guardrail) with `To be calculated` Baseline/Pilot columns and supporting metrics separated.
* Harmonized `business_fact_sheet.md` and `project_charter.docx` (removed stale phase references; aligned to 56-day Baseline/Pilot premise).

### Phase 3 — Elicitation & Discovery (Updated December 19, 2026)
* **`interview_guide.docx`:** Standardized title and aligned simulated scope note (`8 dishes, 15 ingredients`).
* **`observation_checklist.docx`:** Standardized title and clarified assumed/illustrative observation framing.
* **`simulated_elicitation_notes.docx`:** Relabeled as assumed stakeholder perspectives and illustrative observation scenarios (no real interviews) with Baseline/Pilot premise.

### Process & Data Harmonization (December 19, 2026)
* **`process_walkthrough.md`:** Aligned to `daily_item_sales`, stage IDs, KPI IDs, and `to be added` requirement column.
* **`02_data/`:** Updated `recipes.csv` (with Mozzarella ricotta proxy note) and aligned `02_data/` CSVs in place without altering numeric values.

---

## Next Action Items

* [ ] Save `FUTURE_WORK.md` and confirm all harmonized files are saved in their target folders.
* [ ] Compress embedded stakeholder matrix image in `problem_statement_and_scope.docx` under 400 KB and re-export diagrams (≥ 2400 px wide) if needed.
* [ ] Run `git add .`, commit harmonized docs and data updates, and push to `main`.
* [ ] Run Baseline vs. Pilot SQL/Excel checks and build the 1-page dashboard, BRD, and final report.