# DECISION — ATFD: Agent Trajectory Failure Detection — A Benchmark for Evaluating Agent Monitoring Tools

**Authors**: Saisohan Shingade (University of California, San Diego)
**Venue**: NeurIPS
**Difficulty level applied**: brutal
**Rebuttal round**: no
**Recommendation**: **Reject**
**Editor confidence**: high
**Decision date**: 2026-05-12

---

## Editor's letter to authors

Dear Author,

Thank you for submitting "ATFD: Agent Trajectory Failure Detection — A Benchmark for Evaluating Agent Monitoring Tools" to NeurIPS. The manuscript was reviewed by three reviewers: a methods specialist (R1, weight 20), a domain expert in agent evaluation and benchmarking (R2, weight 20), and a generalist reviewer (R3, weight 8). Their detailed assessments are appended below. I have read all three reviews carefully. The decision is **Reject**.

This paper addresses a genuine and important gap. The question of how well heterogeneous monitoring tools — heuristic baselines, configured observability platforms, LLM judges — perform on real agent trajectories is underexplored, and the framing of evaluation-target-as-tool rather than evaluation-target-as-agent is a meaningful intellectual move. The multi-domain corpus spanning six sources, the inclusion of cost and configuration effort as first-class metrics, and the finding that no single system dominates all cells of the detection matrix are all legitimate contributions worth building toward.

However, the paper as submitted cannot be accepted, and the reasons are structural, not cosmetic.

All three reviewers independently identified the same fatal flaw: the submission is explicitly incomplete in ways that are not minor gaps but load-bearing absences. The paper's own text acknowledges that the multi-judge ground truth consensus protocol is "described as a protocol but not yet executed." Table 12 contains cells labeled "not yet labeled." The quality-detection rate (QDR) — a metric introduced to evaluate the paper's primary novel category — is reported as "in progress." The ablation studies are described as "planned." The GPT-4.1 evaluation is absent, with the paper citing cost as justification; the reviewer calculation puts this cost at approximately $20, which is not a credible barrier. This is not a paper awaiting polish — it is a paper awaiting execution of its own methodology.

The circularity problem compounds this. The author designed the taxonomy, hand-crafted the 150 synthetic trajectories to cover that taxonomy, wrote the judge prompts calibrated to that taxonomy, and then measured whether LLM judges recover the author's own labels. No independent annotation, no inter-annotator agreement (the analogous MAST benchmark reports κ = 0.88; ATFD reports nothing), no held-out human validation. The finding that "Claude Sonnet 4 achieves detection across all six domains" means exactly as much as the ground truth it is measured against — which is to say, the circularity is the scientific problem, not merely a presentation gap. R2 adds an aggravating wrinkle: Claude Sonnet 4 is simultaneously the evaluation target and the planned ground truth construction judge. This is not a recoverable framing within the same submission.

The platform evaluation is structurally underpowered in a different direction: comparing 4 hand-authored rules against a 24-subcategory taxonomy prompt is not a test of what LangSmith and Braintrust can do; it is a test of whether 4 rules cover 24 categories (they do not, by construction). The result is predetermined.

The related work section omits two directly competitive systems reported after the arxiv date but before submission: Trajectory Guard (arXiv:2601.00516, F1 0.88–0.94 on agent trajectory failure detection) and AgentProp-Bench (arXiv:2604.16706, judge reliability). Both are more closely related to ATFD's core claims than several papers the author does cite. The "no existing benchmark" framing in the introduction requires immediate revision given AgentCompass.

The path forward is clear: execute the ground truth protocol with independent annotators, compute inter-annotator agreement, complete the evaluation matrix, include GPT-4.1, cite and engage the missing competitive work, and restructure the platform evaluation to be a genuine test rather than a foregone conclusion. This is a significant revision, not a polish pass. The underlying idea is worth pursuing. The current submission is not ready.

We encourage resubmission once the methodology has been fully executed and validated.

Sincerely,
The Area Chair

