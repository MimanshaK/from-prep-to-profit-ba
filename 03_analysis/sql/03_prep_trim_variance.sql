-- ============================================================================
-- File: 03_prep_trim_variance.sql (Simulated data)
-- Project: From Prep to Profit: La Chambre Royale
-- Business Question: How much excess trim loss (kg) and yield gap (pp)
--   occurred across the 8 perishable ingredients in prep_log between Baseline
--   and Pilot?
-- Grain:
--   Query 1 = 1 row per period and item_name (16 rows expected)
--   Query 2 = 1 row per period (2 rows total)
-- KPI ID: KPI-05 (Prep Yield & Excess Trim Loss)
-- How to read the result:
--   Compare actual_yield_pct (%) against standard_yield_pct (%) and inspect
--   total_excess_trim_qty_kg (kg). All aggregations sum unrounded values first
--   and round once at output to avoid rounding drift.
-- ============================================================================

-- Query 1: Item-level prep yield and excess trim variance (8 perishables)
SELECT
  p.period,
  i.item_name,
  ROUND(AVG(i.standard_yield_pct), 2) AS standard_yield_pct,
  ROUND(AVG(p.actual_yield_pct), 2) AS actual_yield_pct,
  ROUND(SUM(p.actual_raw_qty), 2) AS total_raw_qty_kg,
  ROUND(SUM(p.trim_loss_qty), 2) AS total_trim_loss_qty_kg,
  ROUND(SUM(p.excess_trim_loss_qty), 2) AS total_excess_trim_qty_kg
FROM `from-prep-to-profit.la_chambre_royale.prep_log` AS p
JOIN `from-prep-to-profit.la_chambre_royale.item_master` AS i
  ON p.item_id = i.item_id
GROUP BY p.period, i.item_name
ORDER BY p.period, total_excess_trim_qty_kg DESC, i.item_name;

-- Query 2: Period-level total excess trim and yield gap (8 perishables)
SELECT
  p.period,
  COUNT(*) AS prep_batches,
  ROUND(SUM(p.actual_raw_qty), 2) AS total_raw_qty_kg,
  ROUND(SUM(p.trim_loss_qty), 2) AS total_trim_loss_qty_kg,
  ROUND(SUM(p.excess_trim_loss_qty), 2) AS total_excess_trim_qty_kg,
  ROUND(AVG(p.actual_yield_pct), 2) AS avg_actual_yield_pct,
  ROUND(AVG(i.standard_yield_pct), 2) AS avg_standard_yield_pct,
  ROUND(AVG(p.actual_yield_pct - i.standard_yield_pct), 2) AS avg_yield_gap_pp
FROM `from-prep-to-profit.la_chambre_royale.prep_log` AS p
JOIN `from-prep-to-profit.la_chambre_royale.item_master` AS i
  ON p.item_id = i.item_id
GROUP BY p.period
ORDER BY p.period;