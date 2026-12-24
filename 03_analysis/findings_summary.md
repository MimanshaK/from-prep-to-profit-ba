# Findings Summary — From Prep to Profit: La Chambre Royale

> **SIMULATED DATA NOTICE:** All figures, transactions, operational events, and pilot improvements in this report are simulated for portfolio demonstration purposes (`from-prep-to-profit.la_chambre_royale`). Results are illustrative and larger than typical real-world kitchens achieve in a 4-week pilot window.

**Analysis Window:**
* **Baseline (Weeks 1–4):** 19 Oct – 15 Nov 2026
* **Pilot (Weeks 5–8):** 16 Nov – 13 Dec 2026

---

## Executive KPI Summary

| KPI ID | Metric | Baseline (W1–W4) | Pilot (W5–W8) | Change | Target / Note |
| :--- | :--- | ---: | ---: | ---: | :--- |
| **KPI-01** | **Food Cost %** (Purchases / Net Sales) | 34.86% | 30.44% | -4.42 pp | Target: ≤ 30.0% (met in W7–W8) |
| **KPI-01** | Net Sales | ₹1,217,020.00 | ₹1,221,710.00 | +₹4,690.00 (+0.4%) | Denominator (627 sales lines in total) |
| **KPI-01** | Purchases (COGS proxy) | ₹424,291.27 | ₹371,875.77 | -₹52,415.50 (-12.4%) | No opening/closing inventory |
| **KPI-02** | **Waste % of Purchases** | 16.13% | 3.50% | -12.63 pp | Verified in BigQuery |
| **KPI-03** | **Total Waste Cost** | ₹68,445.56 | ₹13,034.14 | -₹55,411.42 (-81.0%) | Events: 165 → 79 |
| **KPI-04** | **Short-Weight Loss** (Receiving) | ₹9,259.80 | ₹747.53 | -₹8,512.27 (-91.9%) | Scale-checked: 41/100 → 91/100 |
| **KPI-05** | **Excess Trim Loss** (8 Perishables) | 70.57 kg | 15.76 kg | -54.81 kg (-77.7%) | Yield gap: -6.97 pp → -1.71 pp |
| **GR-01** | **Stock-outs** (`service_reason_code = 'Stock-out'`) | 22 lines | 3 lines | -19 lines (-86.4%) | Excludes 4 mismatched 86-flag rows |
| *Support* | Comps & Returns | ₹26,890.00 | ₹8,780.00 | -₹18,110.00 (-67.3%) | Supporting service metric |

---

## Key Findings

### 1. Weekly Food Cost % Trajectory (KPI-01)
Food Cost % fell from **34.86%** in Baseline to **30.44%** in Pilot (-4.42 pp). Weekly performance trended steadily downward:
* **Baseline:** W1: 36.0% | W2: 35.2% | W3: 34.6% | W4: 33.8%
* **Pilot:** W5: 32.0% | W6: 30.8% | W7: **29.8%** | W8: **29.1%**

The 4-week Pilot average (30.44%) remains **0.44 pp above** the 30.0% target, but the final two weeks (W7 and W8) were below it.

**Cost of the gap (simulated):** Over the four Baseline weeks, purchases were **₹59,185.27** higher than a 30.0% food cost would have allowed (about ₹14,800 per week).

**So what:** If the W7–W8 level holds, food cost stays under the 30.0% target. The blended Pilot average still includes the transition weeks (W5–W6).

#### Food Cost % Bridge (Baseline 34.86% → Pilot 30.44%)

| Driver | Impact (pp) | Notes |
| :--- | ---: | :--- |
| Baseline Food Cost % | **34.86%** | Starting 4-week average |
| Lower Waste Cost | -4.54 pp | Waste fell ₹55,411.42 |
| Lower Short-Weight Loss | -0.70 pp | Receiving shortage fell ₹8,512.27 |
| Other Purchases (unexplained) | +0.81 pp | Residual gap (about ₹11,500) |
| **Pilot Food Cost %** | **30.44%** | **Net change: -4.42 pp** |

> **Reconciliation Note:** This bridge does **not** fully reconcile. Waste and short-weight losses together fell by **₹63,923.69**, whereas total purchases fell by only **₹52,415.50**, which leaves an unexplained increase of about **₹11,500** (+0.81 pp) in other purchases. `purchases_receiving` and `waste_log` were generated independently in the simulated dataset, so they do not tie out rupee for rupee. Figures are rounded, so the steps may differ from the totals by 0.01 pp.

---

### 2. Waste Pareto & Mix Shift (KPI-02, KPI-03)
Total waste cost dropped **81.0%** from **₹68,445.56** (165 events) to **₹13,034.14** (79 events). `waste_log` mixes `kg` (13 items) and `litre` (2 items), so comparisons use cost (₹) only.

| Reason Code | Baseline Share (%) | Pilot Share (%) | Key Takeaway |
| :--- | ---: | ---: | :--- |
| **Spoilage/FIFO** | 41.6% | 49.0% | Largest cost driver in both periods |
| **Over-prep** | 10.1% (₹6,901.11) | 27.0% (₹3,516.89) | Share rose +16.9 pp, but cost fell ₹3,384.22 |
| **Trim Waste** | 13.8% | 9.5% | Share decreased |
| **Customer Return** | 8.1% | 6.3% | Share decreased |
| **Burnt/Remake** | 12.6% | 4.2% | Sharp drop in share |
| **Portion Drift** | 13.9% | 4.0% | Sharp drop in share |

