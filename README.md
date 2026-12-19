# From Prep to Profit: La Chambre Royale

**A Business Analyst case study on food cost and food waste in a restaurant kitchen, built by a former chef.**

> **Simulated case study.** La Chambre Royale is a fictional restaurant. All data, stakeholder input, observations and results in this repository are simulated for portfolio purposes. No real business and no real interviews are involved.

## In three sentences

La Chambre Royale, a fictional 60-seat restaurant with a small delivery arm, has food cost above its 30% target and no clear view of where ingredients are lost between purchase and sale. Acting as the Business Analyst, I framed the problem, mapped the kitchen process as it runs today and as it should run, defined a small set of KPIs, and built a simulated 8-week dataset to compare a 4-week baseline with a 4-week pilot of simple controls. I designed the process and the data using what I learned running real kitchen operations.

## Why this project

I spent three years in professional kitchens, so I have seen food cost problems from the inside: over-prep, spoilage, receiving gaps, portion drift and waste that nobody records. This case study turns that experience into business analysis: defining the problem, measuring it, mapping the process, and writing requirements that a kitchen team could actually follow.

## The problem

- Food cost % has drifted above the 30.0% target.
- Waste is not recorded routinely, prep quantities are set by habit, and costs are reviewed only once a month in the P&L, which is too late to act on.
- **Goal:** give the owner a simple weekly view of food cost % and waste, plus a process design and testable requirements that make waste visible and controllable.

## Status

| Area | Status | Where |
|---|---|---|
| Business context, scope and stakeholders | Done | `01_business_context/` |
| KPI dictionary (5 KPIs + 1 guardrail) | Done | `01_business_context/kpi_dictionary.docx` |
| Elicitation approach (interview guide, observation checklist, assumed perspectives) | Done | `01_business_context/` |
| As-Is and To-Be process maps with walkthrough | Done | `04_process_maps/` |
| Simulated dataset, data dictionary, assumptions | Done | `02_data/` |
| SQL and Excel analysis: baseline vs pilot | To do | `03_analysis/` (coming) |
| One-page Power BI dashboard | To do | `06_dashboard/` (coming) |
| Business requirements, user stories, traceability | To do | `05_requirements/` (coming) |
| Final report and executive summary | To do | `07_final_report/` (coming) |

## Read this repo in 3 minutes

1. **The problem and scope:** [problem_statement_and_scope.docx](01_business_context/problem_statement_and_scope.docx)
2. **How the kitchen works today vs the improved version:** the two diagrams below, then [process_walkthrough.md](04_process_maps/process_walkthrough.md)
3. **What I measure:** [kpi_dictionary.docx](01_business_context/kpi_dictionary.docx)
4. **The data and its limits:** [data_dictionary.md](02_data/data_dictionary.md) and [assumptions_register.md](02_data/assumptions_register.md)

## Process maps

Red boxes are pain points; green boxes are controls.

**As-Is (today)**

![As-Is food cost workflow](04_process_maps/as_is_food_cost_workflow.png)

**To-Be (with controls)**

![To-Be food cost workflow](04_process_maps/to_be_food_cost_workflow.png)

## KPIs

| ID | KPI | Basis |
|---|---|---|
| KPI-01 | Food cost % | Purchases / net sales (target 30.0% or lower) |
| KPI-02 | Waste % of purchases | Waste cost / purchases cost |
| KPI-03 | Waste value per week (₹) | Total waste cost per period / 4 weeks |
| KPI-04 | Prep yield vs standard | Actual yield % vs standard yield % |
| KPI-05 | Receiving shortage (₹) | Value invoiced but not received |
| GR-01 | Guardrail: stock-out incidents | Service exceptions coded Stock-out |

Reducing waste must not cause more stock-outs, which is why GR-01 is tracked alongside the KPIs.

## The dataset (simulated)

56 days, Monday 19 Oct to Sunday 13 Dec 2026. Weeks 1 to 4 are the **baseline** (measured by a manual waste audit); weeks 5 to 8 are a **pilot** of the To-Be controls. Currency is INR (₹).

| Table | Rows | What it holds |
|---|---|---|
| `item_master.csv` | 15 | Ingredients, unit cost, shelf life, standard yield |
| `daily_item_sales.csv` | 627 | Daily sales by dish and channel (dine-in, delivery) |
| `purchases_receiving.csv` | 200 | Deliveries: invoiced vs received, scale checks, ad-hoc top-ups |
| `prep_log.csv` | 448 | Planned vs raw vs usable prep, trim and yield |
| `waste_log.csv` | 244 | Waste events with reason codes |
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

## Business analysis skills shown

| Skill | Where |
|---|---|
| Problem framing and scope | `problem_statement_and_scope.docx`, `project_charter.docx` |
| Stakeholder analysis | Stakeholder table and influence/interest grid in the problem statement |
| Elicitation planning | `interview_guide.docx`, `observation_checklist.docx` |
| Process modelling and gap analysis | `04_process_maps/` |
| KPI definition | `kpi_dictionary.docx` |
| Data preparation and documentation | `02_data/` |
| Analysis, dashboard, requirements, traceability, testing | Coming next |

## Tools

Excel, SQL (SQLite or BigQuery Sandbox), draw.io, Power BI Desktop, Word, GitHub. All free.

## Limitations (stated openly)

- Everything is simulated. The size of the pilot improvement is illustrative and larger than real kitchens usually achieve in four weeks.
- Stakeholder input is assumed from kitchen experience. No real interviews were conducted.
- Purchases are used as a proxy for usage because there are no stock counts.
- The prep log covers 8 perishable ingredients, not all 15.
- Recipe quantities are reference data and were not reconciled to purchases.
- The 30% food cost target is an assumption, to be checked against a published benchmark.

## About me

I am **Mimansha Kalpasi**, a former chef moving into business analysis. I spent three years in professional kitchens, starting as a trainee and growing into running a kitchen and leading a team. I trained chefs and servers, hired cooks, kept hygiene and food-safety standards, ran day-to-day outlet operations, acted on guest and team feedback, and worked with the team on menu R&D. I also improved food cost control and helped move an outlet from loss-making to profitable. The outlet's figures are confidential, so I do not quote them here.

I now bring that operational view to analytics. I hold the Google Data Analytics Professional Certificate and work with SQL, Power BI and Excel.

- **LinkedIn:** [Mimansha Kalpasi](https://www.linkedin.com/in/mimansha-kalpasi-541956167/)
- **First portfolio project:** [Cyclistic bike-share case study](https://github.com/MimanshaK/cyclistic-bike-share-case-study)
- **GitHub:** [MimanshaK](https://github.com/MimanshaK)

<!-- Optional: add your email here if you want recruiters to contact you directly -->

*Last updated: 19 December 2026*