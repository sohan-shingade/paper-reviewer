# REVISION DECISION — ATFD: Agent Trajectory Failure Detection — v2

**Authors**: Saisohan Shingade (University of California, San Diego)
**Venue**: NeurIPS
**Difficulty level applied**: brutal
**Previous version**: v1
**Previous recommendation**: Reject
**Current recommendation**: **Reject**
**Trajectory**: improving
**Editor confidence**: high
**Decision date**: 2026-05-12

---

## Editor's letter to authors

Dear Authors,

Thank you for revising "ATFD: Agent Trajectory Failure Detection" and resubmitting to NeurIPS. Your revised manuscript was evaluated by the same three reviewers who assessed v1. The reviewers uniformly acknowledge that the paper is in a better state than before, and all three moved their recommendation from Reject or Strong reject to Borderline reject. The trajectory is improving. That much should be credited.

It is not enough.

The v1 rejection rested on two fatal flaws and a cascade of serious concerns. The two fatal flaws were: (1) the ground-truth protocol was unexecuted and therefore the paper's central validity claim was undemonstrated; and (2) the circularity of using a system's own outputs to construct the benchmark on which that same system is then evaluated remained unaddressed. In v2, both flaws have been partially addressed — the inter-annotator agreement study has been executed on 150 synthetic trajectories, and the circularity has been disclosed. Partial is not the same as resolved. The agreement study produced a Fleiss' kappa of 0.320, which the paper's own stated threshold of 0.70 defines as failing. The circularity disclosure explains the problem without fixing it. These are not minor gaps left for a camera-ready pass; they are the structural load-bearing walls of the scientific contribution, and both are still cracked.

Beyond these residual fatal concerns, v2 introduces new problems that did not exist in v1: a mathematically impossible confidence interval (Table 6, Braintrust retail), a data correction of 79.2% → 0.0% that is buried in a caption rather than disclosed as a data integrity event, a token-count asymmetry between GPT-5 (18,718 tokens/trajectory via Codex CLI) and Claude Sonnet 4 (1,799 tokens) that renders the comparative evaluation uncontrolled, an internal inconsistency in the Conclusion section that reports CA = 0.489 while Table 8 shows CA = 0.545 and then characterizes the result as "below 0.5," and a Section 8 headcount error that says "6 systems" when the paper evaluates 7. A revision that closes serious issues while simultaneously introducing data errors and internally inconsistent claims does not give editors confidence in the manuscript's maturity.

The page limit violation from v1 (32 pages against an 8-page NeurIPS limit) remains in v2 at 22 pages. This is progress; it is not compliance.

Based on the current state of the paper, our decision is **Reject**.

The work is not without substance. Constructing a realistic failure-detection benchmark for LLM agents is a meaningful problem. The multi-domain design, the decomposition into four failure categories, and the new QDR and CA metrics are thoughtful contributions that the field would benefit from. But a benchmark paper that cannot validate its own ground truth labels, that uses the same model family to both generate and judge trajectories, that reports internally inconsistent numbers across sections, and that sits at 22 pages is not in condition for NeurIPS publication. These are not issues addressable in a camera-ready revision.

Should the authors wish to address these concerns, a major rearchitecting of the ground-truth validation protocol is the necessary starting point — one in which human annotators (not LLMs) provide a reference standard on a random sample drawn across all three domains, producing kappa substantially above 0.70. The circularity problem requires either a holdout architecture or at minimum a sensitivity analysis across model families other than Claude/GPT for the judging role. The comparative evaluation requires controlled API access conditions. If those things are done rigorously, the contribution would be publishable; the underlying research question is worth answering. We would encourage a resubmission to a future venue once those structural issues are resolved.

Sincerely,
The Editor

---

## State of the paper

v2 represents a genuine revision effort: the paper is shorter, it now cites the two most relevant prior benchmarks (Trajectory Guard, AgentProp-Bench), it discloses the most significant conflict of interest, it has executed the inter-annotator agreement study on synthetic data, and it adds confidence intervals throughout. The paper has moved from "incomplete submission with planned extensions" to "complete submission with identifiable flaws," which is a meaningful improvement. However, the two root structural problems — invalid ground-truth protocol (κ = 0.320 against a self-stated target of 0.70, and executed on synthetic trajectories only) and the circularity of benchmark construction — remain intact, and v2 introduces three new data integrity issues not present in v1 (impossible CI in Table 6, unexplained data correction, and the CA inconsistency between the Conclusion and Table 8). The paper is better; it is still not publishable at NeurIPS.

---

## Issue closure summary

| Status | v1 | v2 | Δ |
|--------|----|----|---|
| Open | 23 | 12 | -11 |
| Partial | 0 | 10 | +10 |
| Addressed | 0 | 9 | +9 |
| Deferred | 0 | 0 | 0 |
| Won't fix | 0 | 0 | 0 |
| Disputed | 0 | 0 | 0 |
| **Total** | **23** | **31** | **(new issues raised: 8)** |

## Per-axis trajectory