---

## Summary of the paper (for the record)

ATFD proposes a benchmark for evaluating heterogeneous agent monitoring tools — not the agents themselves — on their ability to detect failures in LLM agent trajectories. The paper contributes a 7-category, 24-subcategory failure taxonomy (extending MAST), a multi-domain corpus of 2,577 trajectories drawn from tau-bench, SWE-BENCH, synthetic scenarios, ATBench, Toolathlon, and AgentRx, and an initial comparative evaluation of six systems (naive heuristic, two open-weight LLM judges, Claude Sonnet 4, LangSmith, Braintrust) across six domains measured on detection rate, false positive rate, F1, cost, and configuration effort. Key reported findings are that (a) no single system dominates all cells of the evaluation matrix, (b) configured platforms are bottlenecked by their authored rules, and (c) LLM judges detect semantic failures that heuristics miss. The ground truth protocol for category-level annotation, however, is described but not executed; the quality detection rate metric is reported as in progress; and several ablations are stated as planned.

---

## Summary of strengths

Consolidated across reviewers, in order of significance:

1. **Problem framing is genuinely novel and useful.** Evaluating monitoring tools rather than agents addresses a gap that existing benchmarks do not. The distinction between structural and semantic failure detection is well-motivated. (Cited by R1, R2, R3.)
2. **Multi-domain breadth is methodologically sound.** Six distinct trajectory sources spanning customer service, coding, safety, and long-horizon tool use provide realistic coverage. (Cited by R1, R2.)
3. **Cost and configuration effort as first-class metrics.** Including these practical dimensions separates ATFD from purely academic benchmarks and addresses a real practitioner concern. (Cited by R2, R3.)
4. **Configuration equivalence finding.** The observation that LangSmith equals Braintrust given identical rules is a concrete, reproducible finding with direct practitioner implications. (Cited by R1, R3.)
5. **Author transparency about limitations.** The paper explicitly acknowledges incomplete components rather than obscuring them. (Noted by all three reviewers.)

---

## Summary of weaknesses

Consolidated, with severity:

1. **Explicitly incomplete submission — ground truth protocol unexecuted, QDR metric in progress, ablations planned, Table 12 unlabeled cells.** *(Fatal — cited by R1, R2, R3.)*
2. **Synthetic dataset circularity — author designed taxonomy, constructed trajectories, wrote judge prompts, evaluated own labels.** No independent annotation, no inter-rater agreement. *(Fatal — cited by R1, R2; serious per R3.)*
3. **Missing key competitive citations.** Trajectory Guard (arXiv:2601.00516), AgentProp-Bench (arXiv:2604.16706). "No existing benchmark" framing conflicts with AgentCompass. *(Serious — cited by R2, confirmed by background research.)*
4. **Platform evaluation is a foregone conclusion.** 4 rules vs 24-subcategory taxonomy prompt. *(Serious — cited by R1, R2, R3.)*
5. **GPT-4.1 absent; cost justification not credible.** Claude Sonnet 4 is both evaluated system and planned ground truth judge. *(Serious — cited by R2, R3.)*
6. **Sample sizes too small for claimed conclusions.** n=20 cells with 58-point CIs. *(Serious — cited by R1, R2, R3.)*
7. **Toolathlon truncation confounds hardness claim.** *(Moderate — raised by R1.)*
8. **FPR definition inconsistency in Table 6.** *(Moderate — raised by R1.)*
9. **Page limit exceedance.** ~20 pages vs NeurIPS 8-page limit. *(Moderate — raised by R3.)*

---

## Per-reviewer summary

| Reviewer | Persona | Recommendation | Confidence | Expertise | Weight |
|----------|---------|----------------|------------|-----------|--------|
| R1 | methods | Reject | 5 | 4 | 20 |
| R2 | domain | Reject | 4 | 5 | 20 |
| R3 | generalist | Strong reject | 4 | 2 | 8 |

