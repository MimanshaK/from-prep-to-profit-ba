# From Prep to Profit: La Chambre Royale

**A Business Analyst case study on food cost and food waste in a restaurant kitchen, built by a former chef.**

> **Simulated case study.** La Chambre Royale is a fictional restaurant. All data, stakeholder input, observations, and results in this repository are simulated for portfolio purposes. No real business and no real interviews are involved.

## In three sentences

La Chambre Royale, a fictional 60-seat restaurant with a small delivery arm, has food cost above its 30% target and no clear view of where ingredients are lost between purchase and sale. Acting as the Business Analyst, I framed the problem, mapped the kitchen process as it runs today and as it should run, defined a small set of KPIs, and built a simulated 8-week dataset to compare a 4-week baseline with a 4-week pilot of simple controls. I designed the process and the data using what I learned running real kitchen operations.

## Why this project

I spent three years in professional kitchens, so I have seen food cost problems from the inside: over-prep, spoilage, receiving gaps, portion drift, and waste that nobody records. This case study turns that experience into business analysis: defining the problem, measuring it, mapping the process, and writing requirements that a kitchen team could actually follow.

## The problem

- Food cost % has drifted above the 30.0% target.
- Waste is not recorded routinely, prep quantities are set by habit, and costs are reviewed only once a month in the P&L, which is too late to act on.
- **Goal:** Give the owner a simple weekly view of food cost % and waste, plus a process design and testable requirements that make waste visible and controllable.

## Headline results (simulated)

Across the 8-week simulated run:

- **Net sales:** ₹2,438,730.00
- **Purchases:** ₹796,167.04 (used as a COGS proxy)
- **Total waste:** ₹81,479.70

| Metric | Baseline (W1–W4) | Pilot (W5–W8) | Improvement |
|---|---:|---:|---:|
| Food Cost % | 34.86% | 30.44% | -4.42 pp |
| Waste Cost | ₹68,445.56 | ₹13,034.14 | 81.0% reduction |
| Receiving Short-Weight Loss | ₹9,259.80 | ₹747.53 | 91.9% reduction |
| Excess Trim (8 perishables) | 70.57 kg | 15.76 kg | 77.7% reduction |
| True Stock-outs | 22 | 3 | 86.4% reduction |

Food cost fell below the 30.0% target in Week 7 (29.8%) and Week 8 (29.1%).

Four Baseline POS rows had mismatched `is_86_flagged` tags, totaling ₹2,940.00 in comps/returns. These were audited separately from true stock-outs.

## Project status

| Area | Status | Repository location |
|---|---|---|
| Business context, scope, and stakeholders | Done | `01_business_context/` |
| KPI dictionary (5 KPIs + 1 guardrail) | Done | `01_business_context/kpi_dictionary.docx` |
| Elicitation approach (interview guide, observation checklist, assumed perspectives) | Done | `01_business_context/` |
| As-Is and To-Be process maps with walkthrough | Done | `04_process_maps/` |
| Simulated dataset, data dictionary, and assumptions | Done | `02_data/` |
| SQL analysis and findings: baseline vs pilot | Done | `03_analysis/` |
| Three-page Power BI dashboard | Done | `06_dashboard/` |
| Business requirements, user stories, and traceability | To do | `05_requirements/` |
| Final report and executive summary | To do | `07_final_report/` |

## Read this repository in 3 minutes

1. **The problem and scope:** [`problem_statement_and_scope.docx`](01_business_context/problem_statement_and_scope.docx)
2. **How the kitchen works today vs. the improved version:** The two process diagrams below, followed by [`process_walkthrough.md`](04_process_maps/process_walkthrough.md).
3. **What I measure:** [`kpi_dictionary.docx`](01_business_context/kpi_dictionary.docx)
4. **The data and its limits:** [`data_dictionary.md`](02_data/data_dictionary.md) and [`assumptions_register.md`](02_data/assumptions_register.md).
5. **Verified SQL findings:** [`findings_summary.md`](03_analysis/findings_summary.md) and [`03_analysis/README.md`](03_analysis/README.md).
6. **The business insights:** Explore the three-page Power BI dashboard in `06_dashboard/`.

## Process maps

Red boxes represent pain points; green boxes represent controls.

### As-Is (current process)

![As-Is food cost workflow](04_process_maps/as_is_food_cost_workflow.png)

### To-Be (improved process with controls)

![To-Be food cost workflow](04_process_maps/to_be_food_cost_workflow.png)

## Power BI dashboard

The dashboard is designed to connect operational kitchen controls with business performance.

### 1. Executive Overview
- Net Sales
- Short-Weight Loss
- Food Cost % Change (pp)
- Food Cost %
- Waste % of Purchases
- Food cost bridge
- Weekly food cost trend against the 30% target
- Baseline vs. Pilot comparison

### 2. Waste & Receiving
- Spoilage/FIFO and waste drivers
- Short-weight loss by supplier
- Waste cost by ingredient
- Waste reason composition
- Weekly short-weight loss and scale-check rate

### 3. Prep & Kitchen Ops
- Excess trim quantity by ingredient
- Yield gap vs. standard (KPI-04)
- Comps/returns during the pilot
- Stock-out incidents by weekday
- POS data-quality audit
- Kitchen playbook and operational controls

The dashboard uses a warm editorial culinary theme inspired by La Chambre Royale's identity.

