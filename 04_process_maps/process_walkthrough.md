# Process Walkthrough: As-Is vs. To-Be Food Cost Workflow

**Project:** From Prep to Profit: La Chambre Royale  
**Cuisine & Menu Scope:** Contemporary continental with Indian influence | 8 dishes, 15 ingredients  
**Study Window (Simulated, 56 days):** Weeks 1–4 (19 Oct–15 Nov 2026) Baseline via manual waste audit | Weeks 5–8 (16 Nov–13 Dec 2026) Pilot of To-Be controls  
**Target Benchmark:** Food Cost % ≤ 30.0% (tracked weekly in INR, ₹)  
**Simulated-Data Notice:** All roles, counts, logs, and pilot impacts are simulated for portfolio demonstration (no real interviews conducted).  
**Diagrams:**
* As-Is Workflow: `as_is_food_cost_workflow.png` (`as_is_food_cost_workflow.drawio`)
* To-Be Workflow: `to_be_food_cost_workflow.png` (`to_be_food_cost_workflow.drawio`)

---

## Purpose

This walkthrough links the current-state (**As-Is**) operational bottlenecks documented in `01_business_context/simulated_elicitation_notes.docx` (assumed stakeholder perspectives and illustrative observation scenarios) to the zero-budget controls introduced in the future-state (**To-Be**) workflow—and maps each control to its `02_data/` table, headline KPI, and business requirement[cite: 32].

---

## Stage-by-Stage Gap & Control Mapping

| Stage ID | Process Stage | Primary Owner | As-Is Bottleneck (Pain Point) | To-Be Control (Zero-Budget) | Target `02_data/` Table | KPI ID | Linked Requirement |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |

| **P1 / C1** | **1. Purchasing & Ordering** | Store & Purchase In-charge | Orders placed from visual memory and routine habit; no rolling sales check; frequent ad-hoc top-ups. | Generate weekly/daily purchase order list based on prior-week sales and stock buffer. | `purchases_receiving` | KPI-01 | BR-01 |

| **P2 / C2** | **2. Receiving** | Store & Purchase In-charge | Invoices signed without full scale checks; unweighed produce/dairy lines risk short-weight losses. | Weigh high-risk lines (meat, dairy, produce) and reconcile invoice variances before sign-off. | `purchases_receiving` | KPI-05 | BR-03 |

| **P3 / C3** | **3. Storage & Inventory** | Store & Purchase In-charge | Missing date labels on chiller/prep containers; FIFO rotation risk leading to hidden spoilage. | Mandatory date/prep labels and enforced FIFO placement across chiller, freezer, and dry store. | `item_master` | KPI-02, KPI-03 | BR-02 |

| **P4 / C4** | **4. Daily Prep** | Head Chef, Cooks & Helpers | Mental prep targets and unmeasured trim; over-prep on slower dine-in/delivery days. | Shared daily prep sheet tied to dine-in + delivery demand, with standard yield and trim targets. | `prep_log` | KPI-04 | BR-04 |

| **P5 / C5** | **5. Cooking & Portioning** | Cooks & Helpers | Rough scoop/ladle habits causing portion drift; remakes and burnt items discarded unlogged. | Standardized weights, scoops, and ladles; immediate logging of remakes and spoilage. | `waste_log` | KPI-02, KPI-03 | BR-02 |

| **P6 / C6** | **6. Service & Returns** | Floor Manager | 86'd items, comps, and returns relayed verbally; disconnect between front-of-house and kitchen. | Log 86'd items, comps, and returns with standardized reason codes and sync early with kitchen. | `daily_item_sales` | GR-01, KPI-01 | BR-05 |

| **P7 / C7** | **7. Waste Handling & Close** | Cooks & Helpers, Owner | Waste is not recorded routinely; end-of-shift leftovers binned unlogged; Owner waits for monthly P&L (costs reviewed only once a month). | Record end-of-shift waste (item, qty, reason code); Owner reviews weekly Food Cost % (INR ₹) every Monday against ≤ 30.0% target. | `waste_log`, `purchases_receiving` | KPI-01, KPI-02, KPI-03 | BR-01, BR-02, BR-06 |
