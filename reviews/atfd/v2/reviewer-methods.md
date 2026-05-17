# REVISION REVIEW — reviewer-methods — v2

## Updated recommendation

Borderline reject

## Updated confidence

5

## Updated expertise

4

## Trajectory verdict

improving

## Summary

Version 2 makes genuine, substantive progress on several of the fatal and serious concerns raised in v1. The multi-judge consensus protocol has been partially executed (κ = 0.320 binary, 0.557 category on 150 synthetic trajectories); citations to Trajectory Guard and AgentProp-Bench have been added; the Toolathlon truncation confound has been quantified and is now defensible; the circularity limitation is disclosed plainly; Wilson CIs are now pervasive; and the paper has compressed 31% to 22 pages. GPT-5 joins the evaluation, and McNemar tests are run on synthetic comparisons.

None of this rescues the paper from its structural predicament, which has not materially changed: the ground truth for all real-domain detection results remains entirely programmatic and unvalidated against the ATFD taxonomy; the κ = 0.320 binary agreement figure is well below the 0.7 threshold the authors themselves cited in v1 and falls in territory that the psychometric literature would call "poor" to "fair" agreement; CA = 0.545 is still reported only on the self-referentially constructed synthetic set; and four issues from v1 remain substantively unaddressed. The authors have engaged seriously — more seriously than most revision submissions I see — but engagement is not resolution. The paper is now a plausible workshop paper that has overstayed its welcome at a proceedings venue.

---

## Per-issue verdicts

### ISS-001 — Multi-judge ground truth protocol described but not executed

- Verdict: partial
- Evidence: §7 "Source 2" now reports LLM-judge consensus on all 150 synthetic trajectories: Fleiss' κ = 0.320 (binary), κ = 0.557 (category among agreeing judges), 96.0% raw agreement. This is real execution, not a description.
- Notes: The partial verdict stands for two reasons. First, κ = 0.320 is, by Landis & Koch's widely used scale, "fair" agreement — not the ≥ 0.7 target the authors themselves stipulated in v1. The paper explains this as a "κ paradox with extreme prevalence" (97% of synthetic trajectories flagged as fail), and that explanation is methodologically defensible. But the paradox cuts both ways: if prevalence this extreme renders κ uninterpretable, then reporting κ at all as a validation metric is misleading. The 54.9% full three-way category agreement is the more honest number, and it tells us that in roughly half of cases the three judges agree on which failure type they're looking at — a level of category discriminability that is adequate but not impressive. Second, and more importantly, the multi-judge consensus covers only synthetic trajectories. For all six real-domain detection results — the paper's empirical core — ground truth remains programmatic, and no human or LLM judge has validated that those programmatic labels map onto the ATFD taxonomy.

### ISS-002 — Synthetic dataset circularity

- Verdict: partial
- Evidence: §7 "Circularity disclosure" explicitly names the dual role and offers three mitigations: (1) programmatic GT is primary; (2) three independent model families in consensus; (3) Claude's contribution reported alongside, not instead of, the other judges. §10.5 limitation 6 repeats this.
- Notes: The disclosure is honest and appropriate. The mitigation is only partially effective. Mitigation (1) is real: programmatic verdicts are indeed primary for all real-domain DR results. Mitigation (2) is weaker than claimed: Claude is one of three judges in the consensus that defines the category labels on synthetic data, and Claude is also the system being evaluated for CA on that same synthetic data. The honest statement is that CA on synthetic data measures prompt-following accuracy within a self-consistent system, and this is now said in §10.5 — but the abstract and results sections still present CA as if it were an external validity measure.

### ISS-003 — Trajectory Guard not cited

- Verdict: addressed
- Evidence: §2.4 now cites Advani (2026) and describes the distinction (specialized model vs. deployed tool evaluation) clearly.
- Notes: The positioning relative to Trajectory Guard is accurate and fair.

### ISS-004 — AgentProp-Bench not cited

- Verdict: addressed
- Evidence: §2.4 cites Gurram (2026) and correctly characterizes its finding about basic judge reliability.
- Notes: The citation is substantively integrated, not decorative.

