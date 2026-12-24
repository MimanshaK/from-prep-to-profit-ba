-- File: 05_service_exceptions_audit.sql (Simulated data)
-- Project: From Prep to Profit: La Chambre Royale
-- Business question: How did service exceptions (stock-outs, comps/returns) change
--   between Baseline and Pilot, which rows carry a wrong POS 86 flag, and on
--   which weekdays do stock-outs happen?
-- Grain: Query A = 1 row per period and service_reason_code.
--        Query B = 1 row per mismatched sales line (4 rows).
--        Query C = 1 row per period and weekday (stock-outs only).
-- KPI IDs: GR-01 (stock-outs). Comps/returns are a supporting metric.
-- Definition: a true stock-out is service_reason_code = 'Stock-out',
--   not is_86_flagged. Mismatched rows are left unedited for audit purposes.
-- Expected results (Baseline | Pilot):
--   Stock-out lines 22 | 3 (-86.4%); is_86_flagged lines 26 | 3;
--   comps/returns ₹26,890.00 | ₹8,780.00.
--   Query B: 4 Baseline rows (2 Quality, 2 Delay; ₹2,940.00 total), none in Pilot.
--   Query C: Baseline Fri 6, Tue 5, Sat 4, Mon 2, Thu 2, Sun 2, Wed 1; Pilot Sat 2, Sun 1.

-- Query A: service exceptions by period and reason
SELECT
  period,
  COALESCE(service_reason_code, 'None') AS service_reason_code,
  COUNT(*) AS sales_lines,
  COUNTIF(is_86_flagged) AS is_86_flagged_lines,
  ROUND(SUM(comp_or_return_inr), 2) AS total_comp_or_return_inr
FROM `from-prep-to-profit.la_chambre_royale.daily_item_sales`
GROUP BY period, service_reason_code
ORDER BY period, total_comp_or_return_inr DESC, service_reason_code;

-- Query B: rows flagged 86 that are not stock-outs (or have no reason code)
SELECT
  sales_line_id,
  order_date,
  menu_item,
  service_reason_code,
  ROUND(comp_or_return_inr, 2) AS comp_or_return_inr
FROM `from-prep-to-profit.la_chambre_royale.daily_item_sales`
WHERE is_86_flagged = TRUE
  AND (service_reason_code IS NULL OR service_reason_code != 'Stock-out')
ORDER BY order_date, sales_line_id;

-- Query C: true stock-outs by period and weekday
SELECT
  period,
  FORMAT_DATE('%A', order_date) AS weekday_name,
  COUNT(*) AS stock_out_lines
FROM `from-prep-to-profit.la_chambre_royale.daily_item_sales`
WHERE service_reason_code = 'Stock-out'
GROUP BY period, weekday_name
ORDER BY period, stock_out_lines DESC, weekday_name;