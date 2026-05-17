# REVISION DIFF: ATFD v2 → v3

## High-level summary

Moderate-to-substantial revision focused on transparency and structural tightening rather than new experimental work. Most significant changes: (1) Claude and GPT-5 tau-bench evaluations scaled from n=20 to n=100, revealing DR collapses (100%→77.3% retail, 100%→66.7% airline); (2) Toolathlon data correction elevated from caption to named "Data correction note" in §6; (3) §8 headcount error corrected ("6 systems" → "7 systems"); (4) GPT-5 list-price cost disclosed (~$0.23/traj); (5) PABAK=0.920 computed with self-critical framing; (6) CA=0.489/0.545 inconsistency resolved; (7) paper compressed from 22 to 20 pages. Two fatal structural issues — κ=0.320 below 0.70 threshold (ISS-001/ISS-027) and circularity (ISS-002) — remain unresolved. Abstract "no benchmark" overclaim (ISS-009) hedged but not retracted. Domain difficulty spectrum reordered, creating internal contradiction. GPT-5 token count increased from 18,718 to 28,660 (unexplained).

---

## Section-level changes

### Added
- §6, "Data correction note" paragraph — Dedicated disclosure of Toolathlon adapter bug and compute_all_metrics.py correction
- §10.3, Limitation item 7: "Synthetic circularity" — Explicit statement that CA measures label recovery, not external validity
- §1, "Why this benchmark is necessary" paragraph — Three motivating real-world incidents
- Appendices D (Failure Category Distribution), E (F1 and CA), F (Error Analysis)

### Removed
- No full sections removed

### Modified
- §7 Ground Truth: PABAK=0.920 computation added with self-critical language ("does not rescue the protocol")
- §8 Evaluated Systems: "6 systems" → "7 systems"; GPT-5 token count 18,718→28,660
- §9.1 Main Results: Table 5 updated — Claude retail n=20→100 (DR 100%→77.3%), airline n=20→100 (DR 100%→66.7%)
- §9.3 Per-Category Analysis: CA correctly states 0.545 (was 0.489 in v2)
- §9.5 Cost Analysis: GPT-5 list-price ~$0.23/traj disclosed
- §10.1 Domain Difficulty: Spectrum reordered; Claude Toolathlon FPR=46% analyzed
- §10.3 Limitations: Restructured from 6 to 7 items
- §11 Conclusion: CA=0.545 consistent; "below 0.5" removed

### Unchanged
- §3: Taxonomy (identical)
- §4: Task Definition (identical)
- §5: Metrics (identical)
- §9.4: Expanded Synthetic Evaluation (identical values)

---

## Key numerical changes

| Metric | v2 | v3 | Change |
|--------|----|----|--------|
| Claude retail DR (n) | 100% (n=20) | 77.3% (n=100) | -22.7pp; n×5 |
| Claude airline DR (n) | 100% (n=20) | 66.7% (n=100) | -33.3pp; n×5 |
| GPT-5 tokens/trajectory | 18,718 | 28,660 | +53% |
| Page count | ~22 | ~20 | -2 |
| CA (synthetic, Claude) | 0.545 | 0.545 | Unchanged |
| Fleiss' κ (binary) | 0.320 | 0.320 | Unchanged |
| PABAK | Not reported | 0.920 | New |
| Naive Heuristic Toolathlon DR | 0.0% (corrected) | 79.2% | Reversal |
| GPT-5 list-price cost | Not disclosed | ~$0.23/traj | New |

---

## References

### Added
- Byrt et al. (1993) — PABAK citation
- ETH SRI (2025) — ToolFuzz
- Deloitte Switzerland (2025) — AI hallucinations (motivating incident)
- Responsible AI Labs (2025) — AI safety incidents
- Thomas et al. (2025) — Ground truth rethinking
- HKUST-NLP (2026) — Toolathlon
- AI45Research (2025) — ATBench
- Xiang et al. (2024) — InjecAgent

### Removed
- James (2026) — IAA methodology reference

---

## Issue-by-issue status from v2 reviewers

| Issue | v3 Status | Key Change |
|-------|-----------|------------|
| ISS-024 | Addressed | CA=0.545 consistent throughout |
| ISS-029 | Retracted | Reviewer misread; CI valid |
| ISS-030 | Partial | Fixed in §8, missed in §9.1 |
| ISS-007 | Partial | n=20→100 for Claude/GPT-5; DR collapsed |
| ISS-025 | Partial | List price disclosed |
| ISS-028 | Partial | Elevated but narrative contradictory |
| ISS-009 | Partial | AgentCompass in abstract; framing unchanged |
| ISS-027 | Partial | PABAK self-critique added |
| ISS-031 | Partial | FPR analyzed but speculatively |
| ISS-001 | Partial | Unchanged |
| ISS-002 | Partial | Better disclosure |
| ISS-014 | Not addressed | 20 pages vs 8-page limit |
| ISS-021 | Not addressed | No FPR overlay |
