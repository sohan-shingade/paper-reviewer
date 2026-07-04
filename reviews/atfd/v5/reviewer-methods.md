# REVISION REVIEW — reviewer-methods — v5

## Updated recommendation
Major Revision

## Updated confidence
5

## Updated expertise
4

## Trajectory verdict
improving

## Summary

Version 5 represents the most complete response to reviewer concerns this paper has yet produced. Six of the seven open issues from v4 have been substantively addressed: the abstract overclaim (ISS-036) is gone, replaced by accurate IAA metrics; the conditioned-subsample methodology (ISS-038) is now disclosed with justification; the IAA non-independence axes (ISS-037) are disclosed explicitly in §9.8; the McNemar framing inconsistency (ISS-039) is resolved by consistent CLI framing throughout; the IAA sample composition (ISS-040) is disclosed in Appendix E; and the domain difficulty qualification (ISS-041) is added. The page limit concern (ISS-014) is meaningfully resolved — the main body is approximately 9 pages with extensive but clearly marked appendices. The GPT-5 cost disclosure (ISS-025) is also corrected. This is real, substantive progress on every issue from v4 that I raised.

What remains are the structural issues that were never going to be fixed without new data collection: ISS-002 (circularity), ISS-010 (human IAA absent), and ISS-026/ISS-005 (CLI confound). These are disclosed honestly and the paper now argues transparently for what it is — a benchmark paper with a self-consistent evaluation and an LLM-proxy IAA as the best available validity check. That is a defensible position. The new concern I raise — that the category κ improvement from 0.229 to 0.608 is achieved through iterative prompt engineering on a 25-observation subsample, making the improvement a measurement artifact rather than an empirical finding — is the one remaining methodological issue I find substantive enough to flag as new.

## Per-issue verdicts

### ISS-001
- Verdict: partial
- Evidence: §7 (ground truth validation). The paper retains the three-judge LLM consensus (Fleiss' κ=0.320, prevalence-artifact framing, Fleiss' κ=0.557 on conditioned subsample) and the LLM-proxy IAA (binary κ=0.769, outcome κ=0.764, category κ=0.608). §9.8 item 3 explicitly states "human annotation may differ (Thomas et al., 2025)."
- Notes: Partial is correct at this stage. The LLM-proxy IAA with improved category κ=0.608 is the best available proxy short of human annotation, and the paper is appropriately honest about what it is. The category κ=0.608 is on a 25-observation subsample, and the improvement from 0.229 to 0.608 is methodologically concerning (see NEW-1 below), but the partial verdict stands given that the paper is at least no longer making the false claim it made in v4.

### ISS-002
- Verdict: partial
- Evidence: §7 "Circularity disclosure" paragraph. The paper now states: "CA on synthetic data measures prompt-following within a self-consistent system, not external validity. Real-domain CA on τ-bench (0.093 top-level; §9) confirms that synthetic CA (0.545) substantially overstates categorization ability when ground truth is independently derived." This is direct and honest.
- Notes: The structural circularity cannot be resolved by disclosure alone. It remains partial. But the paper's framing of the circularity has improved to the point where I no longer regard it as a fatal flaw — rather, the paper is now clearly labeling what the synthetic CA measures. This is the appropriate treatment given the benchmark's scope.

### ISS-005
- Verdict: partial
- Evidence: §8, vendor CLI paragraph. The paper now consistently frames GPT-5 as "GPT-5 via Codex CLI" and Claude Sonnet 4 as "Claude Code CLI." The abstract states "GPT-5 (via Codex CLI) achieves higher detection rates... but at substantially higher false positive rates." This framing correctly positions the comparison as CLI interface comparison.
- Notes: I upgrade from not_addressed to partial. The token asymmetry is disclosed (Table 5: 28,660 vs. 254–1,864 per trajectory), the CLI framing is consistent, and the paper acknowledges these are "not controlled model comparisons." The comparison is still made throughout the results — which it arguably has to be given the benchmark purpose — but the disclosure is now adequate. I would prefer the comparison not be made at all in the abstract, but that is a judgment call, not a methodological violation.

### ISS-009
- Verdict: partial
- Evidence: Abstract, first paragraph. The abstract now reads "yet existing benchmarks... focus on individual tool types" with no "no benchmark comparatively evaluates" claim. The language is hedged relative to prior versions.
- Notes: AgentCompass is cited in §2 with differentiation. The abstract claim is defensible. I am moving this to partial rather than addressed because the "none comparatively evaluates the heterogeneous monitoring tools" sentence in the abstract still overstates relative to AgentCompass's stated scope, but this is a marginal concern at this point.