### ISS-005 — GPT-4.1 excluded; Claude Sonnet 4 dual role

- Verdict: partial
- Evidence: GPT-5 added as 7th system (§8, Tables 6 and 8). Dual role disclosed in §7 circularity block.
- Notes: GPT-5 is a stronger model than GPT-4.1 and its inclusion enriches the evaluation. However, GPT-5 is evaluated only on the 150-trajectory synthetic set (Table 8), not on any real domain. This recreates, for GPT-5, the same single-dataset problem that plagued Llama 3.3 70B in v1. The dual-role disclosure is adequate.

### ISS-006 — Platform evaluation foregone conclusion

- Verdict: partial
- Evidence: §8 now explicitly states: "testing 4 rules against a 24 subcategory taxonomy produces a partially predetermined coverage gap." §10.2 repeats this framing.
- Notes: The framing is more honest than v1. But "partially predetermined" is doing heavy lifting. The coverage gap is fully predetermined — 4 rules cannot, by construction, cover 24 subcategories. The right design — expert-authored comprehensive configurations — remains future work.

### ISS-007 — Sample sizes too small; McNemar not run

- Verdict: partial
- Evidence: Wilson CIs are now pervasive throughout Tables 6 and 8. McNemar tests run on synthetic data (§9.4: χ² > 36, p < 0.001). §10.5 limitation 1 explicitly acknowledges the problem.
- Notes: The CI reporting is a genuine improvement. However, the pairwise significance tests on real domains — where the interesting variation lives — are still not run. The n=20 cells for retail and airline mean that essentially no pairwise comparison between systems on the most policy-relevant domains is statistically supported.

### ISS-008 — Toolathlon truncation confounds hardness claim

- Verdict: addressed
- Evidence: §6 Toolathlon paragraph now reports: "Of the 72 failure trajectories, 64 (88.9%) have fewer than 100 messages in total (median: 45 messages); only 8 (11.1%) are truncated."
- Notes: The 11.1% truncation rate does not materially confound the hardness claim. This was my most clearcut concern from v1, and it was resolved.

### ISS-009 — "No existing benchmark" overclaim

- Verdict: partial
- Evidence: AgentCompass is now cited in §2.4 and distinguished. The abstract still contains "yet no benchmark comparatively evaluates the heterogeneous monitoring tools."
- Notes: The abstract claim survives because the authors have successfully distinguished ATFD from AgentCompass on the axis of system heterogeneity and cost metrics. But readers will notice that the "no benchmark" claim in the abstract is not qualified.

### ISS-010 — Taxonomy lacks inter-annotator agreement

- Verdict: partial
- Evidence: The LLM-judge consensus (κ = 0.320 binary, 0.557 category) serves as a proxy for IAA. §11 Future Work item 6 explicitly lists a human annotation study.
- Notes: LLM agreement is not human IAA. Without a human IAA study, the claim that the taxonomy is discriminable at the subcategory level is unvalidated.

### ISS-011 — Complementarity finding overdetermined

- Verdict: partial
- Evidence: §10.1 now explicitly states: "This complementarity is partly expected from selecting maximally different systems."
- Notes: This is the right framing. The paper no longer oversells complementarity as a surprising discovery.

### ISS-012 — LangSmith vs Braintrust discrepancy

- Verdict: partial
- Evidence: §8 now explains the discrepancy as Braintrust's scorer firing independently on non-terminal errors.
- Notes: The explanation is plausible. However, it demonstrates that "identical rules" produce wildly different behavior due to platform-specific execution semantics.

### ISS-013 — CA=0.489 in abstract misleading

- Verdict: partial
- Evidence: Abstract now correctly states "CA = 0.545 on 150 trajectories." However, §9.3 still says "even Claude Sonnet 4's best CA is only 0.489" — this is the old number, not updated to 0.545.
- Notes: Internal factual inconsistency between §9.3 and Table 8.

### ISS-014 — Paper body ~20 pages vs NeurIPS 8-page limit