Weighted recommendation: Reject (40 weighted points), Strong reject (8 weighted points). Total weight: 48. Evidence is unambiguous in direction.

---

## Cross-cutting issues

Three independent reviewers arrived at rejection by three partially distinct routes, but the convergence reflects a single underlying structural problem that each named from their own vantage point.

The core problem is that ATFD is a benchmark paper that has not yet run its own benchmark as designed. A benchmark paper's fundamental claim is that it provides a reliable measurement instrument. That claim requires validated ground truth. The paper describes a multi-judge consensus protocol for category-level labels, acknowledges the protocol has not been executed, and then proceeds to report category-level findings from Claude Sonnet 4 as if the validation were already in place. R1 frames this as a methods failure (unvalidated labels). R2 frames it as a completeness failure (half-finished submission). R3 frames it as a transparency problem (the paper announces its own incompleteness). All three framings are correct and mutually reinforcing.

The circularity and the incompleteness are related but distinct. The circularity would remain even if the protocol were executed — because the synthetic trajectories are authored by the same researcher who designed the taxonomy. Running multi-judge consensus on author-constructed data against author-written rubrics would produce a validated measure of internal consistency, not external validity. The real-trajectory subsets (tau-bench, SWE-BENCH, ATBench) are where external validity lives, and those are where the binary detection evaluation is most defensible. The paper would benefit enormously from separating these two epistemic claims cleanly.

The missing citations are not merely a formality. Trajectory Guard reports F1 0.88–0.94 on a directly analogous task. If this performance holds under ATFD's evaluation protocol, it is a more important baseline than any of the six systems the paper evaluates.

The platform evaluation design issue: comparing 4 hand-authored rules against a 24-subcategory taxonomy prompt can only produce one result. The interesting question — what is the ceiling performance of expert-configured platforms? — is left unasked and unanswered.

---

## Reviewer conflicts (if any)

No genuine conflicts on direction. Minor disagreements on severity:

**R3 vs. R1/R2 on magnitude.** R3 recommends Strong reject; R1 and R2 recommend Reject. Given R3's lower domain expertise (weight 8 vs. 20 each), the editorial resolution follows R1 and R2: Reject. The paper has a real idea; it is not misconceived — it is not executed. Strong reject is for misconceived work; Reject is for incomplete work worth revising.

**R2 vs. R1/R3 on missing citations.** R2 flags citations as Serious; R1/R3 note them as less central. R2 has highest domain expertise (5) — editorial resolution follows R2.

**R1 on Toolathlon truncation.** Raised only by R1 but methodologically well-argued (weight 20). Included as moderate concern.

---

## Rebuttal assessment

No rebuttal round was conducted.

---

## Required changes (for acceptance at a future submission)

