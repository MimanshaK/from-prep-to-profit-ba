SELECT
  period,
  is_86_flagged,
  service_reason_code,
  COUNT(*) AS sales_lines,
  SUM(qty_sold) AS total_qty_sold,
  ROUND(SUM(comp_or_return_inr), 2) AS total_comp_or_return_inr
FROM `from-prep-to-profit.la_chambre_royale.daily_item_sales`
WHERE is_86_flagged = TRUE
   OR comp_or_return_inr > 0
   OR service_reason_code IS NOT NULL
GROUP BY period, is_86_flagged, service_reason_code
ORDER BY period, is_86_flagged DESC, total_comp_or_return_inr DESC;