- Verdict: not_addressed
- Evidence: Paper is now 22 pages total. Still approximately 14 pages over NeurIPS's 8-page body limit.

### ISS-015 — FPR reported as N/A rather than 0%

- Verdict: addressed
- Evidence: Table 6 footnote now correctly handles FPR reporting.

### ISS-016 — Llama 3.3 70B in primary matrix with 5 missing cells

- Verdict: partial
- Evidence: Llama 3.3 70B removed from Table 6 but still in Figure 1 heatmap with n/a cells. GPT-5 has inherited a version of this problem (synthetic only).

### ISS-017 — Claude Sonnet 4 conflict of interest undisclosed

- Verdict: addressed
- Evidence: §7 Circularity disclosure and funding disclosure are adequate.

### ISS-018 — Dataset name truncated

- Verdict: addressed

### ISS-019 — Telecom domain unexplained omission

- Verdict: addressed
- Evidence: §6 now explains the rationale.

### ISS-020 — "Plan to report κ ≥ 0.7" presupposes outcome

- Verdict: addressed
- Evidence: Language removed. Actual κ = 0.320 reported.

### ISS-021 — Figure 1 heatmap misleading without FPR overlay

- Verdict: not_addressed
- Evidence: Figure 1 still shows DR only, with no FPR information.

### ISS-022 — CA confidence intervals absent

- Verdict: addressed
- Evidence: Table 8 now shows CA 95% CIs from bootstrap with 10,000 resamples.

### ISS-023 — Contribution item 4 claims unexecuted protocol

- Verdict: partial
- Evidence: Language is more honest, distinguishing executed from planned. Still somewhat ambiguous.

---

## Issues I did NOT comment on in v1 but want to verdict now

### ISS-009 (originally co-raised by reviewer-domain and reviewer-generalist)
- Verdict: partial (as noted above)

### ISS-011 (originally raised by reviewer-generalist)
- Verdict: partial (explicit acknowledgment is an improvement, but difficulty ordering stated with more confidence than statistical backing warrants)

---

## New issues raised

### NEW-1
- Summary: §9.3 still reports CA = 0.489 as Claude Sonnet 4's "best CA," contradicting Table 8 which shows 0.545.
- Detailed: §9.3 contains "even Claude Sonnet 4's best CA is only 0.489, indicating that identifying failure type is dramatically harder than detecting failure existence." Table 8 reports CA = 0.545 [0.416, 0.668] on the 150-trajectory set. The revision updated the abstract and Table 8 but missed §9.3. This is an internal factual inconsistency.
- Severity: moderate
- Category: claims
- Line refs: §9.3, Table 8
- Why it's new: Inconsistency introduced by the revision — v1 reported 0.489 consistently.

### NEW-2
- Summary: GPT-5 cost reported as "$0.000" in Table 9 via subscription — misleading.
- Detailed: Table 9 shows GPT-5 $/traj = 0.000 with footnote about Codex CLI subscription. Cost is a first-class metric in this paper. Reporting GPT-5 at $0.00 obscures that GPT-5 at list pricing would be among the most expensive systems. A reader using Table 9 for deployment decisions would conclude GPT-5 is free.
- Severity: serious
- Category: ethics
- Line refs: Table 9, §9.5
- Why it's new: GPT-5 did not appear in v1.

### NEW-3
- Summary: §8 states "We evaluate 6 systems" while the abstract and Table 4 present 7.
- Detailed: The "6 systems" language appears to be a stale artifact of v1. GPT-5 has actual results in Tables 8 and 7.
- Severity: minor
- Category: writing
- Line refs: §8, Table 4, Abstract
- Why it's new: GPT-5 added in revision; this sentence was not updated.

### NEW-4
- Summary: Claude Sonnet 4 FPR on Toolathlon is 46.4% — highest of any system on any domain — but not analyzed.
- Detailed: Table 6 shows 95.8% DR at 46.4% FPR on Toolathlon. Nearly half of passing trajectories are flagged as failures. The analysis sections celebrate the DR without discussing the FPR or computing the precision-recall tradeoff. A system that cries wolf on 46.4% of good trajectories is producing alert fatigue, not useful monitoring.
- Severity: serious
- Category: claims
- Line refs: Table 6, §10.1, §9.2
- Why it's new: In v1 focus was on the truncation confound (ISS-008). With that resolved, the FPR stands alone as an unanalyzed outlier.

