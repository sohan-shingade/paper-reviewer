# REVIEW — reviewer-domain

## Recommendation
Reject

## Confidence
4

## Expertise
5

## Summary of the paper (in my words)

ATFD proposes a benchmark for evaluating heterogeneous monitoring tools — heuristics, configured observability platforms, and LLM judges — on their ability to detect failures in LLM agent trajectories. The paper contributes a 7-category, 24-subcategory failure taxonomy (extending MAST with a quality degradation category), a 2,577-trajectory multi-domain corpus assembled from existing benchmarks plus 150 hand-crafted synthetic trajectories, and an initial evaluation of 6 systems across 6 domains. The central empirical finding is complementarity: heuristics catch structural failures in coding trajectories, LLM judges catch semantic failures, no single system dominates. A secondary finding is that rule-driven platforms (LangSmith, Braintrust) perform identically when given identical rules, suggesting the bottleneck is rule coverage, not platform capability. The paper is explicitly preliminary — the multi-judge consensus ground-truth pipeline is not yet executed, GPT-4.1 is not yet evaluated, QDR on real domains is not yet computed, and ablation studies are planned but not run.

## Strengths

1. The problem framing is genuinely useful. Evaluating deployed monitoring tools rather than training new detectors is a real gap, and this paper identifies it clearly. Practitioners choosing between LangSmith, Braintrust, and an LLM judge actually want exactly this kind of head-to-head table.

2. The multi-domain construction (six domains spanning structural-easy to semantic-hard) is methodologically sound and the domain difficulty spectrum finding — that benchmarking on any single domain gives a misleading picture — is the most directly useful result in the paper.

3. The cost-and-configuration-effort framing as first-class metrics is sensible and underused in this literature. The finding that LangSmith and Braintrust produce identical DR when given identical rules is clean, well-reasoned, and falsifiable.

## Weaknesses

**1. This is a half-finished paper submitted as a finished one. (severity: fatal)**

The abstract describes ATFD as a benchmark with a multi-judge consensus ground-truth protocol. Page 9 admits: "The full multi-judge consensus pipeline (GPT-4.1, Claude Sonnet 4, and Llama 4 Scout) has not yet been executed; we plan to report κ ≥ 0.7 as the acceptance threshold." The confusion matrix for the three-tier outcome model (Table 12) contains the phrase "not yet labeled" in the degraded row — in a submitted paper. The QDR metric, described in Section 5 as a core contribution, is not reported for any real domain. The taxonomy validation section says inter-annotator agreement is "measured via Fleiss' κ" but no κ is reported for the ATFD taxonomy itself. GPT-4.1, listed in Table 4 as a planned evaluation, is excluded from all results tables.

What is submitted is closer to a workshop paper or technical report describing infrastructure and preliminary results than a benchmark paper ready for NeurIPS review. A benchmark paper's central contribution is the benchmark. A benchmark without validated ground truth and with the main evaluation metric (QDR) uncomputed is an incomplete benchmark.

**2. The taxonomy's primary novelty claim (the quality category) is not empirically validated. (severity: serious)**

The authors claim the quality category is ATFD's primary extension beyond MAST. MAST was validated with κ = 0.88 on 1,600+ traces. ATFD's taxonomy validation consists of verifying that every failure in three existing sources maps to at least one subcategory — this is existence coverage, not inter-rater agreement. The paper explicitly defers actual κ measurement to future work. This creates a circular problem: the taxonomy is the first contribution, the benchmark is built on top of it, and the benchmark's ground truth is validated against programmatic verdicts that do not exercise the quality category at all (since τ-bench state comparison cannot detect quality degradation). The taxonomy's most novel part is validated only on 34 hand-crafted synthetic trajectories with injected failures — trajectories the authors themselves constructed to cover all subcategories.

**3. Trajectory Guard (arXiv:2601.00516) is not cited despite being directly competitive. (severity: serious)**

Trajectory Guard (Liu et al., January 2026) is a Siamese Recurrent Autoencoder achieving F1 of 0.88–0.94 and 32ms latency on agent trajectory anomaly detection. It is a deployed detection system for agent trajectories evaluated on real-world logs. This is not adjacent work — it is a direct competitor to the evaluated detection paradigms. Its omission is not defensible for a benchmark paper whose central contribution is comparing systems that do this task.

