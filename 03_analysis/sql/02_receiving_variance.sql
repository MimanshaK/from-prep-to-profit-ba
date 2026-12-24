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