**So what:** Even after an 81.0% overall drop, **Spoilage/FIFO** and **Over-prep** make up **76.0%** of the remaining Pilot waste cost. Further savings point to better stock rotation and prep quantities rather than broad cuts.

---

### 3. Receiving Short-Weight Loss & Scale Checks (KPI-04)
Short-weight losses fell from **₹9,259.80** in Baseline to **₹747.53** in Pilot (-₹8,512.27, -91.9%). Scale-check coverage rose from **41/100 deliveries (41.0%)** to **91/100 (91.0%)**.

However, **this before/after drop does NOT prove causation**. Comparing shortage rates *within* each period shows an inconsistent pattern:
* **Baseline:** Unchecked deliveries had a **59.3%** shortage rate (*n* = 59); checked deliveries had **0.0%** (*n* = 41).
* **Pilot:** Unchecked deliveries had an **11.1%** shortage rate (*n* = 9, small sample), nearly the same as checked deliveries at **11.0%** (*n* = 91).

By supplier, Alpine Dairy Co. was the largest Baseline loss (₹5,278.18). Royal Wholesale Foods slipped from 16/16 deliveries checked (₹0 loss) to 9/16 (₹242.65 loss).

**So what:** The data shows shortages fell but cannot say why, because checked deliveries were not clearly better in the Pilot. Making scale checks universal (every delivery, every supplier) removes the blind spot and makes the effect measurable.

---

### 4. Prep Yield & Excess Trim Loss (KPI-05)
Across the **8 perishable ingredients** tracked in `prep_log` (all in `kg`), excess trim loss fell from **70.57 kg** in Baseline to **15.76 kg** in Pilot (-54.81 kg, -77.7%). The average yield gap versus standard narrowed from **-6.97 pp** to **-1.71 pp**.

**So what:** The fall in excess trim is consistent with the standard-yield and trim targets introduced as Pilot controls (simulated). The rupee value of this saving is not calculated here.

---

### 5. Service Exceptions & POS Data Quality (GR-01)
True stock-outs (defined strictly as `service_reason_code = 'Stock-out'`) fell from **22 lines** in Baseline to **3 lines** in Pilot (**-86.4%**). Comps and returns fell from **₹26,890.00** to **₹8,780.00** (-₹18,110.00, -67.3%).

**Guardrail check:** Stock-outs fell while waste fell 81.0%, so the lower waste was not achieved by running out of dishes.

**By weekday:** Baseline stock-outs were most frequent on Fridays (6), Tuesdays (5) and Saturdays (4). The 3 Pilot stock-outs fell on Saturday (2) and Sunday (1).

**POS flag audit:** Raw `is_86_flagged = TRUE` lines number **26** in Baseline vs **3** in Pilot. In `05_service_exceptions_audit.sql`, **4 Baseline rows** (2 `Quality`, 2 `Delay`; **₹2,940.00** total comps/returns) carry `is_86_flagged = TRUE` alongside non-stock-out reason codes. The Pilot had **0** such rows. These rows are left unedited in the raw tables for audit transparency.

**So what:** Relying on `is_86_flagged` overstates Baseline stock-outs by 4 lines (18.2%) and mixes availability problems with service-delay and quality comps.

---

## Recommendations

| # | Recommendation | Owner / Timing | Target KPI |
| :--- | :--- | :--- | :--- |
| **R1** | **Weekday prep guide:** set daily prep quantities by weekday from recent sales to reduce Over-prep (27.0% of Pilot waste). | Head Chef / Weekly | **KPI-02, KPI-03** |
| **R2** | **FIFO labels and smaller orders for short-life items:** date every container and order dairy, protein and produce in smaller, more frequent amounts to reduce Spoilage/FIFO (49.0% of Pilot waste). | Store & Purchase In-charge / Daily | **KPI-02, KPI-03** |
| **R3** | **Scale-check every delivery:** weigh all deliveries from all suppliers, including Royal Wholesale Foods, and record the result. | Store & Purchase In-charge / Every delivery | **KPI-04** |
| **R4** | **POS validation rule:** block `is_86_flagged = TRUE` unless `service_reason_code = 'Stock-out'`. | Owner with the POS vendor / One-time | **GR-01** |
| **R5** | **Weekly KPI review:** every Monday, review food cost % against the 30.0% target with waste, short-weight loss and stock-outs. | Owner / Weekly | **KPI-01 to KPI-05, GR-01** |

---

## Limitations
* **Simulated Data:** All tables represent simulated operations (`from-prep-to-profit.la_chambre_royale`); improvements between Baseline and Pilot are illustrative rather than real-world benchmarks.
* **Purchases as COGS Proxy:** Opening and closing inventory counts are absent, so `purchases_receiving.total_cost_inr / daily_item_sales.net_sales_inr` is used as a proxy for Food Cost %.
* **Partial Prep Coverage:** `prep_log` covers only **8 perishable ingredients** (all `kg`), not the full 15-item catalogue.
* **Unreconciled Recipes:** `recipes.csv` is reference-only and was not reconciled to purchases (recipe cost implies about 20% food cost vs about 32.6% overall from purchases).
* **Independent Tables:** Purchases and waste were generated independently, so the food cost bridge does not fully reconcile.
* **Illustrative Pilot Size:** A 4-week window and small subsets (such as the 9 unchecked Pilot deliveries) limit causal inference.