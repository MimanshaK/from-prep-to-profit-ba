# Risk Register
## From Prep to Profit: La Chambre Royale

**Status:** Complete — Portfolio Artifact

| Risk ID | Risk Description | Likelihood | Impact | Risk Trigger | Mitigation Strategy | Contingency Action | Owner | Residual Risk | Review Cadence |
|---|---|---|---|---|---|---|---|---|---|
| R-01 | Incomplete or unreconciled transaction data distorts KPIs | Medium | High | Purchases vs. waste/sales do not reconcile or `Other Purchases` exceeds ~₹11.5k | Validate types/nulls; isolate `Other Purchases` bridge gap | Flag bridge variance as unreconciled in weekly review; hold causal claims | Business Analyst | Medium | Weekly |
| R-02 | Inconsistent receiving or waste logging | High | High | Missing reason codes or unlogged close disposals on >10% of shifts | Enforce mandatory fields, FIFO labels, and reason codes | Run a 3-day manual spot audit and retrain on close checklist | Store / Purchase Manager | Medium | Weekly |
| R-03 | Staff resistance to prep sheets and logs | Medium | Medium | Repeated blank prep logs or pushback during peak service | Involve Head Chef; keep forms minimal | Revert to core high-risk items only and simplify entry timing | Head Chef | Low | Weekly |
| R-04 | Simulated pilot results misread as proven causation | Medium | High | External reader/stakeholder cites pilot deltas as guaranteed ROI | Keep simulation banners and non-causal caveats explicit | Add explicit scenario disclaimer and rerun sensitivity notes | Business Analyst | Low | Per release |
| R-05 | Incorrect POS `is_86_flagged` coding | Medium | Medium | Mismatched `is_86_flagged` rows without `Stock-out` reason code | Require reason codes; audit mismatches separately | Isolate exceptions in data-quality log and coordinate POS fix | Restaurant Owner / POS Vendor | Low | Weekly |