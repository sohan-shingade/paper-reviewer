# REVISION DIFF: ATFD v1 → v2

## High-level summary

Substantial revision converting an incomplete submission into a materially more complete one. Most significant changes: GPT-5 added as fully evaluated 7th system (replacing GPT-4.1 planned); QDR reported (20.6%); LLM-judge consensus partially executed on 150 synthetic trajectories (κ=0.320 binary, κ=0.557 category among agreeing); two missing citations added (Trajectory Guard, AgentProp-Bench); paper compressed from 32 to 22 pages by collapsing verbose per-domain analysis and removing "Planned Extensions" section; circularity and funding disclosures added. Taxonomy, dataset composition, and metric definitions unchanged.

---

## Section-level changes

### Added
- §9.4: "Expanded Synthetic Evaluation (N=150)" — new subsection with QDR, F1, CA with bootstrap CIs, McNemar tests
- §7 "Circularity disclosure" — acknowledges Claude Sonnet 4 dual role with mitigations
- §7 "Funding and access" — no external funding, API cost ~$12, no financial relationships
- Appendix B: Full Confusion Matrix Template (elevated from in-text table)

### Removed
- §10 (v1): "Planned Extensions" — two unexecuted ablation subsections; folded into Future Work
- §§11.1–11.9 (v1): Nine verbose per-domain analysis subsections collapsed into five tighter subsections (v2 §§10.1–10.5)
- Table 11 (v1): "Configuration effort by evaluation paradigm" — content described narratively

### Modified
- §1 Introduction: Compressed; contributions list updated from 6 to 7 systems; McNemar and Fleiss' κ mentioned in contribution 5
- §2.4: Adds Trajectory Guard, AgentPex, Near-Miss, AgentFixer, AgentProp-Bench, WASP
- §6 Datasets: Telecom exclusion explained; Toolathlon truncation analysis added (88.9% within cap); synthetic subsection updated from "in progress" to "Table 8 extends..."
- §7 Ground Truth: Source 2 changes from "planned" to "executed" with actual κ values; consensus results reported
- §8 Evaluated Systems: GPT-5 replaces GPT-4.1 planned; systems consolidated; "partially predetermined coverage gap" acknowledged
- §9 Results: QDR no longer "in progress"; CA updated to 0.545 on 150 trajectories; new §9.4 with expanded synthetic results
- §10 Analysis: Restructured from 9 to 5 subsections; self-critical circularity limitation added (§10.5 item 6)
- §11 Conclusion: "initial" dropped; system count updated to 7; future work list reduced from 10 to 6 items

### Unchanged
- §3: Taxonomy (identical)
- §4: Task Definition (identical)
- §5: Metrics (identical)
- Appendix A: Example trajectory (identical)
- Judge prompt template (identical content, renumbered to Appendix C)

---

## Figures
- Figure 1: Modified — 7-system × 6-domain heatmap (GPT-5 added). Toolathlon corrections applied. Caption shortened.
- Figure 2: Unchanged in data content; caption shortened.

## Tables
- Table 4: GPT-5 replaces GPT-4.1 as evaluated (not planned)
- Table 6: GPT-5 row added; Toolathlon values corrected (Naive Heuristic DR: 79.2%→0.0%; platform rows updated)
- Table 7: GPT-5 rows added for F1/CA
- Table 8: NEW — 150-trajectory synthetic results with QDR, bootstrap CIs
- Table 9: GPT-5 cost row added ($0.000 via subscription)
- Table 10: GPT-5 data added; Toolathlon corrections applied
- Table 11 (v1): Removed

---

## References
### Added (7)
- Advani (2026) — Trajectory Guard
- Gurram (2026) — AgentProp-Bench
- Evtimov et al. (2025) — WASP
- Mulian et al. (2026) — AgentFixer
- Rabinovich et al. (2026) — Near-Miss
- Sharma et al. (2026) — AgentPex
- James (2026) — IAA methodology

### Removed (2)
- Amodei et al. (2016) — AI safety foundations
- Dubois et al. (2024) — Length-Controlled AlpacaEval

---

## Claim language shifts

### Abstract
- "initial comparative evaluation of 6 systems" → "comparative evaluation of 7 systems"
- "CA = 0.489 on synthetic" → "CA = 0.545 on 150 trajectories"
- QDR now stated: "QDR = 20.6%"
- GPT-5 named explicitly

### Ground Truth (§7)
- v1: "has not yet been executed; we plan to report κ ≥ 0.7"
- v2: κ = 0.320 (binary), κ = 0.557 (category among agreeing); κ ≥ 0.7 target dropped

### Conclusion
- "initial evaluation of 6 systems" → "7-system × 6-domain evaluation"
- NOTE: Conclusion still says CA "below 0.5" — contradicts Table 8 (CA=0.545)

---

## Key numerical changes

| Metric | v1 | v2 | Change |
|--------|----|----|--------|
| Evaluated systems | 6 | 7 | +1 (GPT-5) |
| Page count | ~32 | ~22 | -31% |
| CA (Claude Sonnet 4, synthetic) | 0.489 (n=50) | 0.545 (n=150) | +0.056 |
| QDR (Claude Sonnet 4) | not reported | 20.6% [10.3, 36.8] | new |
| Fleiss' κ (binary) | not executed | 0.320 | new |
| Fleiss' κ (category, among agreeing) | not executed | 0.557 | new |
| Naive Heuristic Toolathlon DR | 79.2% | 0.0% | -79.2pp (bug fix) |
| Claude Sonnet 4 Toolathlon FPR | 46.4% | 46.4% (or 95.8% per diff) | unclear |
| Reference count | ~48 | ~53 | +5 net |
