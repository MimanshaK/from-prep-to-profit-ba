# Data Dictionary: From Prep to Profit — La Chambre Royale

**Currency:** Indian Rupee (INR, ₹)  
**Reporting Cadence:** Weekly (Monday review)  
**Target Benchmark:** Food Cost % ≤ 30.0%  
**Scope:** Simulated operational dataset covering 7 kitchen stages (Purchasing → Waste Handling)

---

## 1. `item_master` (Dimension Table)
Reference catalog for all raw ingredients, par levels, storage zones, and standard yield/cost benchmarks.

| Column Name | Data Type | Key / Constraint | Description & Business Rule |
| :--- | :--- | :--- | :--- |
| `item_id` | VARCHAR(10) | PK | Unique ingredient code (e.g., `ING-001`) |
| `item_name` | VARCHAR(100) | NOT NULL | Standardized ingredient name |
| `category` | VARCHAR(50) | NOT NULL | `Produce`, `Dairy`, `Protein/Meat`, `Dry Store`, `Spices/Oils` |
| `uom` | VARCHAR(15) | NOT NULL | Base unit of measure (`kg`, `litre`, `unit`) |
| `unit_cost_inr` | DECIMAL(10,2) | NOT NULL | Standard reference cost per UOM in INR (₹) |
| `storage_zone` | VARCHAR(30) | NOT NULL | `Walk-in Chiller`, `Freezer`, `Dry Store` |
| `shelf_life_days` | INT | NOT NULL | Expected usable days for FIFO date labeling |
| `standard_yield_pct` | DECIMAL(5,2) | NOT NULL | Expected usable % after standard trim (e.g., `85.00`) |
| `is_high_risk` | BOOLEAN | NOT NULL | `TRUE` for meat, dairy, and high-value produce requiring scale checks |

---

## 2. `purchases_receiving` (Fact Table — Stages 1 & 2)
Tracks supplier orders, invoice quantities, and actual received weights to catch short-weights and ad-hoc top-ups.

| Column Name | Data Type | Key / Constraint | Description & Business Rule |
| :--- | :--- | :--- | :--- |
| `receipt_id` | VARCHAR(12) | PK | Unique delivery/invoice line ID (e.g., `RCV-0001`) |
| `receipt_date` | DATE | NOT NULL | Date goods were received |
| `supplier_name` | VARCHAR(100) | NOT NULL | Vendor name |
| `order_type` | VARCHAR(20) | NOT NULL | `Planned` or `Ad-hoc Top-up` |
| `item_id` | VARCHAR(10) | FK → `item_master` | Ingredient received |
| `invoiced_qty` | DECIMAL(10,2) | NOT NULL | Quantity billed on supplier invoice |
| `received_qty` | DECIMAL(10,2) | NOT NULL | Actual weighed/counted quantity at receiving |
| `variance_qty` | DECIMAL(10,2) | Derived | `received_qty - invoiced_qty` (negative = short-weight) |
| `unit_price_inr` | DECIMAL(10,2) | NOT NULL | Actual billed price per UOM in INR (₹) |
| `total_cost_inr` | DECIMAL(12,2) | Derived | `invoiced_qty * unit_price_inr` |
| `scale_checked` | BOOLEAN | NOT NULL | `TRUE` if weighed before invoice sign-off |

---

## 3. `prep_log` (Fact Table — Stage 4)
Captures planned vs. actual daily prep batches and trim loss against the shared prep sheet.

