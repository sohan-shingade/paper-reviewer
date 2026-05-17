# REVIEW — reviewer-methods

## Recommendation
Reject

## Confidence
5

## Expertise
4

## Summary of the paper (in my words)

ATFD proposes a benchmark for evaluating heterogeneous agent-trajectory monitoring tools — spanning naive heuristics, open-weight and proprietary LLM judges, and configured observability platforms — rather than the agents those tools monitor. The paper contributes a 7-category, 24-subcategory failure taxonomy, a 2,577-trajectory multi-domain corpus assembled from six external benchmarks plus 150 hand-crafted synthetic trajectories, and an initial comparative evaluation of 6 systems across 6 domains measured by detection rate, false positive rate, F1, category alignment, cost, and configuration effort. The headline result is that no single system dominates: Claude Sonnet 4 is the only system with non-zero DR across all six domains (composite CA = 0.489), naive heuristics achieve 100% DR / 0% FPR only on the structurally easy SWE-BENCH domain, and rule-driven platforms are bottlenecked by their 4-rule configurations. The paper is forthright about what is incomplete — the multi-judge consensus ground truth has not been executed, the QDR metric lacks evaluated data, and two ablations are listed as future work — but presents these partial results as a publishable benchmark contribution.

The problem is real and the framing is useful. Almost everything else needs substantial work before this belongs in a venue proceedings.

---

## Strengths

1. **The problem framing is genuinely underserved.** Evaluating monitoring tools rather than agents is a distinct contribution. The paper correctly identifies that existing benchmarks measure agent capability while leaving the monitoring layer unevaluated. This is a legitimate gap.

2. **Multi-domain breadth and heterogeneous system coverage are methodologically sound ambitions.** Spanning structural-easy (SWE-BENCH) through long-horizon-hard (Toolathlon) is the right design decision. Evaluating four qualitatively different paradigms (heuristic, open-weight LLM, proprietary LLM, rule platform) on identical inputs is conceptually cleaner than most monitoring-tool comparisons in the literature.

3. **Honesty about incompleteness is unusual and worth acknowledging.** The paper explicitly labels the multi-judge consensus as "planned," QDR evaluation as "in progress," and ablations as "not yet executed." Some papers would bury these facts. This one names them in the contributions list (item 4) and in §9. That intellectual honesty does not excuse submitting an incomplete paper to a proceedings, but it is preferable to concealment.

---

## Weaknesses

**1. The central evaluation is built on unvalidated ground truth. (severity: fatal)**

The paper's core claim — that system X achieves Y% DR on domain Z — is only as reliable as the ground truth against which detection is measured. For all real-trajectory domains (tau-bench retail, airline, telecom; SWE-BENCH; ATBench; Toolathlon), the ground truth is entirely programmatic: tau-bench state comparison, SWE-BENCH test-suite verdicts, ATBench evaluation protocol, Toolathlon `task_status.evaluation` field. These are binary pass/fail signals. No human has verified that these programmatic labels actually correspond to the failure modes in the ATFD taxonomy. The paper concedes this at the end of §7: "The full multi-judge consensus pipeline... has not yet been executed; we plan to report κ ≥ 0.7 as the acceptance threshold."

This creates a fundamental measurement validity problem. When Claude Sonnet 4 achieves 100% DR on tau-bench retail, it means the model flagged trajectories that the tau-bench state comparator also flagged. It does not mean the model correctly identified *why* the trajectory failed, whether its finding maps to any subcategory in the ATFD taxonomy, or whether the programmatic label is even reliable (tau-bench state comparison has known false positives from partial-state matches). The paper attempts to paper over this by restricting claims to binary DR/FPR — but it then also reports category alignment (CA) as a key metric. CA requires category-level ground truth, and the paper explicitly says category-level labels "are not reported in this release because tau-bench provides only binary pass/fail labels." So the CA metric is only computed on the 50-trajectory synthetic subset — where the "ground truth" is the author's own injected failure labels. This is not a minor caveat. It is the load-bearing beam of the evaluation, and it is absent.

**2. The synthetic dataset is author-constructed with no independent validation, creating substantial confirmation bias risk. (severity: fatal)**

The 150 synthetic trajectories are hand-crafted by the same author who designed the taxonomy and wrote the LLM judge prompts. The LLM judge prompt explicitly includes the ATFD taxonomy (Appendix C, Stage 2). The LLM judges are then evaluated on whether they recover the taxonomy categories the author injected into the synthetic data using a prompt that tells them exactly which taxonomy to use. The CA metric — the paper's primary measure of whether systems identify failure *type* correctly — is measured almost exclusively on this circular setup. When Claude Sonnet 4 achieves CA = 0.489 on synthetic data, we are measuring how well a model prompted with taxonomy T recovers labels from trajectories injected by a human using taxonomy T. The possibility that Claude Sonnet 4's superior CA reflects alignment between its training distribution and the author's writing style — rather than genuine category discriminability — is not addressed.