| Axis | v1 state | v2 state | Direction |
|------|----------|----------|-----------|
| Methods | Ground truth unexecuted; QDR/CA undefined; circularity undisclosed | Ground truth executed on synthetic (κ=0.320, below own threshold); circularity disclosed not fixed; GPT-5 comparison uncontrolled | ↑ partial |
| Novelty / positioning | "No benchmark" overclaim; Trajectory Guard and AgentProp-Bench uncited | Both cited; body text differentiates; abstract claim still uncorrected | ↑ partial |
| Statistics | CIs absent; McNemar absent | Bootstrap CIs added; McNemar on synthetic; impossible CI in Table 6 introduced | ↑↓ mixed |
| Reproducibility | Incomplete dataset, labeling in progress | Dataset now complete; API conditions for GPT-5 uncontrolled; cost disclosure misleading | ↑ partial |
| Writing / clarity | 32 pages; planned extensions; internal inconsistencies | 22 pages; planned extensions removed; CA=0.489 vs 0.545 inconsistency introduced; §8 "6 systems" headcount wrong | ↑↓ mixed |
| Claims calibration | Multiple unsupported absolute claims; "first" claims unsubstantiated | Abstract "no benchmark" still present; Conclusion reports CA "below 0.5" when paper shows 0.545 | → no improvement on worst claims |

## Per-reviewer recommendation deltas

| Reviewer | v1 rec | v2 rec | Confidence | Expertise | Weight |
|----------|--------|--------|------------|-----------|--------|
| R1 (methods) | Reject | Borderline reject | 5 | 4 | 20 |
| R2 (domain) | Reject | Borderline reject | 4 | 5 | 20 |
| R3 (generalist) | Strong reject | Borderline reject | 4 | 2 | 8 |

All three reviewers moved in the same direction by one step. R1 (methods, weight 20) and R2 (domain, weight 20) together carry 83% of the weighted signal and both land at Borderline reject, not Borderline accept. R3's upward movement from Strong reject is plausible given the reduction in volume and the completion of previously-planned work, but R3's lower domain expertise (weight 8) means this movement does not override the domain and methods reviewers' residual concerns.

The weighted centroid of recommendation is Borderline reject, with total weight 48 all pointing to that same cell. Borderline reject is distinguished from Borderline accept by the presence of issues that would require another round of major revisions. Every reviewer's partial verdicts on ISS-001 and ISS-002 confirm that another round would be required. NeurIPS does not offer a third revision cycle.

---

## Outstanding concerns

### ISS-001 (serious → from fatal, methods) — raised v1

The inter-annotator agreement study was executed on 150 synthetic trajectories only. Fleiss' κ = 0.320 (binary). The paper's own §4.1 states 0.70 as the validity threshold. The prevalence paradox explanation is valid but incomplete. Real-domain IAA remains absent.

Status: partial
Notes: Requires execution on real-domain trajectories, prevalence-adjusted statistics (PABAK), and either meeting the 0.70 threshold or revising it with justification.

### ISS-002 (serious → from fatal, methods) — raised v1

Circularity is disclosed but not resolved. Claude Sonnet 4 is both an evaluated system and a consensus judge. No sensitivity analysis provided.

Status: partial
Notes: Requires judge-holdout architecture or cross-model sensitivity analysis.

### ISS-005 (serious, methods) — raised v1

GPT-5 via Codex CLI with 18,718 tokens/trajectory vs 1,799 for Claude Sonnet 4. This is an uncontrolled variable.

Status: partial

### ISS-006 (serious, methods) — raised v1

Platform evaluation still uses 4 rules against 24 subcategories. Acknowledged as "partially predetermined" but not redesigned.

Status: partial

### ISS-007 (serious, statistics) — raised v1

Real-domain sample sizes remain at n=20. CIs make uncertainty visible but do not rescue the comparisons.

Status: open

### ISS-009 (serious, claims) — raised v1

Abstract "no benchmark" claim unchanged despite citing AgentCompass.

Status: open

### ISS-010 (serious, methods) — raised v1

No human IAA on the 24-subcategory taxonomy. LLM consistency ≠ human IAA.

Status: partial

---

## New concerns introduced in this revision

### ISS-024 (moderate, claims) — CA inconsistency
§9.3 and Conclusion report CA = 0.489; Table 8 shows CA = 0.545. Conclusion says "below 0.5" — factually wrong. Flagged by all three reviewers.

### ISS-025 (serious, ethics) — GPT-5 cost as $0.00
GPT-5 cost reported as $0.000 via subscription. Not reproducible for other researchers.

### ISS-026 (serious, methods) — GPT-5 Codex CLI uncontrolled
18,718 tokens/trajectory vs 1,799. The access mechanism and token budget are materially different.

### ISS-027 (serious, methods) — κ=0.320 presented as validation
The paper's own threshold was 0.70. κ=0.320 refutes rather than validates the protocol.

### ISS-028 (serious, methods) — Toolathlon data correction inadequately disclosed
79.2%→0.0% DR change buried in a figure caption. A result-inverting correction requires explicit disclosure.

### ISS-029 (serious, statistics) — Impossible CI in Table 6
Braintrust retail CI [57.6, 81.8] with point estimate 91.7%. CI upper bound below point estimate is mathematically impossible.

