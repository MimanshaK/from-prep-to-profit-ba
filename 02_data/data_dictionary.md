# Data Dictionary — Kitchen Cost Control (Simulated)

**Project:** Kitchen Cost Control — La Chambre Royale (fictional contemporary continental with Indian influence)  
**Period:** Mon 19 Oct 2026 to Sun 13 Dec 2026 (56 days, 8 Monday-start weeks)  
**Currency:** INR (₹)  
**Note:** All datasets are simulated for portfolio demonstration.

## 1. `item_master.csv`
| Column | Type | Meaning | Example |
| :--- | :--- | :--- | :--- |
| `item_id` | string | Primary key ingredient ID | `ING-001` |
| `item_name` | string | Ingredient name | `Chicken Breast (Boneless)` |
| `category` | string | Ingredient category | `Protein/Meat` |
| `uom` | string | Base unit of measure | `kg` |
| `unit_cost_inr` | float | Standard unit cost in INR | `280.0` |
| `storage_zone` | string | Storage location | `Walk-in Chiller` |
| `shelf_life_days` | int | Shelf life in days | `3` |
| `standard_yield_pct` | float | Expected usable yield % after trim | `92.0` |
| `is_high_risk` | bool | Requires scale check / FIFO focus | `True` |

## 2. `recipes.csv`
| Column | Type | Meaning | Example |
| :--- | :--- | :--- | :--- |
| `recipe_line_id` | string | Unique recipe BOM line ID | `RCP-001` |
| `menu_item` | string | Dish name matching `daily_item_sales.csv` | `Grilled Chicken Jus` |
| `item_id` | string | FK to `item_master.item_id` | `ING-001` |
| `qty_per_portion` | float | Portion quantity in base UOM | `0.22` |
| `uom` | string | Matches `item_master.uom` | `kg` |
| `notes` | string | Portion/proxy notes | `Main boneless chicken breast portion` |

## 3. `purchases_receiving.csv`
| Column | Type | Meaning | Example |
| :--- | :--- | :--- | :--- |
| `receipt_id` | string | Primary key delivery line ID | `RCV-0001` |
| `receipt_date` | date | Delivery date (YYYY-MM-DD) | `2026-10-19` |
| `supplier_name` | string | Vendor name | `Metro Fresh Meats` |
| `order_type` | string | `Planned` or `Ad-hoc Top-up` | `Planned` |
| `item_id` | string | FK to `item_master.item_id` | `ING-001` |
| `invoiced_qty` | float | Quantity billed on invoice | `12.5` |
| `received_qty` | float | Quantity weighed/received | `11.8` |
| `variance_qty` | float | `received_qty - invoiced_qty` | `-0.7` |
| `unit_price_inr` | float | Billed unit price in INR | `280.0` |
| `total_cost_inr` | float | `invoiced_qty * unit_price_inr` | `3500.0` |
| `scale_checked` | bool | Whether weighed before sign-off | `False` |
| `week_no` | int | Monday-start week (1 to 8) | `1` |
| `period` | string | `Baseline` (W1–W4) or `Pilot` (W5–W8) | `Baseline` |

## 4. `prep_log.csv`
| Column | Type | Meaning | Example |
| :--- | :--- | :--- | :--- |
| `prep_id` | string | Primary key prep batch ID | `PRP-0001` |
| `prep_date` | date | Prep date (YYYY-MM-DD) | `2026-10-19` |
| `shift` | string | `Morning` or `Evening` | `Morning` |
| `item_id` | string | FK to `item_master.item_id` | `ING-001` |
| `planned_prep_qty` | float | Target prep qty | `4.0` |
| `actual_raw_qty` | float | Raw qty issued | `4.6` |
| `usable_prepped_qty` | float | Net usable output after trim | `3.9` |
| `trim_loss_qty` | float | `actual_raw_qty - usable_prepped_qty` | `0.7` |
| `actual_yield_pct` | float | `(usable_prepped_qty / actual_raw_qty) * 100` | `84.78` |
| `week_no` | int | Monday-start week (1 to 8) | `1` |
| `period` | string | `Baseline` (W1–W4) or `Pilot` (W5–W8) | `Baseline` |
| `standard_trim_loss_qty` | float | `actual_raw_qty * (1 - standard_yield_pct/100)` | `0.368` |
| `excess_trim_loss_qty` | float | `max(trim_loss_qty - standard_trim_loss_qty, 0)` | `0.332` |

## 5. `daily_item_sales.csv`
| Column | Type | Meaning | Example |
| :--- | :--- | :--- | :--- |
| `sales_line_id` | string | Daily item-by-channel ID (renamed from `order_id`) | `ORD-00001` |
| `order_date` | date | Sales date (YYYY-MM-DD) | `2026-10-19` |
| `channel` | string | `Dine-in` or `Delivery` | `Dine-in` |
| `menu_item` | string | Dish sold | `Grilled Chicken Jus` |
| `qty_sold` | int | Portions sold | `8` |
| `gross_sales_inr` | float | Gross revenue (INR) | `4640.0` |
| `comp_or_return_inr` | float | Comps/returns value (INR) | `0.0` |
| `net_sales_inr` | float | `gross_sales_inr - comp_or_return_inr` | `4640.0` |
| `is_86_flagged` | bool | 86'd / stock-out flag (see assumptions register) | `False` |
| `service_reason_code` | string | Service exception reason code | `""` |
| `week_no` | int | Monday-start week (1 to 8) | `1` |
| `period` | string | `Baseline` (W1–W4) or `Pilot` (W5–W8) | `Baseline` |

## 6. `waste_log.csv`
| Column | Type | Meaning | Example |
| :--- | :--- | :--- | :--- |
| `waste_id` | string | Primary key waste entry ID | `WST-0001` |
| `waste_date` | date | Waste date (YYYY-MM-DD) | `2026-10-19` |
| `stage` | string | Operational stage | `Close` |
| `item_id` | string | FK to `item_master.item_id` | `ING-001` |
| `waste_qty` | float | Quantity wasted in base UOM | `0.85` |
| `waste_cost_inr` | float | Waste cost in INR | `238.0` |
| `reason_code` | string | Waste reason code | `Over-prep` |
| `logged_by` | string | Role that logged entry | `Cooks & Helpers` |
| `week_no` | int | Monday-start week (1 to 8) | `1` |
| `period` | string | `Baseline` (W1–W4) or `Pilot` (W5–W8) | `Baseline` |