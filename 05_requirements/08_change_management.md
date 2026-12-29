# Change Management Plan
## From Prep to Profit: La Chambre Royale

**Project Type:** Simulated Business Analyst Case Study  
**Status:** Complete — Portfolio Artifact

---

## 1. Objective

Support adoption of low-friction food-cost, receiving, FIFO, prep-yield, waste-logging, and POS reason-code controls without slowing peak service.

## 2. Phased Rollout

| Phase | Timing | Core Actions | Owner |
|---|---|---|---|
| Align | Pre-Pilot | Confirm KPI definitions, 30.0% target assumption, and simulation boundaries | Restaurant Owner, BA |
| Equip | Week 4–5 | Print date/FIFO labels, standardize prep sheets, verify scales, configure POS reason codes | Store / Purchase Manager, Head Chef |
| Pilot | Weeks 5–8 | Execute daily scale checks, FIFO placement, prep vs. actual logging, and `Stock-out` coding | Kitchen & Receiving Team |
| Sustain | Post-Pilot | Run Monday 15-minute KPI reviews; reconcile `Other Purchases` and monitor ongoing waste % | Restaurant Owner, Head Chef |

## 3. Resistance Mitigation

- **Time pressure during rush:** Keep waste and receiving entries to mandatory fields only (date, item, unit, qty, reason code).
- **Fear of blame:** Frame KPIs as process diagnostics; audit POS `is_86_flagged` mismatches separately from true stock-outs.
- **Data-quality drift:** Block summing mixed `kg` and `litre` quantities; explicitly scope prep-yield targets to the 8 tracked perishables.

## 4. Adoption Metrics

- Scale-check completion rate (baseline 41% -> pilot 91% in simulated run; verify causation separately).
- Waste log completeness (% of disposals with valid reason code).
- POS `is_86_flagged` mismatch count (target: 0 unexplained rows).
- Weekly Monday KPI review attendance and action closure.