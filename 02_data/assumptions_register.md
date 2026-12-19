# Assumptions Register — Kitchen Cost Control (Simulated)

1. **Simulated Data:** All CSVs are synthetically generated for portfolio demonstration covering 56 days (Mon 19 Oct 2026 to Sun 13 Dec 2026).
2. **Illustrative Pilot Improvement:** The step change between **Baseline** (Weeks 1–4: ₹424,291.27 purchases, ₹68,445.56 waste) and **Pilot** (Weeks 5–8: ₹371,875.77 purchases, ₹13,034.14 waste) is illustrative and larger than real kitchens typically achieve in a 4-week window.
3. **Partial Prep Coverage:** `prep_log.csv` covers only 8 perishable ingredients (`ING-001`, `ING-002`, `ING-003`, `ING-006`, `ING-007`, `ING-008`, `ING-009`, `ING-010`), not the full 15-item catalog.
4. **Purchases as Usage Proxy:** Weekly Food Cost % uses `purchases_receiving.total_cost_inr / daily_item_sales.net_sales_inr` as a proxy for COGS because opening and closing physical inventory counts are not present in the dataset.
5. **Recipe Proxy:** `item_master.csv` contains no ricotta ingredient; `recipes.csv` uses `ING-015` (Mozzarella) as a proxy for `Spinach & Ricotta Ravioli`.
6. **Service Exception Flag Anomaly:** `is_86_flagged` and `service_reason_code` were not edited; 4 rows have `is_86_flagged == True` alongside `Quality` or `Delay` reason codes.