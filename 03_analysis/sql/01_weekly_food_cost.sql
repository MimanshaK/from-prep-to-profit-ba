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

-- Standalone check A: weekly net sales
SELECT
  week_no,
  period,
  ROUND(SUM(net_sales_inr), 2) AS net_sales_inr
FROM `from-prep-to-profit.la_chambre_royale.daily_item_sales`
GROUP BY week_no, period
ORDER BY week_no;

-- Standalone check B: weekly purchases
SELECT
  week_no,
  period,
  ROUND(SUM(total_cost_inr), 2) AS purchases_inr
FROM `from-prep-to-profit.la_chambre_royale.purchases_receiving`
GROUP BY week_no, period
ORDER BY week_no;