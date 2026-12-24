-- File: 06_kpi_summary_by_period.sql (Simulated data)
-- Business question: What were total sales, purchases, waste, food cost % and
--   waste % in the Baseline vs the Pilot?
-- Grain: 1 row per period (2 rows).
-- KPI IDs: KPI-01 (food cost %) and KPI-02 (waste % of purchases).
-- Note: purchases are used as the cost of food sold (no stock counts).
-- Expected (Baseline | Pilot):
--   net_sales_inr   1,217,020.00 | 1,221,710.00
--   purchases_inr     424,291.27 |   371,875.77
--   waste_cost_inr     68,445.56 |    13,034.14
--   food_cost_pct          34.86 |        30.44
--   waste_pct_of_purchases 16.13 |         3.50

SELECT
  s.period,
  ROUND(s.net_sales_inr, 2) AS net_sales_inr,
  ROUND(p.purchases_inr, 2) AS purchases_inr,
  ROUND(w.waste_cost_inr, 2) AS waste_cost_inr,
  ROUND(100 * p.purchases_inr / s.net_sales_inr, 2) AS food_cost_pct,
  ROUND(100 * w.waste_cost_inr / p.purchases_inr, 2) AS waste_pct_of_purchases
FROM (
  SELECT period, SUM(net_sales_inr) AS net_sales_inr
  FROM `from-prep-to-profit.la_chambre_royale.daily_item_sales`
  GROUP BY period
) s
JOIN (
  SELECT period, SUM(total_cost_inr) AS purchases_inr
  FROM `from-prep-to-profit.la_chambre_royale.purchases_receiving`
  GROUP BY period
) p ON p.period = s.period
JOIN (
  SELECT period, SUM(waste_cost_inr) AS waste_cost_inr
  FROM `from-prep-to-profit.la_chambre_royale.waste_log`
  GROUP BY period
) w ON w.period = s.period
ORDER BY s.period;