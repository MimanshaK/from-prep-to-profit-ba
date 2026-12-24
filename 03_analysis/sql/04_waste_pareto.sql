-- File: 04_waste_pareto.sql (Simulated data)
-- Business question: Which waste reasons cost the most, and did that change
--   between Baseline and Pilot?
-- Grain: Query A = 1 row per period and reason_code (12 rows).
--        Query B = 1 row per period, reason_code and stage (16 rows).
-- KPI IDs: KPI-02 and KPI-03.
-- Note: waste_qty mixes kg and litre, so only waste cost (₹) is summed.
-- How to read: the biggest cost is the top driver. Shares and the cumulative
--   Pareto line are calculated in Excel or Power BI from these totals.
-- Expected: Spoilage/FIFO is the top reason in both periods
--   (Baseline about ₹28,441; Pilot about ₹6,386).

-- Query A: waste by reason
SELECT
  period,
  reason_code,
  COUNT(*) AS waste_events,
  ROUND(SUM(waste_cost_inr), 2) AS total_waste_cost_inr
FROM `from-prep-to-profit.la_chambre_royale.waste_log`
GROUP BY period, reason_code
ORDER BY period, total_waste_cost_inr DESC, reason_code;

-- Query B: waste by reason and stage
SELECT
  period,
  reason_code,
  stage,
  COUNT(*) AS waste_events,
  ROUND(SUM(waste_cost_inr), 2) AS total_waste_cost_inr
FROM `from-prep-to-profit.la_chambre_royale.waste_log`
GROUP BY period, reason_code, stage
ORDER BY period, total_waste_cost_inr DESC, reason_code, stage;ßß