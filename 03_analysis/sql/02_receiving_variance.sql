-- ============================================================================
-- File: 02_receiving_variance.sql (Simulated data)
-- Project: From Prep to Profit: La Chambre Royale
-- Business Question: Which suppliers drove short-weight receiving losses, and
--   how did scale-check coverage and shortage rates shift between Baseline
--   and Pilot?
-- Grain: 1 row per period and supplier_name (8 rows total across 4 suppliers)
-- KPI ID: KPI-02 (Receiving & Supplier Variance)
-- How to read the result: Track scale_checked_deliveries / total_deliveries
--   alongside short_weight_loss_inr (₹). Note that before/after totals do not
--   by themselves prove causation—compare shortage rates within checked vs.
--   unchecked deliveries (especially small Pilot unchecked n = 9).
-- ============================================================================

SELECT
  period,
  supplier_name,
  COUNT(*) AS total_deliveries,
  COUNTIF(scale_checked = TRUE) AS scale_checked_deliveries,
  COUNTIF(variance_qty < 0) AS short_weight_deliveries,
  ROUND(SUM(total_cost_inr), 2) AS total_spend_inr,
  ROUND(SUM(CASE WHEN variance_qty < 0 THEN ABS(variance_qty) * unit_price_inr ELSE 0 END), 2) AS short_weight_loss_inr
FROM `from-prep-to-profit.la_chambre_royale.purchases_receiving`
GROUP BY period, supplier_name
ORDER BY period, short_weight_loss_inr DESC;