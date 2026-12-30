sql
-- ============================================================================
-- File: 00_data_validation.sql (Simulated data)
-- Project: From Prep to Profit: La Chambre Royale
-- Business Question: Are all 6 BigQuery tables complete, unique, referentially
--   intact, calendar-aligned, and free of key NULLs, period mismatches, or
--   invalid enum values before running KPI queries?
-- Grain: Table-level / dataset-level audit checks (1 summary row per check)
-- KPI ID: GR-01 (Data Governance & Pre-Analysis QA)
-- How to read the result: Every count/mismatch metric should equal 0 (except
--   row counts matching expected table sizes and distinct_days = 56). Any
--   non-zero anomaly count must be investigated and documented before reporting.
-- ============================================================================

-- 1. Row counts across all 6 tables
-- Expected result: daily_item_sales=627, item_master=15, prep_log=448,
--   purchases_receiving=200, recipes=32, waste_log=244.
-- Expected counts are documented for portfolio QA; confirm against the
-- current BigQuery dataset before treating them as validated.
SELECT 'daily_item_sales' AS table_name, COUNT(*) AS row_count FROM `from-prep-to-profit.la_chambre_royale.daily_item_sales`
UNION ALL SELECT 'item_master', COUNT(*) FROM `from-prep-to-profit.la_chambre_royale.item_master`
UNION ALL SELECT 'prep_log', COUNT(*) FROM `from-prep-to-profit.la_chambre_royale.prep_log`
UNION ALL SELECT 'purchases_receiving', COUNT(*) FROM `from-prep-to-profit.la_chambre_royale.purchases_receiving`
UNION ALL SELECT 'recipes', COUNT(*) FROM `from-prep-to-profit.la_chambre_royale.recipes`
UNION ALL SELECT 'waste_log', COUNT(*) FROM `from-prep-to-profit.la_chambre_royale.waste_log`
ORDER BY table_name;

-- 2. Primary key duplicate checks
-- Expected result: All 6 duplicate counts = 0.
SELECT
  (SELECT COUNT(*) - COUNT(DISTINCT item_id) FROM `from-prep-to-profit.la_chambre_royale.item_master`) AS dup_item_master,
  (SELECT COUNT(*) - COUNT(DISTINCT recipe_line_id) FROM `from-prep-to-profit.la_chambre_royale.recipes`) AS dup_recipes,
  (SELECT COUNT(*) - COUNT(DISTINCT receipt_id) FROM `from-prep-to-profit.la_chambre_royale.purchases_receiving`) AS dup_purchases,
  (SELECT COUNT(*) - COUNT(DISTINCT prep_id) FROM `from-prep-to-profit.la_chambre_royale.prep_log`) AS dup_prep,
  (SELECT COUNT(*) - COUNT(DISTINCT sales_line_id) FROM `from-prep-to-profit.la_chambre_royale.daily_item_sales`) AS dup_sales,
  (SELECT COUNT(*) - COUNT(DISTINCT waste_id) FROM `from-prep-to-profit.la_chambre_royale.waste_log`) AS dup_waste;

-- 3. Orphan foreign key checks (item_id)
-- Expected result: All 4 orphan counts = 0.
SELECT
  (SELECT COUNT(*) FROM `from-prep-to-profit.la_chambre_royale.recipes` r
   LEFT JOIN `from-prep-to-profit.la_chambre_royale.item_master` i ON r.item_id = i.item_id WHERE i.item_id IS NULL) AS orphan_recipes_item,
  (SELECT COUNT(*) FROM `from-prep-to-profit.la_chambre_royale.purchases_receiving` p
   LEFT JOIN `from-prep-to-profit.la_chambre_royale.item_master` i ON p.item_id = i.item_id WHERE i.item_id IS NULL) AS orphan_purchases_item,
  (SELECT COUNT(*) FROM `from-prep-to-profit.la_chambre_royale.prep_log` pr
   LEFT JOIN `from-prep-to-profit.la_chambre_royale.item_master` i ON pr.item_id = i.item_id WHERE i.item_id IS NULL) AS orphan_prep_item,
  (SELECT COUNT(*) FROM `from-prep-to-profit.la_chambre_royale.waste_log` w
   LEFT JOIN `from-prep-to-profit.la_chambre_royale.item_master` i ON w.item_id = i.item_id WHERE i.item_id IS NULL) AS orphan_waste_item;

-- 4. Calendar coverage check
-- Expected result: min_date = 2026-10-19, max_date = 2026-12-13, distinct_days = 56.
SELECT
  MIN(order_date) AS min_date,
  MAX(order_date) AS max_date,
  COUNT(DISTINCT order_date) AS distinct_days
FROM `from-prep-to-profit.la_chambre_royale.daily_item_sales`;

-- 5. Weekday balance check (8 occurrences of each weekday across distinct dates)
-- Expected result: 7 rows (Monday through Sunday), each with distinct_day_count = 8.
SELECT
  EXTRACT(DAYOFWEEK FROM order_date) AS weekday_num,
  FORMAT_DATE('%A', order_date) AS weekday_name,
  COUNT(DISTINCT order_date) AS distinct_day_count
