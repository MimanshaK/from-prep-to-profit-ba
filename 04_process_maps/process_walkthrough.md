# Process Walkthrough: As-Is vs. To-Be Food Cost Workflow

**Project:** From Prep to Profit — La Chambre Royale  
**Target Benchmark:** Food Cost % ≤ 30.0% (tracked weekly in INR, ₹)  
**Diagrams:**
* As-Is Workflow: `as_is_food_cost_workflow.png` (`as_is_food_cost_workflow.drawio`)
* To-Be Workflow: `to_be_food_cost_workflow.png` (`to_be_food_cost_workflow.drawio`)

---

## Purpose

This walkthrough links the current-state (**As-Is**) operational bottlenecks identified during Phase 3 discovery (`01_business_context/simulated_elicitation_notes.docx`) to the zero-budget controls introduced in the future-state (**To-Be**) workflow—and maps each control to the data table that will capture it in `02_data/`.

---

## Stage-by-Stage Gap & Control Mapping

| Process Stage | Primary Owner | As-Is Bottleneck (Pain Point) | To-Be Control (Zero-Budget) | Target `02_data/` Table |
| :--- | :--- | :--- | :--- | :--- |
| **1. Purchasing & Ordering** | Store & Purchase In-charge | Orders placed from visual memory and routine habit; no rolling sales check; frequent ad-hoc top-ups. | Generate weekly/daily purchase order list based on prior-week sales and stock buffer. | `purchases_receiving` |
| **2. Receiving** | Store & Purchase In-charge | Invoices signed without full scale checks; unweighed produce/dairy lines risk short-weight losses. | Weigh high-risk lines (meat, dairy, produce) and reconcile invoice variances before sign-off. | `purchases_receiving` |
| **3. Storage & Inventory** | Store & Purchase In-charge | Missing date labels on chiller/prep containers; FIFO rotation risk leading to hidden spoilage. | Mandatory date/prep labels and enforced FIFO placement across chiller, freezer, and dry store. | `item_master` |
| **4. Daily Prep** | Head Chef, Cooks & Helpers | Mental prep targets and unmeasured trim; over-prep on slower dine-in/delivery days. | Shared daily prep sheet tied to dine-in + delivery demand, with standard yield and trim targets. | `prep_log` |
| **5. Cooking & Portioning** | Cooks & Helpers | Rough scoop/ladle habits causing portion drift; remakes and burnt items discarded unlogged. | Standardized weights, scoops, and ladles; immediate logging of remakes and spoilage. | `waste_log` |
| **6. Service & Returns** | Floor Manager | 86'd items, comps, and returns relayed verbally; disconnect between front-of-house and kitchen. | Log 86'd items, comps, and returns with standardized reason codes and sync early with kitchen. | `sales_orders` |
| **7. Waste Handling & Close** | Cooks & Helpers, Owner | End-of-shift leftovers binned with zero waste log; Owner waits for monthly P&L (delayed feedback). | Record end-of-shift waste (item, qty, reason code); Owner reviews weekly Food Cost % (INR ₹) every Monday against ≤ 30.0% target. | `waste_log` |

---

## Key Design Takeaways

* **Visibility before optimization:** Capturing receiving weights, prep quantities, and reason-coded waste closes the blind spots that make monthly P&L reviews too late to act on.
* **Low-friction execution:** Every To-Be control relies on lightweight shared-sheet logging and simple kitchen habits (scale checks, labels, standard scoops) rather than paid software.
* **Traceability to `02_data/`:** The five tables referenced above (`item_master`, `purchases_receiving`, `prep_log`, `sales_orders`, and `waste_log`) define the schema for the simulated operational dataset built next.