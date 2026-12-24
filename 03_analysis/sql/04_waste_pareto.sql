SELECT
  period,
  reason_code,
  stage,
  COUNT(*) AS waste_events,
  ROUND(SUM(waste_qty), 2) AS total_waste_qty,
  ROUND(SUM(waste_cost_inr), 2) AS total_waste_cost_inr
FROM `from-prep-to-profit.la_chambre_royale.waste_log`
GROUP BY period, reason_code, stage
ORDER BY period, total_waste_cost_inr DESC;