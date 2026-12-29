# Risk Register
## From Prep to Profit: La Chambre Royale

| Risk ID | Risk Description | Likelihood | Impact | Mitigation Strategy | Owner | Residual Risk | Review Cadence |
|---|---|---|---|---|---|---|---|
| R-01 | Incomplete or unreconciled transaction data distorts KPIs | Medium | High | Validate types/nulls; isolate `Other Purchases` bridge gap | Business Analyst | Medium | Weekly |
| R-02 | Inconsistent receiving or waste logging | High | High | Enforce mandatory fields, FIFO labels, and reason codes | Store / Purchase Manager | Medium | Weekly |
| R-03 | Staff resistance to prep sheets and logs | Medium | Medium | Involve Head Chef; keep forms minimal | Head Chef | Low | Weekly |
| R-04 | Simulated pilot results misread as proven causation | Medium | High | Keep simulation banners and non-causal caveats explicit | Business Analyst | Low | Per release |
| R-05 | Incorrect POS `is_86_flagged` coding | Medium | Medium | Require reason codes; audit mismatches separately | Restaurant Owner / POS Vendor | Low | Weekly |