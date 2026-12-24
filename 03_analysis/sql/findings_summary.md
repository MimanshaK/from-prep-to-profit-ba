# Findings Summary — From Prep to Profit: La Chambre Royale

- **Scope:** 56 days (Oct 19 – Dec 13, 2026), split into **Baseline** (Weeks 1–4, Oct 19 – Nov 15) and **Pilot** (Weeks 5–8, Nov 16 – Dec 13).
- **Target:** Food Cost % ≤ 30.0% (INR ₹).
- **COGS Proxy Caveat:** Purchases (`purchases_receiving.total_cost_inr`) approximate COGS because physical opening/closing inventory counts are not in the dataset.

## Executive Reconciliation (Baseline vs. Pilot)

| Metric | Baseline (W1–W4) | Pilot (W5–W8) | Change |
| :--- | ---: | ---: | :--- |
| **Food Cost %** (Purchases / Net Sales) | 34.86% | 30.44% | **-4.42 pp** (W7: 29.8%, W8: 29.1%) |
| **Net Sales (₹)** | 12,17,020.00 | 12,21,710.00 | +4,690.00 (+0.4%) |
| **Purchases (₹)** | 4,24,291.27 | 3,71,875.77 | **-52,415.50 (-12.4%)** |
| **Scale-Checked Deliveries** | 41 / 100 (41.0%) | 91 / 100 (91.0%) | **+50.0 pp** |
| **Short-Weight Loss (₹)** | 9,259.80 | 747.53 | **-8,512.27 (-91.9%)** |
| **Excess Trim Loss (8 perishables)** | 70.55 | 15.75 | **-54.80 (-77.7%)** |
| **Total Waste Cost (₹)** | 68,445.56 | 13,034.14 | **-55,411.42 (-81.0%)** |
| **86-Flagged Lines** | 26 | 3 | **-23 (-88.5%)** |
| **Comps / Returns (₹)** | 26,890.00 | 8,780.00 | **-18,110.00 (-67.3%)** |
| **POS Flag Mismatches (`true` + `Quality`/`Delay`)** | 4 rows (₹2,940) | 0 rows | **-4 rows (-100.0%)** |

## Key Findings by Workstream

1. **Weekly Food Cost Trajectory (`01_weekly_food_cost.sql`)**
   - Improved steadily from **36.0%** (W1) to **29.1%** (W8).
   - Crossed the **≤ 30.0%** threshold in **Week 7** (29.8%) and held it in **Week 8** (29.1%), though the 4-week Pilot average (30.44%) remained 0.44 pp above target.

2. **Receiving & Supplier Variance (`02_receiving_variance.sql`)**
   - Short-weight loss dropped **91.9%** (₹9,259.80 → ₹747.53) as scale checks rose from 41% to 91%.
   - **Alpine Dairy Co.** was the largest Baseline leak (₹5,278.18; 10/32 checked → ₹376.35; 32/32 checked).
   - **Watch-out:** **Royal Wholesale Foods** slipped from 16/16 checked (₹0 loss) in Baseline to 9/16 checked (₹242.65 loss) in Pilot.

3. **Prep Yield & Excess Trim (`03_prep_trim_variance.sql`)**
   - Across the **8 tracked perishables**, excess trim fell **77.7%** (70.55 → 15.75) and average yield gap vs. standard shrank from **-6.97 pp** to **-1.70 pp**.
   - **Tomatoes (Roma)** (10.12 → 1.95), **Bell Peppers (Assorted)** (9.74 → 1.42), and **Salmon Fillet** (9.29 → 2.22) saw the steepest drops.

4. **Waste Pareto (`04_waste_pareto.sql`)**
   - Waste cost fell **81.0%** (₹68,445.56 → ₹13,034.14) and events fell **52.1%** (165 → 79).
   - **Spoilage/FIFO** (Storage + Close) remained the top driver in both periods (₹28,440.58 → ₹6,385.55; 49.0% of Pilot waste).
   - **Over-prep** rose as a share of remaining waste (10.1% → 27.0%), signaling par-level tuning as the next lever.

5. **Service Exceptions & Data Governance (`05_service_exceptions_audit.sql`)**
   - Comps/returns fell **67.3%** (₹26,890 → ₹8,780) and stock-out lines fell **88.5%** (26 → 3).
   - **4 Baseline rows** (2 `Quality`, 2 `Delay`; ₹2,940) carried `is_86_flagged = true` and were left untouched in BigQuery for POS validation-rule documentation.

## Governance & Documentation Follow-Ups
- Add `recipes.is_proxy` (`BOOL`) to `data_dictionary.md`.
- Record the COGS proxy, 8-perishable `prep_log` scope, and 4 Baseline POS mismatches in `assumptions_register.md`.