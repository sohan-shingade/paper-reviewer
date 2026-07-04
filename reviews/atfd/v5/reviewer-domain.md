# REVISION REVIEW — reviewer-domain — v5

## Updated recommendation
Reject

## Updated confidence
4

## Updated expertise
5

## Trajectory verdict
improving

## Summary

v5 represents the most disciplined revision in this cycle. The primary blocker from v4 — the abstract's "validates taxonomy reproducibility" overclaim (ISS-036) — is genuinely removed. The abstract now reports all three κ values (binary 0.769, outcome 0.764, category 0.608) accurately and without overclaim. The McNemar framing inconsistency (ISS-039) is resolved with consistent CLI qualification throughout. The IAA non-independence limitation (ISS-037) is disclosed. The conditioned-subsample methodology for Fleiss' κ=0.557 is disclosed (ISS-038). The page count has dropped from 22 to 19, and the main body is approximately 9 pages — finally approaching a NeurIPS-compatible structure, though still not there. The IAA category κ improvement from 0.229 to 0.608 is the most significant empirical claim of this revision. I will scrutinize it below, because jumping from "poor" to "moderate" in one revision via prompt engineering and model upgrade is exactly the kind of result that demands skepticism. My conclusion: the improvement is real, but the evaluation design properties that make it less than fully credible are now adequately disclosed. This paper is, for the first time, one serious revision away from acceptance — but it is not there yet. Two issues remain genuinely open that prevent acceptance: ISS-010 (no human IAA after five versions) and ISS-037/ISS-038 (the IAA's structural non-independence, now disclosed but not resolved). The κ=0.608 figure, while improved, is on a subsample of n=25 non-pass trajectories. That denominator is buried in Appendix E and should be in the main text alongside the κ figure.

---

## Per-issue verdicts

### ISS-001
- Verdict: partial
- Evidence: §7. The IAA proxy study now reports binary κ=0.769, outcome κ=0.764, category κ=0.608. This is a material improvement over v4's category κ=0.229. The multi-judge consensus on synthetic data yields Fleiss' κ=0.557 (conditioned subsample), disclosed. Real-domain category-level annotation remains "future work" per the Limitations section (§9.8 item 3).
- Notes: The structural problem has not changed: category-level ground truth exists only on synthetic data the author designed. The LLM-proxy IAA on 50 trajectories is better than nothing and is now honestly framed. Partial remains the right verdict. The paper is transparent about why category-level real-domain annotation is hard (programmatic ground truth captures only state/action/communication); I credit that honesty.

### ISS-002
- Verdict: partial
- Evidence: §7 "Circularity disclosure" paragraph retained and precise. The disclosure is now one of the stronger elements of the paper: "CA on synthetic data measures prompt-following within a self-consistent system, not external validity." Real-domain CA=0.093 is cited as independent validation with explicit acknowledgment that it substantially overstates. The structural circularity has not changed, but its disclosure is now exemplary.
- Notes: This issue cannot be "addressed" without independent annotation. It can only be "partially addressed" via honest disclosure, which v5 achieves.

### ISS-003
- Verdict: partial
- Evidence: §2 Related Work retains Trajectory Guard with the non-comparability framing ("not comparable to ATFD's DR due to different tasks and system types"). The engagement is still at the level of differentiating rather than comparing. The 14 references removed in compression did not include this one, which is correct.
- Notes: My concern here is narrower than it was in v1. The differentiation is stated; the authors' framing that Trajectory Guard addresses a different task (anomaly detection on sequences, not failure taxonomy assignment) is defensible. Remaining at partial because the competitive positioning could be stronger, but this is not a blocker.

### ISS-004
- Verdict: partial
- Evidence: §2 now reads "AgentProp-Bench (Gurram, 2026) evaluates judge reliability (κ=0.432, higher than ATFD's 0.320 but in the same poor-to-fair range)." The phrasing "in the same poor-to-fair range" is technically defensible — but the framing is strained. κ=0.432 sits in the "moderate" band (0.41-0.60) on Landis-Koch, not the "fair" band. ATFD's κ=0.320 is in the "fair" band (0.21-0.40). Calling them the "same range" is not accurate.
- Notes: This is a minor calibration error that the compressed Related Work introduced or retained. The authors should either say "both fall below κ=0.61 substantial agreement" or just report the numbers without a comparative adjective that misapplies the Landis-Koch scale. Not a blocker but should be corrected.

### ISS-005
- Verdict: partial
- Evidence: §8 explicitly frames the token asymmetry as a deliberate design choice measuring real deployment interfaces. The CLI interface framing is now consistent throughout (see ISS-039). Table 5 correctly footnotes GPT-5 cost as estimated at ~$0.23/trajectory at list pricing, with "$0 actual cost via Codex CLI subscription" — this is better than prior versions. The fundamental confound remains, but it is now honestly framed as what the benchmark measures.
- Notes: The argument "token asymmetry is part of what the benchmark measures" is intellectually defensible for a deployment-interface benchmark. I am not escalating this issue.

### ISS-006
- Verdict: partial
- Evidence: §9.7 retains the honest framing: "Testing 4 rules against 24 subcategories makes this gap predominantly predetermined: 4 rules cover ~4 subcategories by construction. The contribution is quantifying the specific magnitude." This is the right framing. No change from v4.
- Notes: The issue is adequately disclosed. It is not resolved structurally, but the paper no longer presents the coverage gap as a surprising empirical discovery.

### ISS-007
- Verdict: partial
- Evidence: Table 4. The most critical cells (Claude, GPT-5, Llama 4 Scout) are at n=100 for retail and airline. ATBench remains at n=200. Several cells remain small. The §9.8 limitation (item 1) explicitly acknowledges that scaling from n=20 to n=100 on retail reduced Claude's DR from 100% to 77%, confirming small-n estimation noise. This is a good disclosure. Some cells remain at n=50 (synthetic for Naive Heuristic and platforms).
- Notes: The scaling disclosure is honest and actually damaging to the paper's prior claims about DR — acknowledging this in the limitations is more credible than burying it.

### ISS-009
- Verdict: partial
- Evidence: Abstract now reads "None comparatively evaluates the heterogeneous monitoring tools" — this is significantly more precise than prior versions and does not make a blanket "no benchmark" claim. The differentiation is now accurate relative to AgentCompass, which focuses on LLM-based analysis. The overclaim from v4 is gone.
- Notes: This is close to addressed. The remaining concern is that the positioning still does not engage with AgentCompass at the system-type level in the abstract body — but the current wording is defensible. Upgrade from prior partial, but maintaining partial pending confirmation the body text is consistent.

### ISS-010
- Verdict: not_addressed
- Evidence: §7, §9.8 item 3, §9.8 item 8. The LLM-proxy IAA study now achieves category κ=0.608 on n=25 non-pass trajectories. This is improved but it is not human IAA. The paper correctly discloses this in §9.8 item 8: "A human IAA study with external annotators remains future work." After five versions, there is still no human IAA on the 24-subcategory taxonomy.
- Notes: I want to be precise about what κ=0.608 does and does not establish. It establishes that three different LLMs, given structured prompts with few-shot examples and disambiguation rules, agree on failure category at moderate levels. This is useful. It does not establish that human annotators — the people who would actually use this taxonomy — would agree at κ=0.608. The taxonomy has 24 subcategories including fine-grained distinctions (e.g., `communication.wrong_response` vs `communication.missing_info` vs `communication.hallucination`) that may map poorly to human intuitions. MAST achieved κ=0.88 with human annotators on 14 categories. After five revision cycles, ATFD has still not tested whether humans can reliably apply its taxonomy. This remains a serious gap.

### ISS-014
- Verdict: partial
- Evidence: The paper is 19 pages. The main body (§1–§10 plus References) runs through page 10. Appendices (A–H) occupy pages 11–19. The main body is approximately 9 pages, which approaches NeurIPS's 8-page limit meaningfully for the first time. This is genuine progress. NeurIPS allows 9 pages with references included; 9 pages of body before references is still over limit, but the gap is now small rather than enormous.
- Notes: Upgrade from not_addressed to partial. The compression is real. A final formatting pass with proper NeurIPS style would likely bring this to compliance. No longer a structural barrier to submission.

### ISS-025
- Verdict: partial
- Evidence: Table 5 footnote: "§Estimated at list API pricing ($2/$8 per MTok). Actual cost $0 via Codex CLI subscription." The primary cost column shows $0.000 for GPT-5. The estimated real cost (~$0.23/trajectory) is now in the footnote. This is better than v4 but the primary column still misleads readers who do not read footnotes.
- Notes: The right fix is to show ~$0.23 as the primary value with a footnote explaining the subscription access. Showing $0 as primary with the real cost in a footnote inverts the appropriate disclosure hierarchy. Minor issue at this point; it should not block acceptance.

### ISS-026
- Verdict: partial
- Evidence: §8 provides the explicit per-domain token breakdown (18,718 on synthetic, 28,130-29,252 on real domains). The framing as deliberate design choice is stated. §9.8 item 6 lists this as a disclosed limitation: "Codex CLI uses 10-15× more tokens/trajectory than Claude Code CLI."
- Notes: The confound is adequately disclosed. The "deliberate design choice" framing is defensible. Remaining at partial because the comparison between GPT-5 and Claude results still appears in Table 4 and Figure 1 without inline caveats, relying on the reader to carry §8's qualification into their interpretation of every data cell.

### ISS-027
- Verdict: partial
- Evidence: §7 includes the PABAK footnote with the self-critical statement: "does not rescue the protocol: when 97% of cases are unanimous, the benchmark is not meaningfully testing binary discrimination." The conditioned-subsample disclosure is now in the main text of §7. No change from v4.

### ISS-031
- Verdict: partial
- Evidence: §9.6 (Analysis) provides the FPR breakdown: communication.hallucination 37%, action.missing_action 21%, action.wrong_args 16%. The analysis of 19 false-positive Toolathlon trajectories is present. Still no ablation linking specific trajectory features to the specific false positive pattern.
- Notes: Adequate for a limitations-level acknowledgment. Not addressed at the ablation level.

### ISS-034
- Verdict: partial
- Evidence: §8 per-domain token breakdown (18,718 synthetic, 28,130-29,252 real) explains the mean increase. The domain-dependent variation (longer real-domain trajectories requiring more agentic scaffolding in Codex CLI) is plausible.

### ISS-036 (PRIMARY BLOCKER FROM v4)
- Verdict: addressed
- Evidence: Abstract, v5. The phrase "validates taxonomy reproducibility" is completely removed. The abstract now reads: "A 3-model LLM-proxy annotation study achieves κ = 0.769 (substantial) on binary failure detection and κ = 0.764 (substantial) on outcome classification, with category-level agreement at κ = 0.608 (moderate), confirming that failure typing is harder than binary detection but achievable with structured prompts." This is accurate. The three κ values are reported in their proper relationship. The word "validates" does not appear in connection with any single κ figure. This is the most important change in v5 and it is done correctly.
- Notes: I want to flag one secondary concern that does not rise to the level of a new issue but warrants a question: the category κ=0.608 is reported in the abstract without the n=25 denominator. Readers will not know this is computed on 25 trajectories, not 50. Appendix E discloses this (non-pass subset, n=25), but the abstract gives no indication. This should at minimum read "κ=0.608 (moderate, n=25 non-pass trajectories)." I will not re-open ISS-036 for this, but I am flagging it as a question below.

### ISS-037
- Verdict: partial
- Evidence: §9.8 item 8 explicitly lists all three non-independence axes: "(a) Claude Sonnet 4 serves as both an IAA annotator and an evaluated detection system; (b) the 50-trajectory sample includes 15 synthetic trajectories designed by the paper's author using the same taxonomy being validated; and (c) the taxonomy was designed by the same author." The disclosure is complete and precise. The limitation is characterized as making the IAA "a cross-model consistency check rather than a fully independent validation."
- Notes: This is disclosure, not resolution. The non-independence is real and remains. Partial is the right verdict: the paper is now honest about what the IAA proves and what it does not. I am not holding the paper to a standard it cannot meet without running a fundamentally different study. But I note for the editor: this is a genuine limitation of the paper's evidentiary base that will remain regardless of further revision. The field will have to decide whether LLM-proxy IAA with this non-independence profile is adequate evidence for taxonomy validation.

### ISS-038
- Verdict: partial
- Evidence: §7, "Conditioned-subsample note" paragraph. The disclosure is explicit: "this κ is computed on a subsample that excludes 6 trajectories (of 150) where judges disagreed on binary outcome—i.e., the cases of maximum disagreement are removed before computing category agreement. The full-sample κ across all 150 trajectories would be lower." The justification is given: "category assignment is undefined for trajectories a judge labels 'pass.'"
- Notes: The disclosure is honest and includes the self-critical statement that the full-sample κ would be lower. The justification is technically sound: you cannot assign a failure category to a trajectory a judge labels as passing. Partial rather than addressed because the paper does not report what the full-sample κ actually is, only that it "would be lower." Given that 6 out of 150 cases were excluded (4%), the impact is likely small — but "likely small" is not the same as reported.

### ISS-039
- Verdict: addressed
- Evidence: Abstract: "GPT-5 (via Codex CLI) achieves higher detection rates on τ-bench (86-91% vs. Claude's 67-77% via Claude Code CLI)." §9.4: "Claude Code CLI outperforms Codex CLI on retail (χ²=5.50, p=0.019)." The CLI qualification is now consistent throughout. This was a significant framing inconsistency in v4 and v5 resolves it cleanly.

### ISS-040
- Verdict: addressed
- Evidence: Appendix E, "LLM-Proxy IAA" section: "Sample composition: 20 from τ-bench (10 retail, 10 airline), 15 synthetic, 10 from SWE-BENCH, 5 from Toolathlon." Outcome distribution: "25 fail, 15 pass, 10 degraded." The sample composition is fully disclosed, including the note that "the synthetic subset contains only non-pass trajectories" creating a compositional difference with the main evaluation.

### ISS-041
- Verdict: addressed
- Evidence: §9.2: "This ordering uses DR as the sole difficulty axis. Incorporating FPR would change the ranking: Toolathlon is second-easiest by DR but exhibits the highest FPR (46% for Claude Sonnet 4)." §9.6 "Domain difficulty spectrum (DR-based)" header explicitly signals the DR-only basis. The qualification is appropriate and consistently applied.

---

## New issues raised

### NEW-1
- Summary: Category κ=0.608 is reported in the abstract without disclosure that it is computed on n=25 trajectories, not n=50.
- Detailed: Appendix E states clearly that category κ=0.608 is computed on the "non-pass subset, n=25" — because category assignment is undefined for pass trajectories, and the IAA sample includes 15 pass trajectories, leaving only 35 non-pass trajectories for category evaluation, of which 10 degraded + 25 fail = 35. The per-annotator outcome table shows each annotator labeled roughly 21-25 as fail, 5-6 as degraded, 17-22 as pass. The abstract and §7 report this κ without the n=25 qualifier, giving the false impression that it characterizes the full 50-trajectory sample. A κ on n=25 with 24 categories and 3 annotators has very wide confidence intervals. None are reported for this κ figure.
- Severity: moderate
- Category: claims/statistics
- Line refs: Abstract (κ=0.608 citation), §7 (proxy IAA paragraph), Appendix E (IAA table)
- Why it's new: The n=25 subsetting for category κ is new information disclosed in v5's Appendix E. In v4, the IAA study reported category κ=0.229 on the full (undisclosed) sample; in v5, the improvement to 0.608 is made possible by (a) better prompts/model and (b) restricting to non-pass trajectories. The n=25 denominator was not previously available for scrutiny.

### NEW-2
- Summary: The κ=0.608 improvement from 0.229 is achieved partly by reducing the evaluation sample from a larger set to n=25 non-pass trajectories — the paper does not report what category κ would have been on the same n=25 non-pass subset under v4's weaker prompts, making the per-factor attribution impossible.
- Detailed: The authors report that category κ improved from 0.229 (v4) to 0.608 (v5) due to two changes: (1) structured prompts with few-shot examples and category disambiguation rules, and (2) Gemini upgrade from 3.1 Flash Lite to 2.5 Flash. However, v4's κ=0.229 was presumably computed on a different subsample than v5's n=25 non-pass subset (because v4 did not disclose its subsample composition). This means the apparent jump of +0.379 points in category κ conflates: (a) the effect of better prompts, (b) the effect of the model upgrade, and (c) potentially a shift in sample composition (from some set in v4 to the specific n=25 non-pass subset in v5). Without knowing v4's subsample composition, the improvement is unattributable. The paper presents it as prompt engineering and model upgrade; it may partly reflect sample restriction.
- Severity: moderate
- Category: methods/reproducibility
- Line refs: §7 (IAA discussion), Appendix E, Author's Changelog
- Why it's new: The v5 revision explicitly claims the improvement is due to "structured prompts, few-shot examples, and category disambiguation rules" plus the Gemini upgrade. This causal attribution claim is new in v5. The confound with sample composition restriction is only visible now that Appendix E discloses the n=25 non-pass subsetting, which was not disclosed in v4.

---

## Strengths added in this revision

ISS-036 is resolved cleanly and correctly — this was the primary blocker, and the authors handled it properly. The abstract is now the most accurate it has been across all five versions: every major claim has its qualifier, every κ figure is reported in context, and the CLI framing is applied consistently. The page compression is real: the paper is now structured like a workshop paper that could be formatted for NeurIPS. The §9.8 non-independence disclosure (ISS-037) is precise and self-critical in a way that will read as credibility rather than weakness to experienced readers. The conditioned-subsample disclosure (ISS-038) includes the honest acknowledgment that the true κ would be lower. The McNemar CLI qualification (ISS-039) is now applied everywhere it needs to be. The author's changelog is complete and accurate. For the first time, the paper's abstract matches its actual results.

---

## Weaknesses introduced in this revision

The compressed Related Work, while necessary for page compliance, has lost some texture. The comparative claim about AgentProp-Bench κ=0.432 being "in the same poor-to-fair range" as ATFD's κ=0.320 is not accurate on the Landis-Koch scale — 0.432 is in the "moderate" band, not the "fair" band. This is a minor calibration error but it is the kind of thing that signals hasty compression. The other weakness is the one I raise as NEW-1: the category κ=0.608 figure travels through the abstract and §7 without the n=25 denominator, which is material given that 25 trajectories across 24 categories is a very sparse evaluation of category-level agreement. Readers who do not check Appendix E will not know this.

---

## Comments on author engagement

This is the strongest revision in the cycle. The author engaged specifically with each flagged issue, the changelog maps correctly to the issues, and — most importantly — the fixes are substantive rather than cosmetic. The abstract rewrite required genuine judgment: the author had to find language that accurately represents binary κ=0.769, outcome κ=0.764, and category κ=0.608 in a way that is informative without overclaiming. The result is accurate. The CLI qualification throughout (ISS-039) required touching multiple sections consistently. The non-independence disclosure in §9.8 item 8 is more detailed than I asked for. The one pattern that persists across all five versions: the author tends to bury the most important qualifiers in appendices. The n=25 denominator for category κ belongs in §7, not just in Appendix E. The ~$0.23 GPT-5 cost belongs in the primary cost column, not in a footnote. These are not evasion — the information is disclosed — but they reflect a persistent instinct to report the headline number prominently and the qualifier quietly.

---

## Specific line-referenced comments (new this round)

- Abstract, κ=0.608: Should read "κ=0.608 (moderate, non-pass subset, n=25)" — the denominator is material information for interpreting this figure.
- §7, proxy IAA paragraph: "binary κ = 0.769 (substantial), outcome κ = 0.764 (substantial), category κ = 0.608 (moderate)" — add "(n=25 non-pass trajectories)" after the category κ figure; readers will otherwise assume it characterizes all 50.
- §2 Related Work, AgentProp-Bench: "in the same poor-to-fair range" should be corrected. κ=0.432 is in Landis-Koch's "moderate" band (0.41-0.60); κ=0.320 is in the "fair" band (0.21-0.40). These are adjacent bands, not the same band. The phrase "both reflecting limited agreement below the 0.61 substantial threshold" would be accurate.
- Table 5, GPT-5 cost: Consider showing ~$0.23 as primary with subscription $0 as footnote, rather than the current inversion.
- §7, category κ improvement: Add one sentence attributing the improvement to the two specific changes (prompt engineering, model upgrade) and acknowledging that sample composition (non-pass restriction) may also contribute.

---

## Questions for the authors (new this round)

1. The category κ=0.608 in Appendix E is labeled "Category (non-pass subset, n=25)." Can you confirm this is 25 trajectories, and if so, can you report a confidence interval on this κ estimate? At n=25 with 24 categories and 3 annotators, the sampling variance on κ is substantial.
2. What was the category κ on the v4 IAA sample's non-pass subset specifically — i.e., holding sample composition constant, what is the improvement from prompt engineering and model upgrade alone?
3. In Table 2, the synthetic set has 0 pass trajectories. In Appendix E, the IAA sample has 15 pass trajectories. This means the 15 pass trajectories that allow binary κ to be computed — and whose exclusion defines the n=25 non-pass subset for category κ — come from τ-bench and SWE-BENCH, not from the synthetic evaluation set. Is this correct? If so, the binary κ=0.769 is computed on a sample that is compositionally different from the main synthetic evaluation in a way that makes the binary result less directly relevant to the benchmark's primary evaluation context.

---

## Consultants invoked (this round)

- citation-checker (implicit) — Landis-Koch scale interpretation for κ=0.432 vs 0.320: confirmed that 0.432 falls in the "moderate" band (0.41-0.60) and 0.320 falls in the "fair" band (0.21-0.40) on the Landis-Koch (1977) scale. The paper's claim that they are "in the same poor-to-fair range" is not accurate on this scale.

---

## Confidential comments to the editor

v5 is the first version of this paper I would describe as close to acceptance. The primary blocker is resolved. The disclosed limitations are honest and reasonably complete. If I were writing a meta-review I would say: one more revision, addressing NEW-1 (n=25 denominator for category κ in abstract and §7) and the ISS-037/ISS-038 disclosure completeness (specifically, reporting the full-sample category κ and a CI on the n=25 figure), would put this paper in accept territory for a workshop venue. For a main-track NeurIPS submission, ISS-010 remains serious — the field has human IAA as a standard, and after five versions the only human IAA is "future work." The paper's argument that LLM-proxy IAA is an adequate substitute is made more credible by κ=0.608, but it is not yet the consensus view. I recommend reject with an explicit note that the path to accept is short and specific: (1) add n=25 denominator to abstract and §7 for category κ, (2) report a CI on that estimate, (3) correct the AgentProp-Bench Landis-Koch characterization, and (4) either run or acknowledge more concretely the human IAA gap relative to MAST's κ=0.88 standard. None of these require new experiments except possibly item 4. The trajectory is clearly improving and the author has demonstrated the ability to engage with specific technical concerns.