FROM `from-prep-to-profit.la_chambre_royale.daily_item_sales`
GROUP BY weekday_num, weekday_name
ORDER BY weekday_num;

-- 6. NULL checks on key columns across tables
-- Expected result: Every NULL count = 0.
SELECT
  (SELECT COUNT(*) FROM `from-prep-to-profit.la_chambre_royale.item_master` WHERE item_id IS NULL OR item_name IS NULL) AS null_item_master_keys,
  (SELECT COUNT(*) FROM `from-prep-to-profit.la_chambre_royale.recipes` WHERE recipe_line_id IS NULL OR item_id IS NULL OR menu_item IS NULL) AS null_recipes_keys,
  (SELECT COUNT(*) FROM `from-prep-to-profit.la_chambre_royale.purchases_receiving` WHERE receipt_id IS NULL OR receipt_date IS NULL OR item_id IS NULL OR total_cost_inr IS NULL) AS null_purchases_keys,
  (SELECT COUNT(*) FROM `from-prep-to-profit.la_chambre_royale.prep_log` WHERE prep_id IS NULL OR prep_date IS NULL OR item_id IS NULL) AS null_prep_keys,
  (SELECT COUNT(*) FROM `from-prep-to-profit.la_chambre_royale.daily_item_sales` WHERE sales_line_id IS NULL OR order_date IS NULL OR menu_item IS NULL OR net_sales_inr IS NULL) AS null_sales_keys,
  (SELECT COUNT(*) FROM `from-prep-to-profit.la_chambre_royale.waste_log` WHERE waste_id IS NULL OR waste_date IS NULL OR item_id IS NULL OR waste_cost_inr IS NULL) AS null_waste_keys;

-- 7. week_no and period consistency check
-- Expected result: All 4 mismatch counts = 0 (Baseline = weeks 1..4, Pilot = weeks 5..8).
SELECT
  (SELECT COUNT(*) FROM `from-prep-to-profit.la_chambre_royale.purchases_receiving`
   WHERE NOT ((period = 'Baseline' AND week_no BETWEEN 1 AND 4) OR (period = 'Pilot' AND week_no BETWEEN 5 AND 8))) AS mismatch_purchases,
  (SELECT COUNT(*) FROM `from-prep-to-profit.la_chambre_royale.prep_log`
   WHERE NOT ((period = 'Baseline' AND week_no BETWEEN 1 AND 4) OR (period = 'Pilot' AND week_no BETWEEN 5 AND 8))) AS mismatch_prep,
  (SELECT COUNT(*) FROM `from-prep-to-profit.la_chambre_royale.daily_item_sales`
   WHERE NOT ((period = 'Baseline' AND week_no BETWEEN 1 AND 4) OR (period = 'Pilot' AND week_no BETWEEN 5 AND 8))) AS mismatch_sales,
  (SELECT COUNT(*) FROM `from-prep-to-profit.la_chambre_royale.waste_log`
   WHERE NOT ((period = 'Baseline' AND week_no BETWEEN 1 AND 4) OR (period = 'Pilot' AND week_no BETWEEN 5 AND 8))) AS mismatch_waste;

-- 8. Allowed values check for waste_log.stage and waste_log.reason_code
-- Expected result: Both invalid counts = 0.
-- The allowed enum values below are the documented values used in this
-- simulated dataset; verify them against BigQuery if the dataset is updated.
SELECT
  (SELECT COUNT(*) FROM `from-prep-to-profit.la_chambre_royale.waste_log`
   WHERE stage IS NULL OR stage NOT IN ('Storage', 'Daily Prep', 'Cooking/Portioning', 'Close')) AS invalid_stage_count,
  (SELECT COUNT(*) FROM `from-prep-to-profit.la_chambre_royale.waste_log`
   WHERE reason_code IS NULL OR reason_code NOT IN (
     'Spoilage/FIFO', 'Portion Drift', 'Trim Waste', 'Burnt/Remake', 'Customer Return', 'Over-prep'
   )) AS invalid_reason_code_count;

-- 9. Arithmetic reconciliation drift check
-- Expected result: All 3 drift counts = 0.
SELECT
  (SELECT COUNT(*) FROM `from-prep-to-profit.la_chambre_royale.purchases_receiving`
   WHERE ABS(variance_qty - (received_qty - invoiced_qty)) > 0.02) AS recv_var_drift,
  (SELECT COUNT(*) FROM `from-prep-to-profit.la_chambre_royale.daily_item_sales`
   WHERE ABS(net_sales_inr - (gross_sales_inr - comp_or_return_inr)) > 0.02) AS sales_net_drift,
  (SELECT COUNT(*) FROM `from-prep-to-profit.la_chambre_royale.prep_log`
   WHERE ABS(trim_loss_qty - (actual_raw_qty - usable_prepped_qty)) > 0.02) AS prep_trim_drift;