**4. AgentProp-Bench (arXiv:2604.16706) is not cited despite directly undermining a key ATFD finding. (severity: serious)**

AgentProp-Bench, published April 2026, directly measures the reliability of substring-based vs. LLM-judge-based evaluation on agent trajectories, finding κ = 0.049 for substring-matching vs. κ = 0.432 for a three-LLM ensemble. This is directly relevant to ATFD's comparison of monitoring tool types and to the ground-truth validity discussion in Section 7.

**5. The evaluation of Claude Sonnet 4 without GPT-4.1 is a meaningful bias. (severity: serious)**

Claude Sonnet 4 is an Anthropic product. The paper finds it is "the only system with non-zero DR across all six domains" and declares it the dominant result. GPT-4.1 is acknowledged in Table 4 as a planned evaluation but excluded from all results due to API cost. Running GPT-4.1 on the same subsets evaluated for Claude Sonnet 4 (390 total trajectories) would cost under $20 at comparable context lengths. The omission of the direct competitor to the paper's best-performing system for reasons of cost is not credible at this cost level. Additionally, Claude Sonnet 4 is simultaneously the evaluated system and a planned ground-truth judge — a circularity that requires explicit acknowledgment.

**6. The platform evaluation is structured to produce a foregone conclusion. (severity: moderate)**

Testing LangSmith and Braintrust with 4 hand-authored rules and then concluding that "rule-driven platforms are bottlenecked by their authored rules" is a finding whose conclusion was guaranteed by the experimental design. A fair evaluation requires expert-authored rules matched to the evaluation domain.

**7. Small sample sizes in critical cells make several headline findings statistically fragile. (severity: moderate)**

Claude Sonnet 4 on airline: n=20, Wilson CI [14.7, 72.6] for 40% DR — a 58-point interval spanning "terrible" to "good." The paper correctly reports CIs but makes comparative claims that require stable point estimates.

**8. The synthetic trajectory construction methodology creates a leakage problem for LLM judge evaluation. (severity: moderate)**

The 150 synthetic trajectories are hand-crafted with injected failures. The LLM judges achieve 100% DR on synthetic data. The judge prompts (Appendix C) instruct the LLM to use the ATFD taxonomy. An LLM judge that knows the taxonomy and encounters a trajectory designed to exhibit that taxonomy's categories has an unfair advantage over natural trajectories.

## Specific line-referenced comments

- Section 3, "Taxonomy validation": "Every failure in these sources maps to at least one subcategory; no source contained failures requiring a new top-level category." This is a coverage test, not a validation. MAST's κ = 0.88 is the right standard; ATFD provides no equivalent.

- Section 4, "Ground truth": "Multi-source LLM-judge consensus for category-level annotation is described as a protocol (§7) but not yet executed." This should disqualify the paper from the venue in its current form.

- Section 7, "Agreement metrics": "The full multi-judge consensus pipeline... has not yet been executed; we plan to report κ ≥ 0.7 as the acceptance threshold." Aspirational inter-rater agreement is not demonstrated inter-rater agreement.

- Section 8, "Claude Sonnet 4 Judge": "Claude Sonnet 4 was accessed via the Anthropic API." No disclosure of institutional relationship with Anthropic or API support.

- Section 8, "Planned systems": "GPT-4.1 Judge — requires paid OpenAI API access." At ~$0.027/trajectory for 390 trajectories, comparable GPT-4.1 cost is approximately $10–15.

- Section 9.1 / Table 6: Retail (Claude Sonnet 4): n=20, Wilson CI [34.2, 100] for 100% DR. The lower CI bound is 34.2%.

- Section 11.2: "This proves that the detection gap is a property of the rules, not the platform." The subsection title implies discovery of a platform property. The finding is about a specific configuration choice.

- Section 11.5: The naive heuristic achieves 100% DR / 0% FPR on SWE-BENCH — the best result in the entire matrix, from a zero-cost system. The paper does not adequately discuss implications for structurally simple deployment contexts.

- Table 12, Appendix B: Contains "not yet labeled" in the degraded row. This is the state of the paper's central novel contribution at submission time.

## Questions for the authors

1. Given that quality degradation is the paper's primary taxonomic novelty, how are the 34 "degraded" synthetic trajectories characterized? Gold labels from single annotator with no agreement check?

