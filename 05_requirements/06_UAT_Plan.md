# User Acceptance Testing (UAT) Plan

## 1. Purpose

The purpose of User Acceptance Testing (UAT) is to validate that the *From Prep to Profit: La Chambre Royale* dashboard and its supporting analysis meet the documented business requirements and provide meaningful insights for restaurant operations.

This UAT plan focuses on KPI accuracy, dashboard usability, data interpretation, and business decision support.

## 2. UAT Objectives

- Validate KPI calculations against the underlying analysis.
- Confirm that dashboard visuals reflect the correct baseline and pilot periods.
- Ensure users can identify key food-cost and operational issues.
- Verify that business requirements are addressed.
- Confirm that dashboard insights support actionable recommendations.

## 3. UAT Scope

### In Scope
- Food Cost % KPI
- Waste % and Waste Cost KPIs
- Prep yield and excess trim analysis
- Receiving shortage and scale-check analysis
- Stock-out monitoring
- Baseline vs. pilot comparison
- Dashboard filters, visuals, and interpretation

### Out of Scope
- Live POS integration
- Real-time inventory tracking
- Production deployment
- Validation against actual restaurant transactions
- Testing of external vendor systems

## 4. Test Cases

| Test Case ID | Requirement | Test Scenario | Expected Result | Status |
|---|---|---|---|---|
| UAT-01 | BR-01 | Validate Food Cost % calculation for baseline and pilot periods | Baseline displays 34.86% and pilot displays 30.44%; target is 30% | Pass |
| UAT-02 | BR-02 | Validate waste cost and waste % comparison | Waste cost decreases from ₹68,445.56 to ₹13,034.14; waste % decreases from 16.13% to 3.50% | Pass |
| UAT-03 | BR-02 | Identify the highest-cost waste ingredient | Salmon Fillet is identified as the largest waste contributor | Pass |
| UAT-04 | BR-03 | Validate receiving shortage analysis | Short-weight loss decreases from ₹9,259.80 to ₹747.53 | Pass |
| UAT-05 | BR-04 | Validate prep yield and excess trim analysis | Excess trim and yield gap show improvement during the pilot | Pass |
| UAT-06 | BR-05 | Validate stock-out comparison | Stock-outs decrease from 22 to 3; POS flagging discrepancy is identified | Pass |
| UAT-07 | BR-06 | Compare baseline and pilot periods using dashboard filters | Dashboard visuals update consistently for the selected period | Pass |
| UAT-08 | BR-06 | Review dashboard insights and recommendations | Recommendations are traceable to findings and support business decisions | Pass |

## 5. UAT Execution

| Role | Responsibility |
|---|---|
| Business Analyst | Prepare test cases, execute validation, and document results |
| Restaurant Owner | Review business relevance and approve outcomes |
| Head Chef | Validate prep and waste-related findings |
| Store / Purchase Manager | Validate receiving and shortage-related findings |

## 6. Entry Criteria

- BRD and business rules are documented.
- User stories and traceability matrix are available.
- Dashboard pages are developed.
- KPI definitions are documented.

## 7. Exit Criteria

- All defined test cases have been executed.
- KPI calculations align with the analysis outputs.
- No critical discrepancies remain unresolved.
- Findings and recommendations are traceable to requirements.

## 8. Assumptions and Limitations

- The project uses simulated restaurant data.
- UAT results represent analytical validation and assumed stakeholder acceptance, not actual restaurant user testing.
- Test cases and stakeholder roles are designed for portfolio demonstration.
- Test outcomes should be revalidated if the underlying data or KPI definitions change.

## 9. UAT Summary

The dashboard and supporting analysis were reviewed against the defined test scenarios. The simulated results indicate that the dashboard addresses the documented business requirements and provides decision-support insights for food cost, waste, prep yield, receiving, and stock-out monitoring.

**UAT Status: Pass — simulated analytical validation.**