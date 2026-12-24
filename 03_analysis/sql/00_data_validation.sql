-- 1. Row counts across all 6 tables
SELECT 'daily_item_sales' AS table_name, COUNT(*) AS row_count FROM `from-prep-to-profit.la_chambre_royale.daily_item_sales`
UNION ALL SELECT 'item_master', COUNT(*) FROM `from-prep-to-profit.la_chambre_royale.item_master`
UNION ALL SELECT 'prep_log', COUNT(*) FROM `from-prep-to-profit.la_chambre_royale.prep_log`
UNION ALL SELECT 'purchases_receiving', COUNT(*) FROM `from-prep-to-profit.la_chambre_royale.purchases_receiving`
UNION ALL SELECT 'recipes', COUNT(*) FROM `from-prep-to-profit.la_chambre_royale.recipes`
UNION ALL SELECT 'waste_log', COUNT(*) FROM `from-prep-to-profit.la_chambre_royale.waste_log`
ORDER BY table_name;

-- 2. Primary key duplicate checks
SELECT
  (SELECT COUNT(*) - COUNT(DISTINCT item_id) FROM `from-prep-to-profit.la_chambre_royale.item_master`) AS dup_item_master,
  (SELECT COUNT(*) - COUNT(DISTINCT recipe_line_id) FROM `from-prep-to-profit.la_chambre_royale.recipes`) AS dup_recipes,
  (SELECT COUNT(*) - COUNT(DISTINCT receipt_id) FROM `from-prep-to-profit.la_chambre_royale.purchases_receiving`) AS dup_purchases,
  (SELECT COUNT(*) - COUNT(DISTINCT prep_id) FROM `from-prep-to-profit.la_chambre_royale.prep_log`) AS dup_prep,
  (SELECT COUNT(*) - COUNT(DISTINCT sales_line_id) FROM `from-prep-to-profit.la_chambre_royale.daily_item_sales`) AS dup_sales,
  (SELECT COUNT(*) - COUNT(DISTINCT waste_id) FROM `from-prep-to-profit.la_chambre_royale.waste_log`) AS dup_waste;

-- 3. Orphan foreign key checks (item_id)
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
SELECT
  MIN(order_date) AS min_date,
  MAX(order_date) AS max_date,
  COUNT(DISTINCT order_date) AS distinct_days
FROM `from-prep-to-profit.la_chambre_royale.daily_item_sales`;

-- 5. Arithmetic reconciliation drift check
SELECT
  (SELECT COUNT(*) FROM `from-prep-to-profit.la_chambre_royale.purchases_receiving`
   WHERE ABS(variance_qty - (received_qty - invoiced_qty)) > 0.02) AS recv_var_drift,
  (SELECT COUNT(*) FROM `from-prep-to-profit.la_chambre_royale.daily_item_sales`
   WHERE ABS(net_sales_inr - (gross_sales_inr - comp_or_return_inr)) > 0.02) AS sales_net_drift,
  (SELECT COUNT(*) FROM `from-prep-to-profit.la_chambre_royale.prep_log`
   WHERE ABS(trim_loss_qty - (actual_raw_qty - usable_prepped_qty)) > 0.02) AS prep_trim_drift;