2. What is the explicit criterion by which Trajectory Guard is excluded from the evaluation scope while LangSmith and Braintrust are included?

3. Claude Sonnet 4 is both evaluated system and planned ground-truth judge. How will the authors address this circularity?

4. What result would the authors predict if LangSmith were configured with 24 rules by a domain expert over 4 hours? Does the "configuration effort gap" claim hold at that effort level?

5. Category alignment scores are universally low (CA = 0.318–0.489). Given that the judge prompt explicitly includes the taxonomy, what is the hypothesis for why even frontier models cannot reliably identify the correct subcategory?

## Consultants invoked (if any)

- Citation-checker: Verified Trajectory Guard (arXiv:2601.00516) exists, published January 2026, F1 0.88–0.94. NOT cited in ATFD.
- Citation-checker: Verified AgentProp-Bench (arXiv:2604.16706) exists, published April 2026, κ = 0.049 vs 0.432 for judge types. NOT cited in ATFD.
- Citation-checker: Verified Pathak et al. (arXiv:2511.04032) cited correctly and characterized accurately.
- Citation-checker: Verified MAST (Cemri et al., NeurIPS 2025) — κ = 0.88, 1,600+ traces. ATFD cites this; the comparison against ATFD's absent κ is the substantive gap.
- Citation-checker: Verified AgentCompass (arXiv:2509.14647) — ATFD cites this as Anonymous (2025) and correctly differentiates. Characterization appears fair.
- Citation-checker: Verified ReliabilityBench (arXiv:2601.06112) — NOT cited. Omission less critical than Trajectory Guard and AgentProp-Bench.

## NeurIPS Reproducibility Checklist

- **Claims and Contributions: partial** — Paper claims validated taxonomy but inter-annotator agreement is aspirational. Claims multi-judge consensus but protocol not executed. Quality degradation tier described but not populated for real domains.
- **Methods: partial** — Task definition, metrics, and system configurations described with reasonable clarity. Two-stage judge prompt in Appendix C. But synthetic trajectory construction underspecified: no template examples beyond Appendix A, no description of who authored the 150 trajectories.
- **Experiments: partial** — Results tables include Wilson CIs. Sample sizes disclosed. But missing GPT-4.1, blocked Llama 3.3 70B across five domains, and unexecuted QDR mean large portions of evaluation matrix are missing.
- **Code and Data: pass** — Corpus described as released open-source, HuggingFace identifiers cited for source datasets.
- **Ethical Concerns: partial** — Lacks disclosure for use of Anthropic API as both evaluated system and planned ground-truth judge. Potential conflict not disclosed.

## Minor comments / typos

- Page 2, footnote 1: "Fortune, July 2025" cited for Replit incident but no URL or author provided.
- Page 7: "nebius/SWE-rebench-openhands-trajectori" appears truncated.
- Page 9: "we plan to report κ ≥ 0.7" presupposes outcome; should say "target."
- Page 12: "Claude Sonnet 4 is the only system with non-zero detection across all six domains (CA = 0.489)" — CA is measured on synthetic only. This conflation appears in abstract as well.
- Table 7: "~100" notation inconsistent with "100" in other cells.
- Page 16: Scare quotes around "identical rules" acknowledge rules were not actually identical (different thresholds). Should be explicit rather than using framing that requires walking back.

## Confidential comments to the editor

The paper evaluates Claude Sonnet 4 as its top-performing system, excludes GPT-4.1 citing cost constraints inconsistent with the actual evaluation scale, and plans to use Claude Sonnet 4 as one of three ground-truth judges. The author is at UC San Diego with no disclosed relationship to Anthropic. I am not asserting misconduct, but the combination warrants attention. I would ask the authors to disclose any API credits, grants, or other support received from Anthropic or OpenAI, and to address the circularity of using Claude Sonnet 4 as both evaluated system and ground-truth judge.

This reviewer's recommendation of Reject is not a comment on the long-term value of the work. It is a comment on what has been submitted to a venue with high standards for empirical completeness. A revised version with executed ground-truth annotation (κ reported), GPT-4.1 included, QDR computed on at least some real domains, and the platform evaluation reframed honestly would be a substantially stronger paper.