| Column Name | Data Type | Key / Constraint | Description & Business Rule |
| :--- | :--- | :--- | :--- |
| `prep_id` | VARCHAR(12) | PK | Unique prep batch ID (e.g., `PRP-0001`) |
| `prep_date` | DATE | NOT NULL | Date of prep shift |
| `shift` | VARCHAR(15) | NOT NULL | `Morning` or `Evening` |
| `item_id` | VARCHAR(10) | FK → `item_master` | Ingredient prepped |
| `planned_prep_qty` | DECIMAL(10,2) | NOT NULL | Target quantity from shared prep sheet |
| `actual_raw_qty` | DECIMAL(10,2) | NOT NULL | Raw quantity issued from storage |
| `usable_prepped_qty` | DECIMAL(10,2) | NOT NULL | Net usable output after trim |
| `trim_loss_qty` | DECIMAL(10,2) | Derived | `actual_raw_qty - usable_prepped_qty` |
| `actual_yield_pct` | DECIMAL(5,2) | Derived | `(usable_prepped_qty / actual_raw_qty) * 100` |

---

## 4. `sales_orders` (Fact Table — Stage 6)
Records daily sales revenue across dine-in and delivery, plus comps, returns, and 86'd items.

| Column Name | Data Type | Key / Constraint | Description & Business Rule |
| :--- | :--- | :--- | :--- |
| `order_id` | VARCHAR(15) | PK | Unique order line ID (e.g., `ORD-00001`) |
| `order_date` | DATE | NOT NULL | Transaction date |
| `channel` | VARCHAR(20) | NOT NULL | `Dine-in` or `Delivery` |
| `menu_item` | VARCHAR(100) | NOT NULL | Dish sold |
| `qty_sold` | INT | NOT NULL | Units served/dispatched |
| `gross_sales_inr` | DECIMAL(12,2) | NOT NULL | Gross line revenue before comps/returns (₹) |
| `comp_or_return_inr` | DECIMAL(10,2) | NOT NULL | Value of comps, voids, or customer returns (₹) |
| `net_sales_inr` | DECIMAL(12,2) | Derived | `gross_sales_inr - comp_or_return_inr` |
| `is_86_flagged` | BOOLEAN | NOT NULL | `TRUE` if dish ran out during service |
| `service_reason_code` | VARCHAR(40) | NULL | `Quality`, `Wrong Order`, `Delay`, `Stock-out`, or `NULL` |

---

## 5. `waste_log` (Fact Table — Stages 5 & 7)
Logs all end-of-shift leftovers, spoilage, trim overages, and kitchen remakes with standardized reason codes.

| Column Name | Data Type | Key / Constraint | Description & Business Rule |
| :--- | :--- | :--- | :--- |
| `waste_id` | VARCHAR(12) | PK | Unique waste entry ID (e.g., `WST-0001`) |
| `waste_date` | DATE | NOT NULL | Date waste was recorded |
| `stage` | VARCHAR(30) | NOT NULL | `Storage`, `Daily Prep`, `Cooking/Portioning`, `Close` |
| `item_id` | VARCHAR(10) | FK → `item_master` | Wasted ingredient |
| `waste_qty` | DECIMAL(10,2) | NOT NULL | Weighed/estimated quantity wasted in base UOM |
| `waste_cost_inr` | DECIMAL(10,2) | Derived | `waste_qty * item_master.unit_cost_inr` |
| `reason_code` | VARCHAR(40) | NOT NULL | `Spoilage/FIFO`, `Over-prep`, `Trim Waste`, `Burnt/Remake`, `Portion Drift`, `Customer Return` |
| `logged_by` | VARCHAR(50) | NOT NULL | Role logging the entry (e.g., `Cooks & Helpers`, `Head Chef`) |

---

## Core KPI Formula Reference
* **Weekly Food Cost %** = `(SUM(purchases_receiving.total_cost_inr) / SUM(sales_orders.net_sales_inr)) * 100` *(Target: ≤ 30.0%)*
* **Waste % of Purchases** = `(SUM(waste_log.waste_cost_inr) / SUM(purchases_receiving.total_cost_inr)) * 100`
* **Receiving Short-Weight Value (INR)** = `SUM(CASE WHEN variance_qty < 0 THEN ABS(variance_qty) * unit_price_inr ELSE 0 END)`