### ISS-010
- Verdict: partial
- Evidence: §7, LLM-proxy IAA section. Binary κ=0.769, outcome κ=0.764, category κ=0.608. Three model families. §9.8 item 3 explicitly states human annotation remains future work.
- Notes: Partial is the maximum achievable verdict without human annotation. The paper is transparent about this limitation. The LLM proxy is methodologically imperfect (see NEW-1) but it is an improvement over the prior nothing.

### ISS-014
- Verdict: addressed
- Evidence: The paper is 19 pages total. Main body (§§1–10 plus References) ends at page 10 with references completing at page 11. Appendices A through H occupy pages 11–19. This is a standard NeurIPS structure with a ~9-page body and ~8 pages of appendices.
- Notes: I upgrade from not_addressed to addressed. The removal of the old §10 analysis section and compression of related work brought the main body into range. Whether precisely 8 or 9 pages would depend on font and formatting, but the structure is now consistent with a NeurIPS submission.

### ISS-021
- Verdict: partial
- Evidence: Figure 1 caption now reads "High DR does not imply useful detection — several 100% DR cells correspond to 100% FPR (e.g. rule-driven platforms on SWE-BENCH)." The caption explicitly flags the misleading potential.
- Notes: The figure itself still uses a single-channel color scale where 100% DR is indistinguishable from 100% DR + 100% FPR. An FPR overlay on the cells (dual-encoding) would be stronger, but the caption disclosure is adequate for a benchmarking paper. Maintaining partial.

### ISS-025
- Verdict: addressed
- Evidence: Table 5 footnote: "Estimated at list pricing ($2/$8 per MTok). Actual cost $0 via Codex CLI subscription." GPT-5 cost now shows ~$0.23 in Table 5 with the subscription note clarifying actual experimental cost.
- Notes: This is the correct treatment — list price for readers' planning, subscription qualifier for reproducibility.

### ISS-026
- Verdict: partial
- Evidence: §8 vendor CLI paragraph. Token counts explicitly reported: "Codex CLI wraps GPT-5 in an agentic reasoning loop (18,718 tokens/trajectory on synthetic, 28,130–29,252 on real domains), while Claude Code CLI provides a thinner wrapper (254–1,864 tokens/trajectory). The token asymmetry is part of what the benchmark measures."
- Notes: The paper has explicitly reframed the token asymmetry as a feature of the benchmark design rather than a confound. I find this argumentatively defensible: if the benchmark evaluates deployed tools as deployed, then CLIs-as-deployed is the right measurement unit. The framing is now consistent throughout. Upgrading to partial on the grounds that the structural confound remains but is now adequately disclosed and argued.

### ISS-027
- Verdict: partial
- Evidence: §7 retains κ=0.320 with prevalence paradox framing and PABAK footnote. The paper also now foregrounds the LLM-proxy IAA (κ=0.769/0.764/0.608) rather than the three-judge consensus as the primary IAA signal.
- Notes: The paper has effectively sidestepped this issue by emphasizing the proxy IAA over the three-judge consensus. Fleiss' κ=0.320 remains reported but is no longer the headline IAA metric. That is a defensible editorial choice. Partial maintained.

### ISS-034
- Verdict: partial
- Evidence: Table 5 reports GPT-5 tokens/traj = 28,660 (mean). §8 decomposes this as "18,718 tokens/trajectory on synthetic, 28,130–29,252 on real domains." The v4→v5 diff shows no further change here from v4.
- Notes: The explanation is present. Partial maintained from v4.

## Issues I did NOT comment on in v4 but want to verdict now

### ISS-039 (originally raised by reviewer-domain)
- Verdict: addressed
- Evidence: §9.4 consistently frames comparisons as "Claude Code CLI outperforms Codex CLI." The abstract states "GPT-5 (via Codex CLI) achieves higher detection rates on τ-bench (86–91% vs. Claude's 67–77% via Claude Code CLI)." McNemar framing in §9.4 reads "Claude Code CLI outperforms Codex CLI on retail (χ²=5.50, p=0.019); see §8 for why these comparisons reflect CLI interfaces, not raw model capability." The pointer to §8 for the CLI caveat is present and the framing is consistent.

### ISS-040 (originally raised by reviewer-generalist)
- Verdict: addressed
- Evidence: Appendix E now states: "Sample composition: 20 from τ-bench (10 retail, 10 airline), 15 synthetic, 10 from SWE-BENCH, 5 from Toolathlon. The 15 pass trajectories come from τ-bench and SWE-BENCH (the synthetic subset contains only non-pass trajectories)." The composition mismatch between the IAA sample and the all-failure synthetic evaluation set is now explicitly noted: "readers should interpret category κ as reflecting agreement on a mixed-source, mixed-outcome sample."