---

## Strengths added in this revision

The truncation analysis for Toolathlon resolves a concern I held firmly. The circularity disclosure in §7 and §10.5 is admirably frank. Wilson CIs throughout Table 6 transform an uninterpretable matrix into one where uncertainty is visible. McNemar tests on synthetic are appropriate and the result (LLM judges >> naive heuristic; LLM judges indistinguishable on synthetic) is genuine. The Trajectory Guard and AgentProp-Bench citations are properly integrated. The 31% length reduction shows disciplined editing.

---

## Weaknesses introduced in this revision

GPT-5's cost reporting ($0.00 via subscription) is a new methodological problem. The CA inconsistency between §9.3 (0.489) and Table 8 (0.545) is an artifact of incomplete revision editing. The Claude Sonnet 4 Toolathlon FPR (46.4%) is the elephant in the results section that the analysis ignores.

---

## Comments on author engagement

The authors engaged seriously and specifically. The Toolathlon truncation analysis, the circularity disclosure, the κ reporting, the telecom explanation, and the CI additions are all direct responses to v1 concerns, implemented correctly. This is not a surface-level revision — real work was done. The failure to address ISS-014 (page limits) is conspicuous. The CA inconsistency in §9.3 is a clear editing error rather than evasion. The GPT-5 cost issue reads as oversight rather than manipulation, but it is a serious methodological problem regardless of intent.

What the authors have not done is execute the work that would make the paper's central claims defensible: human IAA on the taxonomy, multi-judge validation on real-domain trajectories, and expanded real-domain sample sizes. These are listed as future work. They belong in this paper.

---

## Specific line-referenced comments (new this round)

- §9.3: "even Claude Sonnet 4's best CA is only 0.489" — update to 0.545 [0.416, 0.668]. Most important copyedit required.
- §8 opening: "We evaluate 6 systems" — should be 7.
- Table 9 / GPT-5 row: Either impute list-price cost or remove GPT-5 from cost comparison.
- Table 6 caption: Toolathlon FPR for Claude Sonnet 4 (46.4%) deserves mention.
- §7 "κ paradox" explanation: Should report prevalence-adjusted statistics (PABAK) rather than citing the paradox as justification.
- Figure 1: Llama 3.3 70B row should be visually distinguished. GPT-5 absent from Figure 1 while present in Table 8 is inconsistent.
- §10.2: "proving the detection gap is a property of rule coverage, not platform capability" — contradicted by the Braintrust vs LangSmith retail discrepancy (91.7% vs 0% with identical rules).

---

## Questions for the authors (new this round)

1. §9.3 reports CA = 0.489 but Table 8 reports 0.545. Which is correct?
2. What would GPT-5's API list-price cost be for the 150 trajectories?
3. Claude Sonnet 4's Toolathlon FPR is 46.4%. Does a 46.4% FPR render that detection operationally useful? What is the F1?
4. The Braintrust vs LangSmith retail discrepancy is explained by platform execution semantics. How does this reconcile with §10.2's claim about rule coverage?
5. Would PABAK or a prevalence-adjusted metric give a different picture of binary agreement?
6. Is it appropriate to present the benchmark's main real-domain results without any CA estimates?

---

## Consultants invoked (this round)

None.

---

## Confidential comments to the editor

The trajectory is genuinely improving and the authors are engaging in good faith. The revision removed several of the most embarrassing gaps from v1. What remains is a paper that: (a) still cannot be submitted to NeurIPS at its current length; (b) has its most important metric (CA) measured only in a self-referential evaluation context; and (c) has introduced two new methodological problems (GPT-5 cost reporting; CA inconsistency) that suggest the revision was executed under time pressure. My updated recommendation is borderline reject because the paper is within striking distance of defensibility — but at NeurIPS as written, it is not submittable on length alone.