## KPIs

| ID | KPI | Basis |
|---|---|---|
| KPI-01 | Food Cost % | Purchases / Net Sales (target 30.0% or lower) |
| KPI-02 | Waste % of Purchases | Waste cost / Purchases cost |
| KPI-03 | Waste Value per Week (₹) | Total waste cost per period / 4 weeks |
| KPI-04 | Prep Yield vs. Standard | Actual yield % vs. standard yield % |
| KPI-05 | Receiving Shortage (₹) | Value invoiced but not received |
| GR-01 | Guardrail: Stock-out Incidents | Service exceptions coded `Stock-out`, audited separately from POS `is_86_flagged` mismatches |

Reducing waste must not cause more stock-outs, which is why GR-01 is tracked alongside the KPIs.

## The dataset (simulated)

The dataset covers 56 days, Monday 19 October to Sunday 13 December 2026.

Weeks 1–4 are the **Baseline**, measured through a manual waste audit. Weeks 5–8 are the **Pilot**, representing the implementation of the To-Be controls.

Currency is INR (₹).

| Table | Rows | What it holds |
|---|---:|---|
| `item_master.csv` | 15 | Ingredients, unit cost, shelf life, standard yield |
| `daily_item_sales.csv` | 627 | Daily sales by dish and channel (dine-in, delivery) |
| `purchases_receiving.csv` | 200 | Deliveries: invoiced vs. received, scale checks, ad-hoc top-ups |
| `prep_log.csv` | 448 | Planned vs. raw vs. usable prep, trim, and yield |
| `waste_log.csv` | 244 | Waste events with reason codes; mixed kg and litre quantities, compared on ₹ cost |
| `recipes.csv` | 32 | Reference recipe quantities for the 8 dishes |

## From kitchen to Business Analyst

| In the kitchen | In business analysis |
|---|---|
| FIFO and date labels | Inventory control |
| Yield and trim | Process efficiency |
| An item is 86'd | Stock-out KPI |
| House SOP | Business rule |
| HACCP and temperature log | Audit trail |
| Mise en place and prep list | Demand-based planning |
| The pass between kitchen and floor | Hand-off between process stages |
| Training new cooks and servers | Change management and adoption |
| Menu R&D with the team | Requirements gathering and stakeholder input |

## Business analysis skills demonstrated

| Skill | Where |
|---|---|
| Problem framing and scope | `problem_statement_and_scope.docx`, `project_charter.docx` |
| Stakeholder analysis | Stakeholder table and influence/interest grid in the problem statement |
| Elicitation planning | `interview_guide.docx`, `observation_checklist.docx` |
| Process modelling and gap analysis | `04_process_maps/` |
| KPI definition | `kpi_dictionary.docx` |
| Data preparation and documentation | `02_data/` |
| BigQuery SQL validation, KPI analysis, and findings | `03_analysis/` (`00`–`06` scripts and `findings_summary.md`) |
| Dashboard design and data storytelling | `06_dashboard/` |
| Requirements, traceability, and testing | `05_requirements/` (planned) |
| Final documentation and recommendations | `07_final_report/` (planned) |

## Tools

- **SQL:** BigQuery, SQLite
- **Data visualization:** Power BI Desktop
- **Process modelling:** draw.io
- **Documentation:** Microsoft Word, Markdown
- **Version control:** Git and GitHub
- **Data preparation:** Excel

All tools used are free or have free access options.

## Limitations and assumptions

- Everything is simulated. The pilot effect size is illustrative and larger than real kitchens usually achieve in four weeks.
- Stakeholder input is assumed from kitchen experience. No real interviews were conducted.
- Purchases are used as a proxy for usage because there are no stock counts.
- Independent table generation means purchases and waste do not reconcile rupee-for-rupee in the food cost bridge.
- The prep log covers 8 perishable ingredients (all `kg`), not all 15 ingredients.
- The `waste_log` mixes `kg` and `litre` units.
- Recipe quantities are reference data and were not reconciled to purchases.
- The 30% food cost target is an assumption and should be checked against a published benchmark.
- The scale-check analysis shows an association between increased checks and reduced short-weight loss; it does not establish causation.
- The pilot does not prove that the controls will produce the same results in a real restaurant.

## About me

I am **Mimansha Kalpasi**, a former chef transitioning into Business Analysis.

I spent three years in professional kitchens, starting as a trainee and growing into running a kitchen and leading a team. I trained chefs and servers, hired cooks, maintained hygiene and food-safety standards, ran day-to-day outlet operations, acted on guest and team feedback, and worked with the team on menu R&D. I also improved food cost control and helped move an outlet from loss-making to profitable. The outlet's figures are confidential, so I do not quote them here.

I now bring that operational perspective to analytics. I hold the Google Data Analytics Professional Certificate and work with SQL, Power BI, and Excel. I am also pursuing an MBA in Business Analytics.

**Connect with me:**

- **Email:** mimansha2kalpasi@gmail.com
- **LinkedIn:** [Mimansha Kalpasi](https://www.linkedin.com/in/mimansha-kalpasi-541956167/)
- **GitHub:** [MimanshaK](https://github.com/MimanshaK)
- **First portfolio project:** [Cyclistic Bike-Share Case Study](https://github.com/MimanshaK/cyclistic-bike-share-case-study)

---

*Last updated: 29 December 2026*