The paper cites ToolFuzz and Agent-SafetyBench as methodological precedents for synthetic injection. Both of those, however, use automated or crowd-sourced injection with independent validation. A single author hand-crafting 150 trajectories in five domains spanning a 24-subcategory taxonomy does not satisfy this bar. Did the authors consider having even one independent annotator verify that injected failures are (a) unambiguous instances of the labeled subcategory and (b) not simultaneously instances of a different subcategory? No such check is described.

**3. Sample sizes are too small to support the claims being made, and the evaluation design is confounded by non-uniform coverage. (severity: serious)**

The paper acknowledges in the contributions list that "results on small subsets should be interpreted as preliminary." It then proceeds to make twelve domain-level claims in §9 and §11 — "Toolathlon is the hardest domain for all systems except Claude Sonnet 4," "ATBench confirms that structural analysis alone appears insufficient," "Claude Sonnet 4 is the only system with non-zero DR across all six domains" — based on cells as small as n=20. At n=20, a Wilson 95% CI for 40% DR is [21.9%, 61.3%]. The paper reports this as "40% DR" without conveying that the entire interesting range (20%–60%) is inside the confidence interval. The CI is technically present in Table 6, but the analysis section treats point estimates as if they were established facts.

More critically, no two systems were evaluated on the same subset for most domains. Claude Sonnet 4 saw n=20 retail trajectories; the naive heuristic saw n=456. Llama 4 Scout saw n=50 retail; Claude Sonnet 4 saw n=20. These are not random samples from the same pool in any documented way. The paper does not state whether the n=20 evaluated by Claude Sonnet 4 on retail is a fixed random sample reproducible by others, a stratified sample, or an arbitrary subset. If the sampling was not stratified by pass/fail proportion, the DR estimates are not comparable across systems even within a domain.

**4. The platform evaluation design is structurally underpowered and the conclusions drawn from it exceed what the design supports. (severity: serious)**

LangSmith and Braintrust are each configured with 4 rules, described as covering "the most tractable failure categories." The paper is at least honest that this measures "the rule-driven evaluation paradigm at a specific effort level, not the platform itself." But it then uses these configurations as the empirical basis for conclusions like "rule-driven platforms are bottlenecked by their authored rules" and "coverage scales with authorship." These conclusions may well be true — but they are not established by comparing a deliberately minimal 4-rule configuration against an LLM judge that was given a 24-subcategory taxonomy in its prompt. The LLM judge has effectively been handed the "answer key" (in the form of the taxonomy); the platform was given 4 of 24 possible rules. Claiming that the 22% vs. 100% DR gap on synthetic data reveals something fundamental about the paradigm — rather than about the depth of rule coverage — is overreach.

The natural control experiment is obvious: configure LangSmith and Braintrust with a comprehensive rule set covering all 7 categories (or at minimum all failure types present in the evaluated domains) and re-measure. The paper lists this as future work (§12 item 1). Without it, the claim that rule-driven platforms "require ongoing engineering investment" proportional to failure mode diversity is an untested hypothesis, not an empirical finding.

**5. The Toolathlon evaluation is prefix-limited in a way that fundamentally confounds the hardness claim. (severity: serious)**

All Toolathlon trajectories are capped at 100 events. Individual runs may contain up to 16,000 messages. The paper acknowledges this: "failures occurring after event 100 may be invisible to all evaluated systems." But the analysis then characterizes Toolathlon as "the hardest domain for all systems" — as if 0% DR reflects the difficulty of the detection task rather than the possibility that most failures in this domain occur after the truncation point. These are not the same thing. A system that would achieve 100% DR on full Toolathlon trajectories would still score 0% on the ATFD evaluation. The paper does not report what fraction of Toolathlon failures occur after event 100. Without that, the claim that "structural pattern matching cannot detect whether a 16,000-message trajectory reached the correct goal" is not the demonstrated explanation for 0% DR — it is one possible explanation, indistinguishable from the truncation confound.

---

## Specific line-referenced comments

- **§1 / Contributions bullet 4 (p.3, "Ground truth"):** "Multi-source LLM-judge consensus for category-level annotation is described as a protocol (§7) but not yet executed; current evaluation uses binary detection metrics." This is not a contribution. Describing a protocol you have not run is not a research contribution — it is a research plan. Listing it as a contribution alongside the taxonomy and corpus inflates the contribution count artificially.

- **§5 / Metrics (p.7):** "Pairwise comparisons will use McNemar's test with continuity correction (McNemar, 1947) once full-scale evaluation is complete; these tests are not reported in the current initial evaluation." So the paper proposes a statistical test and then does not run it. The comparisons in §9 and §11 are entirely visual and narrative. Given that multiple claims hinge on "System A outperforms System B on Domain C," the absence of any inferential statistics — even simple chi-square tests on the available cells — is not a methodological choice, it is an omission.

- **§7 / Ground Truth Validation (pp.9-10), "Agreement metrics":** "The full multi-judge consensus pipeline (GPT-4.1, Claude Sonnet 4, and Llama 4 Scout) has not yet been executed; we plan to report κ ≥ 0.7 as the acceptance threshold following James (2026)." Setting a threshold you plan to meet before you have run the study is methodology backwards. The threshold should be set, the study run, and the result reported.

