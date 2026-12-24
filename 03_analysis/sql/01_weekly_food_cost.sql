-- ============================================================================
-- File: 01_weekly_food_cost.sql (Simulated data)
-- Project: From Prep to Profit: La Chambre Royale
-- Business Question: How did weekly Food Cost % (purchases as a COGS proxy
--   divided by net sales) evolve from Baseline (W1-W4) to Pilot (W5-W8)
--   against the 30.0% target?
-- Grain: 1 row per week_no and period (8 rows total, W1-W8)
-- KPI ID: KPI-01 (Food Cost %)
-- How to read the result: Compare food_cost_pct to 30.0%; values below 30.0%
--   meet target (achieved in W7 at 29.8% and W8 at 29.1%). Standalone queries
--   A and B verify numerator and denominator totals independently.
-- ============================================================================

-- Weekly Food Cost % (joined sales and purchases)
SELECT
  s.week_no,
  s.period,
  ROUND(SUM(s.net_sales_inr), 2) AS net_sales_inr,
  ROUND(SUM(p.total_cost_inr), 2) AS purchases_inr,
  ROUND(SUM(p.total_cost_inr) / SUM(s.net_sales_inr) * 100, 2) AS food_cost_pct
FROM (
  SELECT week_no, period, SUM(net_sales_inr) AS net_sales_inr
  FROM `from-prep-to-profit.la_chambre_royale.daily_item_sales`
  GROUP BY week_no, period
) s
JOIN (
  SELECT week_no, period, SUM(total_cost_inr) AS total_cost_inr
  FROM `from-prep-to-profit.la_chambre_royale.purchases_receiving`
  GROUP BY week_no, period
) p
USING (week_no, period)
GROUP BY s.week_no, s.period
ORDER BY s.week_no;

-- Standalone check A: weekly net sales (expected total: ₹2,438,730.00 across W1-W8)
SELECT
  week_no,
  period,
  ROUND(SUM(net_sales_inr), 2) AS net_sales_inr
FROM `from-prep-to-profit.la_chambre_royale.daily_item_sales`
GROUP BY week_no, period
ORDER BY week_no;

-- Standalone check B: weekly purchases (expected total: ₹796,167.04 across W1-W8)
SELECT
  week_no,
  period,
  ROUND(SUM(total_cost_inr), 2) AS purchases_inr
FROM `from-prep-to-profit.la_chambre_royale.purchases_receiving`
GROUP BY week_no, period
ORDER BY week_no;