### ISS-030 (minor, writing) — §8 headcount error
"6 systems" should be "7 systems."

### ISS-031 (serious, claims) — Toolathlon FPR=46.4% unanalyzed
Claude Sonnet 4's highest FPR across all domains receives no analysis or discussion.

---

## Author engagement assessment

The authors engaged with the review in good faith — they executed work that was previously "planned" (the IAA study, QDR reporting, CA bootstrapping), they compressed the paper significantly, they added two missing citations, and they removed the "Planned Extensions" section. These are substantive changes, not cosmetic ones. However, the engagement has a selective quality: the abstract claim that was easiest to fix (two sentences) was not fixed, the page limit violation was halved but not resolved, and the Conclusion section appears to have been incompletely updated after numbers changed. More seriously, the revision introduced four new data integrity issues, including one statistically impossible result (Table 6 Braintrust CI) and one significant data correction disclosed only in a caption — suggesting that the QA process over the revision itself was insufficient. Authors who engage seriously with reviewers typically produce cleaner revisions.

---

## Required changes (for acceptance at a future submission)

1. **Ground-truth validation must meet or justify exceeding the stated threshold.** Execute IAA on real-domain trajectories. Either achieve κ ≥ 0.70 or revise the threshold with rigorous justification (PABAK correction).
2. **Structurally address the circularity problem.** Judge-holdout architecture, cross-model sensitivity analysis, or quantitative analysis of whether QDR=0% for non-Claude systems is robust to changing the judging model.
3. **Re-evaluate GPT-5 under controlled API conditions.** Matched token budgets via standard API, or remove GPT-5 from comparative tables.
4. **Correct Table 6 Braintrust CI.** The interval is mathematically impossible as reported.
5. **Reconcile CA = 0.489 vs CA = 0.545.** Correct all instances throughout the paper.
6. **Correct the abstract's "no benchmark" claim.** Two-sentence fix.
7. **Disclose the Toolathlon data correction explicitly.** 79.2%→0.0% is a data integrity event, not a caption note.
8. **Analyze Claude Sonnet 4's Toolathlon FPR=46.4%.** This is a headline result that the paper ignores.

---

## Suggested changes (improvements, not required)

1. Human IAA on the four-category taxonomy on a random 50-trajectory sample.
2. Increase real-domain trajectory count or limit all real-domain claims to exploratory status.
3. Add FPR overlay to the detection rate heatmap.
4. Fix §8 headcount ("6 systems" → "7 systems").
5. Provide GPT-5 cost at list API pricing, not subscription pricing.
6. Engage substantively with Trajectory Guard's F1 0.88–0.94 in related work.

---

## Detailed reviews (this round)

### Reviewer 1 — methods lens

See `reviewer-methods.md` for full review.

**Summary**: Borderline reject (was Reject). Confidence 5, Expertise 4. Trajectory: improving. ISS-008 (Toolathlon truncation) addressed. ISS-003, ISS-004 (citations) addressed. ISS-001, ISS-002 (fatal → partial). Four new issues raised: CA inconsistency, GPT-5 cost, §8 headcount, Toolathlon FPR analysis gap.

### Reviewer 2 — domain lens

See `reviewer-domain.md` for full review.

**Summary**: Borderline reject (was Reject). Confidence 4, Expertise 5. Trajectory: improving. ISS-017, ISS-020 addressed. ISS-009 not_addressed (abstract unchanged). Three new issues raised: CA inconsistency, GPT-5/Codex CLI variable, κ=0.320 validation failure.

### Reviewer 3 — generalist lens

See `reviewer-generalist.md` for full review.

**Summary**: Borderline reject (was Strong reject). Confidence 4, Expertise 2. Trajectory: improving. ISS-017, ISS-022, ISS-023 addressed. ISS-009, ISS-021 not_addressed. Three new issues raised: CA inconsistency, Toolathlon correction disclosure, impossible CI.

### Revision diff (for context)

See `diff_from_v1.md` for full semantic diff.

Key changes: GPT-5 added (7 systems), multi-judge consensus executed on synthetic (κ=0.320), QDR reported (20.6%), CA updated (0.545), Trajectory Guard and AgentProp-Bench cited, paper compressed 32→22 pages, circularity disclosed, Toolathlon truncation analyzed, "Planned Extensions" removed.

### Author's changelog

No author changelog provided.

### Round-2 updates

N/A — no rebuttal round conducted.

### Rebuttal

N/A

---

## Final editor's note

This paper improved — measurably and non-trivially. The authors executed the work they said they would execute, cited the papers they had missed, and disclosed the conflicts they had obscured. Those are not nothing. But the revision answered the question "is the paper complete?" without answering the prior question "does the benchmark work?" The kappa of 0.320 against a self-stated threshold of 0.70 is not a confidence interval problem or a prevalence paradox problem; it is a protocol problem, and it is the foundation on which every other result in the paper sits. A benchmark paper at NeurIPS that cannot validate its own labels — and that introduces a mathematically impossible confidence interval in its revision — has not yet found its feet. Reject.
