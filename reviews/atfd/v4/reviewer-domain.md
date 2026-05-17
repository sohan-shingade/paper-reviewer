# REVISION REVIEW — reviewer-domain — v4

## Updated recommendation
Reject

## Updated confidence
4

## Updated expertise
5

## Trajectory verdict
improving

## Summary

v4 is the first revision I have read in this cycle that resolves structural contradictions rather than just disclosing them more thoroughly. The two-bug Toolathlon correction account (ISS-032) is finally coherent. The domain difficulty spectrum is now given in a single consistent ordering (ISS-033). The LLM-proxy IAA study is a genuine addition — binary κ=0.751 is a real result that addresses years of criticism about the taxonomy's external validity. These are meaningful improvements, not disclosure theater. However, the paper introduces a new and serious overclaim in the abstract: claiming that κ=0.751 on binary detection "validates taxonomy reproducibility" when the IAA study's own category κ=0.229 is what tests taxonomy reproducibility, and 0.229 is only "fair." The paper has earned "improving" for the first time, but it still cannot be accepted with an abstract that misrepresents its central validation instrument. The GPT-5 token count situation is now at least honestly framed as a deliberate design choice, even if it remains the benchmark's most consequential methodological limitation.

---

## Per-issue verdicts

### ISS-001
- Verdict: partial
- Evidence: §7. The LLM-proxy IAA study (binary κ=0.751) is a material improvement — the closest the paper has come to external validation of the binary detection task. But the multi-judge consensus protocol still achieves κ=0.320 on binary detection of the synthetic set, and real-domain category-level annotation remains "future work."
- Notes: Upgrade from open to partial warranted. The new IAA study covers 50 trajectories, uses LLMs as human proxies, and is conducted on a subset.

### ISS-002
- Verdict: partial
- Evidence: §7 "Circularity disclosure" paragraph retained and expanded. Real-domain CA=0.093 cited as external validation. Abstract still lists CA=0.545 as headline without inline qualification.

### ISS-003
- Verdict: partial
- Evidence: §2 retains non-comparability framing for Trajectory Guard. No change from v3.

### ISS-004
- Verdict: partial
- Evidence: §2 retains "comparable to ATFD's 0.320" framing for AgentProp-Bench κ=0.432. A 35% relative difference is not "comparable."

### ISS-005
- Verdict: partial
- Evidence: §8 explicitly frames token asymmetry as design choice: "The token asymmetry is part of what the benchmark measures." This is a more honest framing than v3. Upgrade from not_addressed.
- Notes: The reframe is intellectually defensible — evaluating real-world deployment interfaces. The abstract/results still compare DR without inline caveat.

### ISS-006
- Verdict: partial
- Evidence: §9.7 retains honest framing. No change from v3.

### ISS-007
- Verdict: partial
- Evidence: Most critical cells remain at n<100. The n=100 discovery that Claude's DR collapsed remains a cautionary tale for remaining small-n cells.

### ISS-009
- Verdict: partial
- Evidence: Abstract now reads "None comparatively evaluates" — genuine improvement in precision. However, abstract also says "validating taxonomy reproducibility" based on binary κ=0.751 — new overclaim. Net: partial.

### ISS-010
- Verdict: not_addressed
- Evidence: §7 LLM-proxy IAA reports category κ=0.229 — "fair." This substantiates rather than addresses ISS-010. No human IAA after four versions.

### ISS-014
- Verdict: not_addressed
- Evidence: Paper still not NeurIPS-compliant. Structural compression is real and welcome but insufficient.

### ISS-025
- Verdict: partial
- Evidence: Cost appendix shows GPT-5 at estimated ~$0.23/traj with footnote. Table still shows $0.000 as primary. No change from v3.

### ISS-026
- Verdict: partial
- Evidence: New framing in §8 — "deliberate design" recharacterization. Per-domain token breakdown (18,718 synthetic, 28,130–29,252 real) now explicit. Upgrade from not_addressed.

### ISS-027
- Verdict: partial
- Evidence: §7 PABAK footnote: "does not rescue the protocol: when 97% of cases are unanimous, the benchmark is not meaningfully testing binary discrimination." Notably honest self-critique.

### ISS-028
- Verdict: addressed
- Evidence: §6 "Data correction note" gives clear per-bug, per-version, per-system account. Naive heuristic stability at 79.2% explained mechanistically.

