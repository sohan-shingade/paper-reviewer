# Revision Diff — v5 → v6

## High-level summary

Focused statistical-disclosure revision addressing six required changes from v5 decision letter. Core evaluation matrix unchanged; no new trajectories collected. Substantive additions: (1) "Attribution of category κ improvement" paragraph in §7 disclosing three-factor confound and post-hoc disambiguation rules; (2) two new named limitation paragraphs replacing a single bullet; (3) fourth IAA table row with full-sample κ=0.644; (4) completed Toolathlon DR/FPR for LangSmith and Braintrust; (5) localized claim-language edits in abstract.

## Section-level changes

### Added
- §7, "Attribution of category κ improvement" (~200 words): Three-factor confound disclosure, post-hoc disambiguation rules, reframes κ=0.608 as calibration not validation.
- §9.8, "IAA non-independence (structural limitation)" (~150 words): Elevated from bullet. Three axes of non-independence. "Cross-model consistency check" framing.
- §9.8, "Absence of human IAA" (~100 words): MAST κ=0.88 comparison. Future work designation.

### Modified
- Abstract: "structured prompts" → "structured annotation protocols"; QDR qualified as synthetic-only; κ=0.608 now has n=25 and CI [0.406, 0.781].
- §7, IAA paragraph: 48 trajectories (2 excluded); full-sample κ=0.644 (n=48, CI [0.510, 0.763]) added.
- §2, AgentProp-Bench: "poor-to-fair range" → Landis-Koch "moderate" / "fair" with 0.61 threshold.
- Table 4: LangSmith and Braintrust Toolathlon cells filled (DR=98.6%, FPR=96-100%).
- Table 6: Toolathlon platform column updated.
- Appendix E: Fourth IAA row (full-sample κ=0.644), CI column added, pass-over-classification noted.
- Author's Changelog: Updated to v5→v6.

### Unchanged
- §1-§6, §8, §9.1-§9.7, §10 (except minor), Appendices A-D, F-H, all figures, Tables 1-3, 5, 7-9.

## Figures
- Figure 1 (DR heatmap): unchanged.
- Figure 2 (Cost-performance): unchanged.

## Tables
- Table 4: LangSmith/Braintrust Toolathlon cells completed. Pending footnote replaced.
- Table 6: Toolathlon platform column updated.
- Appendix E IAA table: +1 row (full-sample κ=0.644), +1 column (95% CI).
- All other tables: unchanged.

## References
- No additions or removals.

## Claim language shifts
1. Abstract κ=0.608: now carries n=25, CI [0.406, 0.781], "structured annotation protocols."
2. Abstract QDR: "on the 34-trajectory synthetic degraded set" qualifier added.
3. §7 attribution: κ=0.608 reframed as "achievable annotation consistency under a structured protocol, not as validation of the taxonomy's natural discriminability."
4. §2 AgentProp-Bench: Landis-Koch scale corrected; comparative gap widened.
5. §9.8: IAA non-independence and human IAA absence elevated to named paragraphs.

## Quantitative changes
- Page count: 19 → 20 (+1)
- New named paragraphs: +3
- New data rows: +1 (Appendix E full-sample κ)
- Newly completed Table 4 cells: +4 (LangSmith/Braintrust Toolathlon DR/FPR)
- References: unchanged