- **§8 / Llama 3.3 70B (p.10):** "Groq free-tier rate limits made all other domains infeasible within the evaluation window." A system evaluated on only 1 of 6 domains, with n=50, should not appear in the primary results matrix at all. Its inclusion in Table 7 as a row with five n/a cells actively misleads readers about the completeness of the evaluation.

- **§9.3 / Per-Category Analysis (p.12):** "Per-category detection rates are currently available only for the synthetic dataset, where injected failure types are known by construction." This means the CA metric — which the abstract presents as a key finding — is entirely unmeasured on real data. The abstract's emphasis on CA=0.489 strongly implies this is a cross-domain result; it is a 50-trajectory synthetic result.

- **§10 / Planned Extensions (pp.13-14):** Presenting two unexecuted ablation studies as a standalone section is unusual. These are future work items, not current contributions.

- **§11.4 / Domain Calibration (p.16):** "Braintrust achieves 91.7% DR on retail while LangSmith achieves 0% DR, despite using 'identical rules.' This discrepancy reflects a difference in threshold calibration." This is the paper's most interesting empirical finding — that nominally identical rules produce dramatically different results when numeric thresholds are set independently. It deserves much more investigation than a single paragraph. What were the actual threshold values used in each platform?

- **Table 6 footnotes:** ATBench FPR column shows "N/A for systems with 0% DR (no findings emitted)." When a system emits no findings on any trajectory — pass or fail — its FPR is trivially 0%, not undefined.

- **Figure 2 (p.14), "Cost-Performance Frontier":** The x-axis shows "Mean Detection Rate across evaluated domains (%)." Plotting a 1-domain mean (Llama 3.3 70B) alongside 6-domain means on the same axis is misleading.

- **Abstract (p.1):** "Claude Sonnet 4 is the only system with non-zero detection across all six domains (CA=0.489)." The CA metric is parenthetical here and implies it is part of the six-domain result. It is not — it is a synthetic-only result. This is the single most misleading sentence in the paper and it appears in the abstract.

---

## Questions for the authors

1. For the n=20 per-domain subsets evaluated with Claude Sonnet 4, how were those 20 trajectories selected? Were they randomly sampled with a fixed seed? Were they stratified by pass/fail ratio to match the full domain distribution?

2. Did the authors attempt a LangSmith/Braintrust configuration covering all 7 failure categories? If not, on what empirical basis does §11.2 argue that the bottleneck is authorship at scale rather than authorship at 4 rules?

3. What fraction of Toolathlon failures in the full trajectories occur after event 100?

4. Was any independent annotation used to verify that injected failures in synthetic trajectories are unambiguous instances of the labeled subcategory?

5. What were the actual threshold values for the Braintrust vs. LangSmith event-count rules? Were these thresholds chosen before or after seeing performance data on any domain?

6. CA is the headline metric in the abstract. Why is it not reported for any real-trajectory domain?

---

## Consultants invoked (if any)
None.

## NeurIPS Reproducibility Checklist

- **Claims and Contributions: fail** — Abstract's CA=0.489 is a 50-trajectory synthetic result presented without qualification. Ground truth protocol listed as contribution but not executed. No code repository URL in paper.
- **Methods: partial** — Evaluation procedure described clearly enough to approximately replicate. Judge prompts in Appendix C. But: exact random seeds not reported; naive heuristic implementation described in words not code; platform rule logic not provided; threshold values undisclosed.
- **Experiments: fail** — Ablations described but not executed. Multi-judge consensus not executed. QDR not executed. McNemar's tests not run. Per-cell sample sizes preclude inferential claims in several cells.
- **Code and Data: partial** — Paper states benchmark harness is "released as open-source software" and dataset sources cited. No repository URL provided.
- **Ethical Concerns: pass** — No significant concerns. Publicly available trajectory data; standard API access.

## Minor comments / typos

- Page 8: "nebius/SWE-rebench-openhands-trajectori" appears truncated.
- Page 9, Table 2: Telecom domain (456 trajectories) is in corpus but NOT in 6-domain evaluation matrix. Omission should be explicit.
- Page 12, §9.3: Category-level limitation should be stated in §9.1 before Tables 6/7, not buried in §9.3.
- Table 8: CA values on n=50 lack bootstrap CIs.
- ATFD used interchangeably for task, taxonomy, corpus, and harness — disambiguate early.

## Confidential comments to the editor

This paper presents a genuinely important problem and the author demonstrates above-average methodological self-awareness. However, the paper in its current form is an incomplete research project submitted as a completed one. The three most consequential components — multi-judge ground truth validation, QDR evaluation, and ablation studies — are explicitly unfinished. The CA metric, featured in the abstract, is only measured on 50 self-constructed synthetic trajectories. This is not a borderline case. A major revision executing the missing experiments would constitute a substantially different paper that might warrant acceptance. The current submission does not.