1. **Execute the multi-judge ground truth protocol.** Report inter-annotator agreement (Fleiss' κ) with bootstrap confidence intervals.
2. **Remove or quarantine all incomplete components.** Table 12 unlabeled cells, "in progress" metrics, and "planned" ablations must be completed or removed.
3. **Include GPT-4.1 in the evaluation.** The cost barrier is not credible at ~$20.
4. **Separate epistemic claims for synthetic vs. real trajectories.** Synthetic validates rubric clarity; real trajectories validate ecological validity.
5. **Cite and engage Trajectory Guard and AgentProp-Bench.**
6. **Redesign the platform evaluation.** Expert-configured rules that genuinely test platform capability.
7. **Address the Claude Sonnet 4 circularity.** Use different model family for ground truth construction than for evaluation, or explicitly quantify the bias.
8. **Report cell-level confidence intervals throughout.** Run McNemar's tests for pairwise comparisons.
9. **Correct the FPR definition** for cross-system comparability.
10. **Conform to the NeurIPS 8-page limit.**

---

## Suggested changes (improvements, not required)

1. Power analysis or sample size justification for n=20 design decisions.
2. Investigate Toolathlon truncation effect: run detection with and without truncation on held-out subset.
3. The configuration equivalence finding (LangSmith = Braintrust) could stand alone as a focused short paper with rigorous experimental design.
4. Simulation study of oracle ensembles to bound coverage ceiling and motivate the ensemble research direction.
5. Engage more directly with AgentCompass in the introduction.

---

## Detailed reviews

### Reviewer 1 — methods lens

See `reviewer-methods.md` for full review.

**Summary**: Reject (Confidence 5, Expertise 4). Fatal: unvalidated ground truth, synthetic circularity. Serious: small n, platform foregone conclusion, Toolathlon truncation. Reproducibility: Claims FAIL, Methods PARTIAL, Experiments FAIL, Code/Data PARTIAL, Ethics PASS.

### Reviewer 2 — domain lens

See `reviewer-domain.md` for full review.

**Summary**: Reject (Confidence 4, Expertise 5). Fatal: incomplete submission. Serious: taxonomy lacks κ, Trajectory Guard uncited, AgentProp-Bench uncited, GPT-4.1 absent, Claude Sonnet 4 circularity. Moderate: platform design, small n. Six consultant invocations confirming citation status.

### Reviewer 3 — generalist lens

See `reviewer-generalist.md` for full review.

**Summary**: Strong reject (Confidence 4, Expertise 2). Fatal: explicitly incomplete submission. Serious: synthetic circularity, "no benchmark" overclaim. Moderate: complementarity overdetermined, LangSmith/Braintrust control failure, small n. Minor: page limit.

### Background research (for editor context)

Field survey identified the subfield as LLM agent evaluation / meta-evaluation of monitoring tooling. Key findings:

- **Missing citations**: Trajectory Guard (arXiv:2601.00516, F1 0.88–0.94, Jan 2026), AgentProp-Bench (arXiv:2604.16706, judge reliability, Apr 2026), ReliabilityBench (arXiv:2601.06112, adjacent).
- **Novelty conflicts**: AgentCompass claims "first evaluation framework for post-deployment monitoring." Pathak et al. claims "first systematic study of anomaly detection in Multi-Agentic AI systems."
- **Taxonomy context**: MAST (Cemri et al., NeurIPS 2025) has κ = 0.88 on 14 categories / 1,600+ traces. ATFD's 24-subcategory taxonomy with no reported κ does not meet this bar.
- **ATFD's defensible novelty**: first benchmark to evaluate heterogeneous monitoring tools (heuristics + platforms + LLM judges) on the same corpus. This is a real distinction. But the claim must be scoped against AgentCompass and Pathak et al.

### Consultant invocations (across the review)

R2 invoked citation-checker six times:
1. Trajectory Guard (arXiv:2601.00516) — exists, Jan 2026, F1 0.88–0.94. NOT cited.
2. AgentProp-Bench (arXiv:2604.16706) — exists, Apr 2026, κ = 0.049 vs 0.432. NOT cited.
3. Pathak et al. (arXiv:2511.04032) — cited correctly, characterized accurately.
4. MAST (Cemri et al.) — cited, κ = 0.88 confirmed. Gap against ATFD's absent κ confirmed.
5. AgentCompass (arXiv:2509.14647) — cited, differentiation fair but "no benchmark" claim requires scoping.
6. ReliabilityBench (arXiv:2601.06112) — NOT cited, omission less critical.

No statistics-consultant or visuals-consultant invoked.

### Round-2 updates (if rebuttal occurred)

N/A

### Rebuttal (if applicable)

N/A

---

## Final editor's note

ATFD has a real idea and a real problem. Evaluating monitoring tools rather than agents, measuring cost and configuration as first-class metrics, and assembling a multi-domain corpus are all the right moves. But this paper cannot be accepted in its current state: the ground truth protocol is self-described as unexecuted, the primary novel metric is in progress, the synthetic validation is circular, two directly competitive systems go uncited, and the platform evaluation is designed to produce the answer it reports. Rejection is not a verdict on the research program — it is a verdict on the submission. Come back when the experiment has actually been run.