### ISS-041 (originally raised by reviewer-generalist)
- Verdict: addressed
- Evidence: §9.2 now explicitly states "This ordering uses DR as the sole difficulty axis" and adds "Incorporating FPR would change the ranking: Toolathlon is second-easiest by DR but exhibits the highest FPR (46% for Claude Sonnet 4), indicating that high detection comes at the cost of precision." The qualification is present and specific.

## New issues raised

### NEW-1
- Summary: Category κ improvement from 0.229 to 0.608 is achieved by iterative prompt refinement on a 25-observation subsample — this measures annotator calibration to the taxonomy designer's intent, not natural category discriminability.
- Detailed: In v4, category κ=0.229 was the reported figure. In v5, category κ=0.608 is reported as the result of adding "structured prompts with few-shot examples and category disambiguation rules" and upgrading the Gemini model from 3.1 Flash Lite to 2.5 Flash. The abstract presents this improvement as confirming "that failure typing is harder than binary detection but achievable with structured annotation." This framing is problematic for two reasons. First, the category κ computation in v5 is on n=25 (the non-pass subset of the 50 IAA trajectories). With 7 categories and n=25 observations, the bootstrap CI on κ=0.608 would be very wide — the paper does not report it. Second, and more fundamentally: prompting three LLMs with the same few-shot examples and disambiguation rules written by the taxonomy's author until they agree is not evidence of natural category discriminability. It is evidence that the author's exemplars can be used to calibrate LLMs to produce consistent outputs. The distinction matters because the same process that produced κ=0.608 would produce similar κ on any well-defined annotation rubric, regardless of whether the underlying categories are empirically meaningful. The claim "achievable with structured prompts" is true but does not validate the taxonomy — it demonstrates that the classification prompt is effective, which is a different thing entirely.
- Severity: moderate
- Category: statistics/claims
- Line refs: §7 (LLM-proxy IAA section), Abstract (final IAA sentence), Appendix E
- Why it's new: In v4, the category κ was 0.229 and was not foregrounded. In v5, it is 0.608 and is explicitly cited in the abstract as evidence about taxonomy discriminability. The claim about what this κ proves is new and overstated.

### NEW-2
- Summary: The "no new experimental data" policy means the improved κ=0.608 comes from running the same models on the same 50 trajectories with different prompts — the changelog explicitly states "No new experimental data collected." If IAA annotation is considered experimental data, then re-annotating with improved prompts is methodologically valid; but if the 50-trajectory sample itself was selected to test the annotation scheme, the selection cannot be re-justified as fresh validation.
- Detailed: The author's changelog states: "No new experimental data collected. All evaluation matrix numbers unchanged. The IAA improvement is from prompt engineering + model upgrade, not new trajectories." The 50-trajectory IAA sample was sampled for the v4 study. In v5 the same 50 trajectories are re-annotated with improved prompts and a stronger model. The question this raises is: were the disambiguation rules and few-shot examples developed using knowledge of where v4's annotators disagreed? If so, this is a form of label leakage — the prompt improvements were informed by the annotations they are now being evaluated against. The paper does not address whether the few-shot examples or disambiguation rules were written before or after examining the v4 disagreement patterns.
- Severity: moderate
- Category: methods
- Line refs: Author changelog (v4→v5), §7 LLM-proxy IAA section, Appendix E
- Why it's new: The re-annotation with improved prompts is itself new to v5; the question of whether prompt development was informed by prior annotation outcomes is specific to this revision and could not have been raised before.

## Strengths added in this revision

The abstract is now accurate and no longer leads with a false taxonomy validation claim. Every disclosure I asked for in v4 is present: conditioned-subsample methodology, non-independence axes, IAA sample composition, FPR qualification on domain difficulty ordering. The CLI framing for McNemar is consistent throughout. The page structure is now NeurIPS-compatible. The GPT-5 cost estimate is now honest. This is the most complete response to a reviewer request list that I have seen from this paper across five versions.

## Weaknesses introduced in this revision

The category κ=0.608 is now a headline claim in the abstract, described as confirming that taxonomy typing "is achievable with structured prompts." The underlying methodological concern — that this κ is on 25 observations with prompts written by the taxonomy designer — is not disclosed in the abstract or §7. The claim is softer than the v4 overclaim but still overstates what κ=0.608 demonstrates. The re-annotation loop (same 50 trajectories, improved prompts derived from knowing where annotators previously disagreed) introduces a potential circularity that is not acknowledged.

## Comments on author engagement

