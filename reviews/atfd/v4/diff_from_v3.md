# REVISION DIFF: ATFD v3 → v4

## High-level summary

Moderate-to-substantial structural revision that resolves two of the three new serious issues introduced in v3 and adds meaningful new experimental content. Most significant changes: (1) new 3-model LLM-proxy IAA study (binary κ=0.751, outcome κ=0.713, category κ=0.229); (2) Toolathlon correction narrative resolved with two-bug per-version timeline; (3) domain difficulty spectrum contradiction resolved into single canonical ordering; (4) AgentRx added as 6th data source (115 trajectories, corpus 2,462→2,577); (5) abstract reworded ("None comparatively evaluates" instead of "no benchmark"); (6) §10 Discussion eliminated, content merged into §9 subsections; (7) real-domain CA=0.093 promoted to abstract; (8) Fleiss' κ=0.557 category-level foregrounded as primary IAA headline. GPT-5 token count (28,660) carried forward unexplained. McNemar usage unchanged. Page limit still violated.

---

## Section-level changes

### Added
- §7: 3-model LLM-proxy IAA study (Claude Sonnet 4, GPT-5, Gemini 3.1 Flash on 50 trajectories)
- §6: Data correction note rewritten — two bugs named with per-version timeline and per-system effects
- Appendix F: Full LLM-proxy IAA tables
- Abstract: CA=0.093 real-domain figure, AgentRx as 6th source, κ=0.751 IAA claim

### Removed
- §10 Discussion (§10.1–10.3) — eliminated entirely, content merged into §9 subsections
- §11 Conclusion → renumbered to §10

### Modified
- Abstract: "yet no benchmark comparatively evaluates" → "None comparatively evaluates the heterogeneous monitoring tools"
- §1 Contribution 4: Fleiss' κ=0.557 category-level foregrounded; binary κ=0.320 retained but deprioritized
- §1 Contribution 3: AgentRx added as 6th data source (2,577 trajectories)
- §7: Restructured to lead with κ=0.557 category-level; binary κ=0.320 with PABAK footnote
- §8: Braintrust vs LangSmith discrepancy → "execution semantics" (was "threshold differences")
- §9.1: "six systems" → "seven systems"
- §9.2: Single canonical domain ordering: SWE-BENCH → Toolathlon → Synthetic → Retail → Airline → ATBench
- §9.3: Real-domain CA paragraph expanded with per-domain breakdown
- §9.5/§9.6: Toolathlon FPR=46% breakdown by category (hallucination 37%, missing_action 21%, wrong_args 16%)
- §9.8 Limitations: References new IAA proxy study
- Figure 1: FPR values overlaid in cells where available

### Unchanged
- §3 Taxonomy, §4 Task Definition, §5 Metrics — identical
- Main results table numerical values — identical to v3
- Appendices A, B, C, D, G — identical

---

## Key numerical changes

| Metric | v3 | v4 | Change |
|--------|----|----|--------|
| Fleiss' κ, binary | 0.320 | 0.320 | Unchanged (deprioritized) |
| Fleiss' κ, category (150 synthetic) | Not foregrounded | 0.557 (moderate) | New primary framing |
| PABAK | 0.920 | 0.920 | Unchanged |
| LLM-proxy IAA, binary κ | Not reported | 0.751 (substantial) | New |
| LLM-proxy IAA, outcome κ | Not reported | 0.713 (substantial) | New |
| LLM-proxy IAA, category κ | Not reported | 0.229 (fair) | New |
| CA (Claude, synthetic) | 0.545 | 0.545 | Unchanged |
| CA (Claude, real-domain) | 0.093 (body only) | 0.093 (now in abstract) | Promoted |
| Corpus size | ~2,462 | 2,577 | +115 (AgentRx) |
| Section count | 11 | 9 (+appendix) | -2 |
| Active citations | ~42 | 33 | -9 |
| GPT-5 tokens/traj | 28,660 | 28,660 | Unchanged |
| Domain difficulty contradictions | 2 | 0 | Resolved |
| Toolathlon correction contradictions | 1 | 0 | Resolved |

---

## References

### Added
- Barke et al. (2026) — AgentRx (upgraded from citation to primary data source)
- Zheng et al. (2023) — MT-Bench/LLM-as-judge methodology
- Gu et al. (2024) — LLMs-as-Judges survey

### Removed (from active citation)
- ~9 references pruned from body text (retained in bib file)

---

## Issue-by-issue apparent status

| Issue | v3 Status | Apparent v4 Status |
|-------|-----------|-------------------|
| ISS-028 | partial | Addressed (two-bug account coherent) |
| ISS-030 | partial | Addressed ("seven systems" in §9.1) |
| ISS-032 | open | Addressed (two-bug correction narrative) |
| ISS-033 | open | Addressed (single canonical ordering) |
| ISS-021 | open | Addressed (FPR overlay in Figure 1) |
| ISS-035 | open | Addressed (R3 retracted as reviewer error) |
| ISS-009 | open | Partial (reworded but functional overclaim persists) |
| ISS-010 | open | Partial (LLM-proxy IAA added, no human IAA) |
| ISS-034 | open | Partial (per-domain breakdown explains mean) |
| ISS-014 | open | Partial (§10 eliminated but still over limit) |
| ISS-001 | partial | Partial (κ=0.557 foregrounded, IAA proxy added) |
| ISS-002 | partial | Partial (disclosure improved, structure unchanged) |
| ISS-005 | open | Partial (reframed as design choice) |
| ISS-026 | open | Partial (disclosure improved) |
| Unchanged | — | ISS-003, ISS-004, ISS-006, ISS-007, ISS-011, ISS-012, ISS-016, ISS-023, ISS-025, ISS-027, ISS-031 |
