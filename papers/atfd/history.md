# Author's Changelog — v5 → v6

## Source
From HANDOFF.md (Session 9, 2026-05-20)

## All 6 Required Changes from v5 Decision Letter

- **ISS-042 (PRIMARY)**: Added n=25 denominator and 95% bootstrap CI [0.406, 0.781] for category κ=0.608 in abstract, §7, and Appendix E. Acknowledged three-factor attribution confound (prompt engineering, model upgrade, sample restriction). Disclosed that disambiguation rules were developed *after* examining v3 disagreement patterns — framed κ=0.608 as "achievable annotation consistency under a structured protocol, not validation of taxonomy's natural discriminability."
- **ISS-038**: Reported full-sample κ=0.644 (n=48, pass as category, 95% CI [0.510, 0.763]) alongside conditioned κ=0.608 (n=25).
- **ISS-037**: Elevated IAA non-independence from bullet item to named limitation paragraph with three explicit axes and honest scoping as "cross-model consistency check."
- **ISS-010**: Added "Absence of human IAA" as named limitation paragraph with MAST κ=0.88 comparison and explicit distinction between LLM-proxy and human agreement.
- **ISS-043**: Corrected Landis-Koch characterization — AgentProp-Bench κ=0.432 is "moderate," not "poor-to-fair." ATFD's κ=0.320 falls in adjacent "fair" band.
- **ISS-044**: Qualified QDR=20.6% in abstract as "on the 34-trajectory synthetic degraded set."

## Additional Changes
- Changed "structured prompts" → "structured annotation protocols" in abstract to avoid conflating prompt engineering with taxonomy validation.
- **ISS-007**: Completed LangSmith and Braintrust Toolathlon evaluation (pending for 5 versions). DR=98.6%, FPR=96–100%. High FPR driven by event-count threshold (>20) firing on long-horizon traces.

## New Statistical Results

| Measure | κ | 95% CI | n |
|---------|---|--------|---|
| Category (non-pass) | 0.608 | [0.406, 0.781] | 25 |
| Full-sample (pass as category) | 0.644 | [0.510, 0.763] | 48 |

## Platform Toolathlon Results (new)

| Platform | DR% | FPR% |
|----------|-----|------|
| LangSmith (4-rule) | 98.6 | 100.0 |
| Braintrust (4-rule) | 98.6 | 96.4 |

## Statement on experimental data
No new IAA trajectories collected. All evaluation matrix numbers unchanged except LangSmith/Braintrust Toolathlon (newly completed). The IAA statistical presentation is updated (n, CI, full-sample κ) but the underlying annotations are the same as v5.