After five versions, the author's engagement pattern has become clear: when given a specific, bounded concern, they address it directly and completely. The complete abstract rewrite, the §9.8 non-independence list, the Appendix E composition table — all of these are examples of precise, responsive revision. The author has not dismissed or minimized any of the v4 concerns. That is credit where it is due.

The structural issues that remain (ISS-002, ISS-010) were always going to require either new data or honest scoping, and the paper has chosen honest scoping. A paper that says "synthetic CA=0.545 measures prompt-following, not external validity; real-domain CA=0.093 provides the independent check" is making a defensible claim, not an overclaim. I can work with that.

My new issues (NEW-1, NEW-2) are not disqualifying — they are concerns about the framing of the κ improvement that the authors should be given a chance to clarify. Specifically: were the few-shot examples and disambiguation rules written before or after examining the v4 disagreement patterns on those same 50 trajectories? If after, the κ estimate should be treated as an in-sample fit measure, not a validation.

## Specific line-referenced comments (new this round)

- Abstract, final IAA sentence: "confirming that failure typing is harder than binary detection but achievable with structured prompts" — this claim is on n=25 category observations with prompts written by the taxonomy designer. Report the n. Add a CI.
- §7, LLM-proxy IAA section: Category κ=0.608 is computed on the non-pass subset of n=25. The paper does not report a CI on this estimate. With 7 categories and n=25, the 95% CI on κ=0.608 would be wide. This should be reported.
- §7, LLM-proxy IAA section: Were the few-shot examples and category disambiguation rules written before or after examining the disagreement patterns from the v4 annotation run? If after, this is effectively supervised prompt tuning on the evaluation set.
- §9.4: The McNemar test uses n=100 paired evaluations. The paper now states this is a CLI interface comparison. Good. But the sample selection for the paired set (which 100 trajectories?) is still not described. This is a reproducibility gap.
- Table 4 (main results): Several cells for LangSmith and Braintrust on Toolathlon are marked with the dagger note "re-evaluation pending." This is unchanged from v4. Five versions in, these cells remain pending.
- Appendix E: The per-annotator outcome distribution table shows Claude Sonnet 4 classified 22 pass / 5 degraded / 21 fail vs. Gemini 2.5 Flash at 17 / 6 / 25. Against a ground truth of 15 pass / 10 degraded / 25 fail in the sample, Claude's 22 pass vs. true 15 pass suggests a systematic toward over-classification as pass. The paper claims "no systematic fail-bias" — but does not check for systematic pass-bias, which this distribution pattern suggests.

## Questions for the authors (new this round)

1. Category κ=0.608 is reported on the non-pass subset of n=25 trajectories. What is the 95% bootstrap CI on this estimate? Given 7 categories and n=25, this CI is expected to be wide.
2. Were the few-shot examples and category disambiguation rules written before or after examining the agreement patterns from the v4 annotation round (where category κ was 0.229)? If the prompt improvements were informed by the prior disagreement patterns, the v5 κ is a within-sample fit measure, not an independent validation.
3. Which 100 trajectories were included in the n=100 paired set for McNemar tests? Were both systems (Claude Code CLI and Codex CLI) evaluated on the same 100 trajectories, or was the pairing inferred post-hoc?
4. Claude Sonnet 4 classifies 22 of 50 IAA trajectories as pass against a ground truth of 15 pass. Gemini 2.5 Flash classifies 17 as pass, also above the 15 ground truth. Does the paper check for systematic over-classification of pass (i.e., under-detection bias) as a complement to the fail-bias analysis?
5. LangSmith and Braintrust Toolathlon cells remain pending after five versions. Is there a timeline for completing these?

## Consultants invoked (this round)
None.

## Confidential comments to the editor

The paper has cleared its primary blockers. The abstract overclaim is gone. The structural disclosures are all present. The page structure is NeurIPS-compatible. What remains are honest limitations that the paper now owns rather than conceals.

My two new issues (NEW-1, NEW-2) are moderate in severity and share a common core: the category κ=0.608 improvement was produced by iterative prompt engineering on the same 50 trajectories, and it is not disclosed whether those prompt improvements were developed using knowledge of the prior disagreement patterns. This is the kind of concern that a single clarifying paragraph in §7 could address. If the authors can demonstrate the prompts were developed without reference to the v4 disagreements, the concern disappears; if they cannot, the κ=0.608 should be reported as an in-sample fit measure rather than a validation.

I am upgrading my recommendation from Reject to Major Revision for the first time in five versions. The trajectory from v1 to v5 has been genuine improvement on every substantive concern. The residual issues are resolvable. But the paper should not be accepted before the κ improvement methodology question is answered — that is the one thing I cannot assess from the text alone, and it is load-bearing for the IAA claim.
