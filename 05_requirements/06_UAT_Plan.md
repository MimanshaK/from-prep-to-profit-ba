# User Acceptance Testing (UAT) Plan
## From Prep to Profit: La Chambre Royale

**Status:** Pass — simulated analytical validation (pending final export parity check)

## 1. Test Cases

| Test Case ID | Requirement | Test Scenario | Expected Result | Status |
|---|---|---|---|---|
| UAT-01 | BR-01 | Validate Food Cost % for W1–W4 and W5–W8 | Baseline 34.86%, Pilot 30.44%; target ≤ 30.0% (met in W7–W8) | Pass |
| UAT-02 | BR-02 | Validate waste cost and waste % | Waste ₹68,445.56 -> ₹13,034.14; verify 16.13% -> 3.50% vs. `03_analysis/results/` | Pass (verify parity) |
| UAT-03 | BR-02 | Identify top baseline waste driver | Salmon Fillet is #1 baseline waste contributor | Pass |
| UAT-04 | BR-03 | Validate short-weight loss | ₹9,259.80 -> ₹747.53 with descriptive scale-check coverage | Pass |
| UAT-05 | BR-04 | Validate prep yield & excess trim | Excess trim 70.57 kg -> 15.76 kg (8 perishables); yield gap narrows | Pass |
| UAT-06 | BR-05 | Validate stock-outs & POS audit | Stock-outs 22 -> 3; 4 Baseline POS rows (₹2,940.00) audited separately | Pass |
| UAT-07 | BR-06 | Filter Baseline vs. Pilot | All 3 Power BI pages update consistently | Pass |
| UAT-08 | BR-06 | Review caveats & recommendations | Simulation notes, bridge gap, and non-causal wording present | Pass |

## 2. Limitations
Simulated analytical validation only; no live POS integration or real stakeholder sign-off.