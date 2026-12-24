SELECT
  p.period,
  i.item_name,
  ROUND(AVG(i.standard_yield_pct), 2) AS standard_yield_pct,
  ROUND(AVG(p.actual_yield_pct), 2) AS actual_yield_pct,
  ROUND(SUM(p.actual_raw_qty), 2) AS total_raw_qty,
  ROUND(SUM(p.trim_loss_qty), 2) AS total_trim_loss_qty,
  ROUND(SUM(p.excess_trim_loss_qty), 2) AS total_excess_trim_qty
FROM `from-prep-to-profit.la_chambre_royale.prep_log` p
JOIN `from-prep-to-profit.la_chambre_royale.item_master` i
  ON p.item_id = i.item_id
GROUP BY p.period, i.item_name
ORDER BY p.period, total_excess_trim_qty DESC;