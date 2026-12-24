# Analysis Guide — From Prep to Profit: La Chambre Royale

> **SIMULATED DATA NOTICE:** All source tables and query outputs in this folder represent simulated restaurant operations (`from-prep-to-profit.la_chambre_royale`). Figures are illustrative for portfolio demonstration.

This folder contains the BigQuery SQL scripts, exported result CSVs, and documented findings for the 8-week operational analysis covering **Baseline (Weeks 1–4: 19 Oct – 15 Nov 2026)** and **Pilot (Weeks 5–8: 16 Nov – 13 Dec 2026)**.

---

## Folder Structure

```text
03_analysis/
├── README.md                  # This guide
├── findings_summary.md        # Executive KPI summary, insights, recommendations, and limitations
├── sql/                       # BigQuery Standard SQL scripts (run in order 00–06)
│   ├── 00_data_validation.sql
│   ├── 01_weekly_food_cost.sql
│   ├── 02_receiving_variance.sql
│   ├── 03_prep_trim_variance.sql
│   ├── 04_waste_pareto.sql
│   ├── 05_service_exceptions_audit.sql
│   └── 06_kpi_summary_by_period.sql
└── results/                   # Exported CSV outputs from BigQuery for audit transparency
    ├── 01_weekly_food_cost.csv
    ├── 02_receiving_variance.csv
    ├── 03_prep_trim_variance_by_item.csv
    ├── 03_prep_trim_variance_by_period.csv
    ├── 04_waste_by_reason.csv
    ├── 04_waste_by_reason_stage.csv
    ├── 05_pos_flag_mismatches.csv
    ├── 05_service_exceptions_summary.csv
    ├── 05_stockouts_by_weekday.csv
    └── 06_kpi_summary_by_period.csv
```