### ISS-030
- Verdict: addressed
- Evidence: §9.1 refers to "seven systems." Verified.

### ISS-031
- Verdict: partial
- Evidence: §9.6 provides FPR breakdown: communication.hallucination 37%, action.missing_action 21%, action.wrong_args 16%. More specific than v3. Still no ablation.

### ISS-032
- Verdict: addressed
- Evidence: Two-bug account distinguishes why naive heuristic is unaffected (reads raw events, not LLM analysis) while LLM judges were affected. Mutually consistent timeline.

### ISS-033
- Verdict: addressed
- Evidence: Single canonical ordering in §9.2 and §9.6. No contradictions.

### ISS-034
- Verdict: partial
- Evidence: Per-domain breakdown (18,718 synthetic, 28,130–29,252 real) explains mean. Plausible domain-dependent variation. Upgrade from open.

### ISS-035
- Verdict: partial
- Evidence: McNemar applied to paired binary decisions — legitimate for comparing classifiers on same trajectories. Abstract links McNemar to DR comparison, not FPR. But framing inconsistency with §8's CLI caveat persists.

---

## New issues raised

### NEW-1
- Summary: The abstract claims κ=0.751 "validates taxonomy reproducibility" but category κ=0.229 directly contradicts this.
- Detailed: Binary failure detection (fail vs. not-fail) does not test the taxonomy. Category agreement (κ=0.229) is what tests taxonomy reproducibility. The abstract converts binary agreement into a taxonomy reproducibility claim — factually wrong. §7 is more honest: "Detection agreement is strong; failure typing remains challenging."
- Severity: serious
- Category: claims
- Line refs: Abstract, §7, Appendix F
- Why it's new: IAA study and "validating taxonomy reproducibility" framing are new to v4.

### NEW-2
- Summary: McNemar comparison framed as model comparison in abstract/§9.4 but §8 says it should be read as CLI comparison.
- Detailed: §8 states "Comparisons between GPT-5 and Claude should be read as comparisons between Codex CLI and Claude Code CLI." Yet §9.4 states "Claude outperforms GPT-5 on retail" without qualification. The paper's most prominent statistical claim lacks its own required caveat.
- Severity: moderate
- Category: claims
- Line refs: Abstract, §8, §9.4
- Why it's new: The "deliberate design choice" CLI reframe is new in v4. The inconsistency between §8 and abstract/§9.4 is v4-specific.

---

## Strengths added in this revision

The ISS-032 resolution is the revision's most significant contribution. The domain difficulty spectrum is consistent. The FPR breakdown for Claude on Toolathlon is substantive. The LLM-proxy IAA study is real work. The "deliberate design choice" reframe for CLI token asymmetry is intellectually defensible. The §10 merger improves structure.

## Weaknesses introduced in this revision

The abstract's "validating taxonomy reproducibility" claim is the most serious regression. The CLI vs. model comparison confusion in the abstract is a secondary regression.

## Comments on author engagement

v4 shows the most substantive engagement across the entire revision cycle. ISS-032 and ISS-033 resolutions required genuine intellectual work. The persistent problem is abstract management — every version introduces or retains abstract claims that exceed evidence.

## Specific line-referenced comments (new this round)

- Abstract, "validating taxonomy reproducibility": Must be replaced. Binary κ=0.751 validates binary detection reproducibility only.
- §8 CLI framing: Must propagate to abstract and §9.4 wherever Claude/GPT-5 comparisons appear.
- §9.4: Should read "Claude Code CLI outperforms Codex CLI on retail" or include footnote to §8.
- §7 IAA: 50 trajectories is small. Present as preliminary.

## Questions for the authors (new this round)

1. How does binary κ=0.751 validate "taxonomy reproducibility" when category κ=0.229?
2. Why does §9.4 report McNemar as "Claude outperforms GPT-5" without the §8 CLI qualification?
3. Is the IAA sample drawn from synthetic or real-domain data?
4. Was the v2 GPT-5 token figure (18,718) a synthetic-only mean or cross-domain?

## Consultants invoked (this round)
None.

## Confidential comments to the editor

v4 is meaningfully improved. For the first time, I can see a path to acceptance without additional empirical work. Three changes needed: (1) rewrite abstract IAA claim, (2) apply CLI framing consistently, (3) acknowledge IAA proxy is preliminary. The remaining open issues are honest, adequately disclosed limitations of a benchmarking paper at this scale.
