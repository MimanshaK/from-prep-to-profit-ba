# User Stories & Acceptance Criteria
## From Prep to Profit: La Chambre Royale

**Project:** Food Cost and Food Waste Control  
**Document Version:** 1.1  
**Author:** Mimansha Kalpasi  
**Status:** Draft  
**Project Type:** Simulated Business Analyst Case Study

---

## 1. User Stories

### US-01: Monitor Food Cost Performance
As a Restaurant Owner, I want to monitor Food Cost % against the ≤ 30.0% target so I can spot overruns early.  
**Related:** BR-01 | **Priority:** Must Have  
- Given sales and purchase data exist, when KPI-01 runs, then it equals `(Purchases Cost / Net Sales) × 100`.
- Given KPI-01 is `≤ 30.0%`, when displayed, then it shows as meeting target; above `30.0%`, flagged as above target.
- Given Baseline and Pilot data exist, when viewed, then periods remain separable.

### US-02: Identify Waste Drivers
As an Executive Chef, I want to analyze waste cost by reason code and ingredient without summing mixed `kg`/`litre` units.  
**Related:** BR-02, BRL-17 | **Priority:** Must Have  
- Given waste records exist, when analyzed, then each row has a valid reason code and INR cost.
- Given Baseline and Pilot exist, when compared, then ingredient and reason totals are shown separately.

### US-03: Detect Receiving Shortages
As Receiving Personnel, I want to compare invoiced vs. received quantities and track scale-check coverage.  
**Related:** BR-03 | **Priority:** Must Have  
- Given a delivery is logged, when compared, then shortage qty and INR value are calculated.
- Given scale checks are recorded, when reported, then coverage is shown as a descriptive metric (not proven causation).

### US-04: Improve Preparation Yield
As an Executive Chef, I want to compare actual vs. standard yield and excess trim across the 8 tracked perishables.  
**Related:** BR-04 | **Priority:** Must Have  
- Given prep logs exist, when evaluated, then yield gap (`Actual Yield % − Standard Yield %`) and excess trim (`kg`) are reported by period.

### US-05: Monitor Stock-Out Incidents
As an Executive Chef, I want to monitor `GR-01` stock-outs alongside waste reductions.  
**Related:** BR-05 | **Priority:** Must Have  
- Given service exceptions exist, when counted, then only `Stock-out` rows enter `GR-01`.

### US-06: Compare Baseline and Pilot Performance
As a Restaurant Owner, I want a consolidated comparison of W1–W4 and W5–W8 with simulation disclosures.  
**Related:** BR-06 | **Priority:** Must Have  
- Given 8 weeks of simulated data exist, when loaded, then KPIs, bridge caveats, and simulation labels are visible.

### US-07: Review Waste Performance Weekly
As an Executive Chef, I want weekly waste trends to catch recurring spoilage or over-prep.  
**Related:** BR-02, BR-06 | **Priority:** Should Have  
- Given weekly waste rows exist, when charted, then weekly peaks and dips are identifiable.

### US-08: Maintain KPI Reporting Consistency
As a Business Analyst, I want identical KPI definitions across periods and artifacts.  
**Related:** BR-06 | **Priority:** Must Have  
- Given the KPI dictionary exists, when validated, then SQL, docs, and Power BI match.

### US-09: Audit POS `is_86_flagged` Mismatches
As a Business Analyst, I want mismatched POS `is_86_flagged` rows isolated from `GR-01` so data-quality errors do not distort stock-outs.  
**Related:** BR-05, BRL-12 | **Priority:** Should Have  
- Given POS rows have `is_86_flagged` without `Stock-out` coding, when audited, then affected rows and INR value (e.g., Baseline ₹2,940.00) are listed separately.

## 2. Summary

| ID | Story | Priority | Requirement |
|---|---|---|---|
| US-01 | Monitor Food Cost Performance | Must Have | BR-01 |
| US-02 | Identify Waste Drivers | Must Have | BR-02 |
| US-03 | Detect Receiving Shortages | Must Have | BR-03 |
| US-04 | Improve Preparation Yield | Must Have | BR-04 |
| US-05 | Monitor Stock-Out Incidents | Must Have | BR-05 |
| US-06 | Compare Baseline and Pilot Performance | Must Have | BR-06 |
| US-07 | Review Waste Performance Weekly | Should Have | BR-02, BR-06 |
| US-08 | Maintain KPI Reporting Consistency | Must Have | BR-06 |
| US-09 | Audit POS `is_86_flagged` Mismatches | Should Have | BR-05 |
