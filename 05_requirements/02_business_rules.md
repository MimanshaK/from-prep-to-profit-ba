# Business Rules
## From Prep to Profit: La Chambre Royale

**Project:** Food Cost and Food Waste Control  
**Document Version:** 1.1  
**Author:** Mimansha Kalpasi  
**Status:** Draft  
**Project Type:** Simulated Business Analyst Case Study

---

## 1. Purpose

Defines consistent operational and analytical rules for KPI calculation, waste classification, receiving checks, prep yields, stock-out audits, and reporting.

## 2. Business Rules Catalogue

| Rule ID | Business Rule | Related Requirement | Priority |
|---|---|---|---|
| BRL-01 | Food Cost % = (Purchases Cost / Net Sales) × 100. | BR-01 | Must Have |
| BRL-02 | Target Food Cost % is ≤ 30.0%; values above target are flagged for review. | BR-01 | Must Have |
| BRL-03 | Waste cost = recorded quantity × applicable ingredient unit cost (INR). | BR-02 | Must Have |
| BRL-04 | Classify waste using predefined reason codes (`Spoilage/FIFO`, `Trim Waste`, `Over-prep`, `Portion Drift`, `Burnt/Remake`, `Customer Return`). | BR-02 | Must Have |
| BRL-05 | Support waste comparison by reason code, ingredient, and period. | BR-02 | Must Have |
| BRL-06 | Shortage qty = MAX(invoiced_qty - received_qty, 0). | BR-03 | Must Have |
| BRL-07 | Shortage value = shortage qty × unit price (INR). | BR-03 | Must Have |
| BRL-08 | Log scale-check status on deliveries; track coverage separately from causation. | BR-03 | Must Have |
| BRL-09 | Tie prep plans to rolling demand, standard yields, and shelf life. | BR-04 | Must Have |
| BRL-10 | Track excess trim against standard allowance; scope prep log to 8 perishables. | BR-04 | Must Have |
| BRL-11 | Count `GR-01` stock-outs strictly from records coded `Stock-out`. | BR-05 | Must Have |
| BRL-12 | Audit POS `is_86_flagged` mismatches separately from `GR-01`. | BR-05 | Must Have |
| BRL-13 | Evaluate waste reductions alongside `GR-01` to guard service availability. | BR-05 | Must Have |
| BRL-14 | Separate Baseline (W1–W4) and Pilot (W5–W8) in all views. | BR-06 | Must Have |
| BRL-15 | Apply identical KPI formulas across Baseline and Pilot. | BR-06 | Must Have |
| BRL-16 | Label all findings as simulated and distinguish correlation from causation. | BR-06 | Must Have |
| BRL-17 | Do not sum `kg` and `litre` quantities in `waste_log`; compare on INR cost. | BR-02, BR-06 | Must Have |

## 3. KPI Calculation Rules

| KPI ID | KPI | Calculation Rule |
|---|---|---|
| KPI-01 | Food Cost % | (Purchases Cost / Net Sales) × 100 |
| KPI-02 | Waste % of Purchases | (Waste Cost / Purchases Cost) × 100 |
| KPI-03 | Waste Value per Week | Total Waste Cost for Period / 4 (INR) |
| KPI-04 | Prep Yield vs Standard | Actual Yield % − Standard Yield % (pp) |
| KPI-05 | Receiving Shortage (₹) | Shortage Quantity × Unit Price (INR) |
| GR-01 | Stock-Out Incidents | Count of service exceptions coded `Stock-out` |

## 4. Reporting Rules

- Report currency in INR (₹) with consistent decimals.
- Keep POS `is_86_flagged` audits distinct from `GR-01`.
- Treat `Other Purchases` bridge variance as an unreconciled item until audited.