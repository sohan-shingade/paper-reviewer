# REVISION DECISION — ATFD: Agent Trajectory Failure Detection — v5

**Authors**: Saisohan Shingade (University of California, San Diego)
**Venue**: NeurIPS
**Difficulty level applied**: brutal
**Previous version**: v4
**Previous recommendation**: Reject
**Current recommendation**: **Major Revision**
**Trajectory**: improving
**Editor confidence**: medium
**Decision date**: 2026-05-20

---

## Editor's letter to authors

Dear Authors,

Thank you for submitting v5 of "ATFD: Agent Trajectory Failure Detection." Your revision was evaluated by the same three reviewers who have tracked this paper across all prior rounds. This round produced the first split recommendation in this paper's review history: R1 (methods, weight 20) and R3 (generalist, weight 8) upgraded to Major Revision; R2 (domain, weight 20) maintained Reject. After weighing the evidence, the convergence of concerns, and the trajectory of the paper, this letter issues a **Major Revision** recommendation. This is the first time this paper has not received a Reject in five rounds of review. It is not, however, an invitation to relax.

The most important fact about v5 is that ISS-036 — the primary blocker from v4, and the single most damaging concern across the entire review history — has been addressed. All three reviewers agree on this point, and R2 calls it "the most important change in v5, done correctly." The abstract no longer claims to validate taxonomy reproducibility from a mismatched κ. Four of the other five v4 open issues have also been addressed or moved to partial: ISS-039 (McNemar framing) is addressed per all three reviewers; ISS-040 (IAA sample composition) and ISS-041 (domain difficulty ordering) are addressed per the two reviewers who raised them; and ISS-037 (IAA non-independence) and ISS-038 (conditioned-subsample κ) remain partial, with disclosure now present but structural concerns unresolved.

What holds back a conditional acceptance or outright accept recommendation is a new set of concerns, raised by all three reviewers independently, that cluster around the same underlying question: the plausibility and interpretability of the IAA category κ improvement from 0.229 to 0.608. Reviewers describe this jump as "implausibly large without ablation" (R3), as measuring calibration of the prompting system rather than discriminability of the taxonomy (R1), and as unattributable across three confounded variables — prompt engineering, model upgrade, and sample composition change (R2). All three reach different framings, but they converge on the same evidentiary gap: the κ=0.608 result is currently a black box. No ablation separates the three contributing factors. No confidence interval bounds the estimate given n=25. The result, as presented, cannot be interpreted.

A secondary concern, raised by R2 and worth your attention, is that the paper describes AgentProp-Bench's κ=0.432 as "same poor-to-fair range" as ATFD's results, but κ=0.432 falls in Landis-Koch's "moderate" band — not "poor-to-fair." This is a factual Landis-Koch mischaracterization that should be corrected.

ISS-010 remains open after five versions. Human IAA has never been reported. R1 partially credits the LLM-proxy IAA work; R2 and R3 do not. The editor treats this as a permanent limitation of the paper at this stage of development — not a blocker for Major Revision, but a limitation that must be disclosed prominently rather than argued away.

The paper's page count (22 → 19) represents genuine compression. R1 calls ISS-014 addressed; R2 and R3 call it partial. The editor resolves this as partial: the paper is meaningfully shorter, but it remains over the NeurIPS 9-page body limit. A final submission would need to be formatted properly. This is not a research-quality concern; it is a practical one.

Based on this revision, our decision is **Major Revision**. This is a conditional upgrade from Reject. The path to acceptance is short, but it requires substantive treatment of the new κ=0.608 concerns — not a one-sentence disclosure, but a genuine methodological accounting. The required changes listed below are specific and achievable.

Sincerely,
The Editor

---

## State of the paper

v5 is the best version of ATFD to date by a meaningful margin, and is the first version two of three reviewers find close to acceptable. The abstract is now honest in its core claims. The IAA study exists, is partially disclosed, and produces a promising κ=0.608 result that requires better methodological explanation. The paper's persistent tension — genuine empirical work undermined by claims that outrun the evidence — has narrowed substantially: the body is well-calibrated, the abstract is now honest on the taxonomy reproducibility question, and the outstanding concerns are all tractable. The paper needs to explain its IAA improvement, correctly characterize the Landis-Koch scale, and continue compressing toward the page limit. It is closer to acceptance than rejection.

---

## Issue closure summary

| Status | v4 | v5 | Δ |
|--------|----|----|---|
| Open | 7 | 4 | -3 |
| Partial | 19 | 19 | 0 |
| Addressed | 14 | 20 | +6 |
| Deferred | 0 | 0 | 0 |
| Won't fix | 0 | 0 | 0 |
| Disputed | 1 | 1 | 0 |
| **Total** | **41** | **44** | **(new issues raised: 3)** |

Key movements this round:

- ISS-036 (serious, claims): **Addressed** — unanimous across all three reviewers. Primary blocker cleared.
- ISS-039 (moderate, claims): **Addressed** — all three reviewers agree CLI framing is now consistent throughout.
- ISS-040 (moderate, methods): **Addressed** — R2 and R3 (the raising reviewers) both confirm Appendix E discloses composition adequately.
- ISS-041 (moderate, claims): **Addressed** — R1, R2, R3 agree DR-based qualification now present.
- ISS-021 (moderate, clarity): **Addressed** — R3 confirms FPR overlay present.
- ISS-025 (serious, ethics): **Addressed** — R1 confirms GPT-5 cost disclosure adequate.
- ISS-037 (serious, methods): Moves from open to **partial** — §9.8 item 8 discloses non-independence; structural problem persists.
- ISS-038 (serious, statistics): Moves from open to **partial** — conditioned-subsample note present; full-sample κ not reported.
- ISS-005 (serious, methods): R1 upgrades to partial (up from not_addressed). Editor confirms partial.
- ISS-010 (serious, methods): R1 partial; R2 and R3 not_addressed. Worst-case consolidation: **open** (no change).
- ISS-014 (moderate, writing): R1 addressed; R2 and R3 partial. Editor resolves as **partial** (genuine compression; still over limit).

New issues raised:

- ISS-042 (moderate, statistics/claims): κ=0.608 on n=25 without CI; improvement unattributable across three confounded factors (prompt engineering, model upgrade, sample composition). All three reviewers raised independently from different angles. PRIMARY CONCERN for v6.
- ISS-043 (moderate, claims): AgentProp-Bench κ=0.432 described as "same poor-to-fair range" but κ=0.432 is Landis-Koch "moderate" not "fair." One-line fix.
- ISS-044 (minor, claims): QDR=20.6% in abstract without synthetic-only qualifier.

---

## Per-axis trajectory

| Axis | v4 state | v5 state | Direction |
|------|----------|----------|-----------|
| Methods (core) | LLM-proxy IAA exists; non-independence and conditioning concerns open | IAA disclosed more fully; κ=0.608 improvement unattributed; n=25 subsample | ↑ (disclosure improved; new attribution question) |
| Novelty / positioning | Body improved; abstract introduced overclaim (ISS-036) | Abstract overclaim resolved; Landis-Koch characterization inaccurate | ↑ (net positive) |
| Statistics | McNemar framing inconsistent; conditioned κ not disclosed | McNemar consistent; conditioning disclosed; κ CI absent; attribution confounded | ↑ (framing resolved; attribution gap new) |
| Reproducibility | Token disparity disclosed; two-bug account coherent | GPT-5 cost disclosed; conditioned subsample disclosed; sample composition disclosed | ↑ |
| Writing / clarity | §10 eliminated; FPR overlay; still over page limit | 22 → 19 pages; references compressed; still over NeurIPS limit | ↑ (modest) |
| Claims calibration | Body well-calibrated; abstract over-claimed on taxonomy | Abstract honest on taxonomy; Landis-Koch scale mischaracterized | ↑ (net improvement; isolated new error) |

---

## Per-reviewer recommendation deltas

| Reviewer | v4 rec | v5 rec | Confidence | Expertise | Weight | Note |
|----------|--------|--------|------------|-----------|--------|------|
| R1 (methods) | Reject | Major Revision | 5 | 4 | 20 | First upgrade in 5 versions. Driven by ISS-036 resolution and ISS-025 closure. New concerns about κ attribution. |
| R2 (domain) | Reject | Reject | 4 | 5 | 20 | Unchanged. ISS-036 resolved but κ attribution confound and Landis-Koch mischaracterization maintain Reject. ISS-010 not addressed. |
| R3 (generalist) | Reject | Major Revision | 4 | 2 | 8 | First upgrade. ISS-036, ISS-039 resolved. Credibility liability: κ jump without ablation. |

Weighted tally: Major Revision (R1+R3) = weight 28; Reject (R2) = weight 20. Weighted lean is Major Revision. The editor concurs, with the caveats below. R2's Reject position is not frivolous — it rests on the κ attribution gap and ISS-010 — and the gap between Major Revision and Reject is narrow here. The trajectory and the specific nature of the outstanding concerns (tractable; no new experiments needed) tilt toward Major Revision.

The editor notes that R2, despite maintaining Reject, now explicitly describes the paper as "the first version I would describe as close to acceptance." That is not a Reject signal in the ordinary sense; it is a reviewer who applies a high threshold and finds the remaining issues sufficient to maintain that threshold. I do not override R2's recommendation lightly. I override it because the issues R2 cites are addressable in revision and because the weighted evidence from R1 and R3 supports Major Revision.

---

## Outstanding concerns

### ISS-042 (moderate, statistics/claims) — raised v5 [PRIMARY CONCERN]
The κ improvement from 0.229 (v4) to 0.608 (v5) is confounded across three simultaneous changes: structured prompt redesign, Gemini model upgrade, and sample composition change (the n=25 subsample was not the same as the v4 n=50 sample). No ablation separates these effects. The n=25 denominator is not disclosed in the abstract or §7 where the κ=0.608 result is presented. Without a confidence interval and without attribution, the result cannot be interpreted as evidence of anything in particular.

Status: open
Notes: This is the primary remaining concern for acceptance. Options include: (a) report a confidence interval for κ=0.608 at n=25, acknowledge the three-factor attribution problem explicitly, and frame the result as "improved calibration of the annotation protocol" rather than "validated taxonomy discriminability"; (b) run a single ablation (re-annotate with old prompts + new model) to isolate prompt effect; option (a) is achievable without new experiments.

### ISS-010 (serious, methods) — raised v1
Human IAA has never been reported for the 24-subcategory taxonomy across five versions. LLM-proxy IAA exists and has improved; it does not substitute for human annotation agreement in the methodological sense.

Status: open
Notes: After five versions, this is a permanent limitation of the paper at this stage, not a fixable item in the near term. The required treatment is prominent disclosure.

### ISS-037 (serious, methods) — raised v4
IAA non-independence: Claude Sonnet 4 is both annotator and evaluated system; trajectories designed by same author; 50-trajectory sample likely synthetic.

Status: partial
Notes: §9.8 item 8 discloses all three axes. Structural concern persists. Should be elevated to a named limitation paragraph.

### ISS-038 (serious, statistics) — raised v4
Fleiss' κ=0.557 computed on conditioned subsample; full-sample κ not reported. n=25 κ=0.608 lacks CI.

Status: partial
Notes: Conditioned-subsample note present. Full-sample κ still unreported.

### ISS-043 (moderate, claims) — raised v5
AgentProp-Bench κ=0.432 described as "same poor-to-fair range" — incorrect on Landis-Koch scale.

Status: open
Notes: One-line fix.

### ISS-044 (minor, claims) — raised v5
QDR=20.6% in abstract without synthetic-only qualifier.

Status: open
Notes: One-phrase fix.

---

## New concerns introduced in this revision

### ISS-042 (moderate, statistics/claims)
Cross-cutting concern: R1, R2, and R3 all raise the κ=0.608 improvement as insufficiently explained. The n=25 denominator is absent from the abstract. No CI given. Three-factor confound undisclosed.

### ISS-043 (moderate, claims)
Landis-Koch mischaracterization: AgentProp-Bench κ=0.432 described as "poor-to-fair" range; κ=0.432 is "moderate" on the Landis-Koch scale.

### ISS-044 (minor, claims)
QDR=20.6% in abstract without synthetic-only qualifier.

---

## Author engagement assessment

The authors engaged more seriously in v5 than in any prior round — and that is saying something given that v4 was itself the most engaged revision to date. The required changes from v4 are addressed point by point: the abstract overclaim is gone, the CLI framing is consistent, the IAA sample composition is disclosed, the conditioned-subsample methodology is noted, and the domain difficulty ordering is qualified. The author's changelog is specific, accurate, and tracks exactly against the v4 required changes list. This is the behavior of an author who read and acted on the review rather than performing responsiveness.

The one persistent failure mode is that abstract-level claims remain slightly ahead of the evidence. In v4 it was the taxonomy reproducibility overclaim. In v5 it is the κ=0.608 result reported at n=25 without a CI or attribution context. The underlying tendency — foregrounding the most favorable framing without the necessary qualifications — shows up consistently. The fix is not to bury results; it is to bracket them accurately. κ=0.608 at n=25 with three confounded factors is a genuinely positive development that can be reported honestly, with caveats, and still be impressive.

---

## Required changes (for acceptance)

1. **Report n=25 for κ=0.608 in the abstract and §7, and provide a confidence interval.** At n=25, the standard error of a κ estimate is substantial. Readers cannot interpret the result without the denominator and uncertainty range. (Resolves ISS-042 in part.)

2. **Acknowledge the three-factor attribution confound for the κ improvement.** The improvement from 0.229 to 0.608 involved simultaneous changes to prompts, model, and sample. The paper must either (a) isolate factors via ablation, or (b) explicitly acknowledge that the improvement cannot be attributed to any single factor and frame the result accordingly. No new data collection is required for option (b). (Resolves ISS-042 in part.)

3. **Report full-sample κ alongside conditioned-subsample κ**, or provide a principled justification for why the conditioned subsample is the correct estimand. (Advances ISS-038.)

4. **Elevate ISS-037 to a named limitation.** The current §9.8 disclosure is a bullet point. The non-independence deserves a named paragraph with honest language about what it implies. (Advances ISS-037.)

5. **Correct the Landis-Koch characterization of AgentProp-Bench.** κ=0.432 is "moderate," not "poor-to-fair." (Resolves ISS-043.)

6. **Add ISS-010 as a named limitation.** Human IAA has never been reported. This should be named explicitly, with the distinction between LLM-proxy IAA and human IAA stated clearly. (Closes the disclosure gap for ISS-010.)

---

## Suggested changes (improvements, not required)

1. Consider a single-factor ablation on the κ improvement: re-annotate a held-out subset with the original prompts and new model to isolate the prompt-engineering contribution.
2. Add a sentence to the abstract qualifying QDR=20.6% as synthetic-only. (Resolves ISS-044.)
3. Address ISS-014 with a realistic assessment of what moves to appendix for a real NeurIPS submission.
4. Add a paragraph explicitly naming the circularity (ISS-001/ISS-002) and explaining what external validation would look like.
5. Check whether Claude Sonnet 4 shows systematic pass-over-classification bias (22 pass vs 15 ground truth in the IAA sample).

---

## Detailed reviews (this round)

### Reviewer 1 — methods lens
See `reviewer-methods.md` for full review.

**Summary**: Major Revision (upgraded from Reject — first time in five versions). Confidence 5, Expertise 4. Trajectory: improving. ISS-036 addressed, ISS-014 addressed, ISS-025 addressed, ISS-039 addressed, ISS-040 addressed, ISS-041 addressed. Two new moderate issues: κ=0.608 on n=25 without CI measures calibration not discriminability (ISS-042), potential label leakage from iterative prompt development (ISS-042). Assessment: "I am upgrading my recommendation from Reject to Major Revision for the first time in five versions."

### Reviewer 2 — domain lens
See `reviewer-domain.md` for full review.

**Summary**: Reject (unchanged). Confidence 4, Expertise 5. Trajectory: improving. ISS-036 addressed ("done correctly"), ISS-039 addressed, ISS-040 addressed, ISS-041 addressed. ISS-014 partial. Two new moderate issues: n=25 denominator absent from abstract/§7 (ISS-042), κ improvement unattributable across confounded factors (ISS-042). Landis-Koch mischaracterization flagged (ISS-043). Assessment: "v5 is the first version of this paper I would describe as close to acceptance."

### Reviewer 3 — generalist lens
See `reviewer-generalist.md` for full review.

**Summary**: Major Revision (upgraded from Reject — first time). Confidence 4, Expertise 2. Trajectory: improving. ISS-036 addressed, ISS-039 addressed, ISS-021 addressed. Two new issues: κ jump without ablation is greatest credibility liability (ISS-042, serious), QDR=20.6% without synthetic qualifier (ISS-044, moderate). Assessment: "The paper has earned a major revision recommendation."

### Revision diff (for context)
See `diff_from_v4.md` for full semantic diff.

Key changes: Abstract completely rewritten (overclaim removed, accurate κ reporting, CLI framing). IAA category κ improved 0.229→0.608 via structured prompts and Gemini model upgrade. §7 rewritten with conditioned-subsample disclosure. Non-independence disclosed in §9.8. McNemar reframed as CLI comparison. IAA sample composition disclosed in Appendix E. Domain difficulty qualified as DR-based. Page count 22→19.

### Author's changelog
Provided and accurate. Seven bullet points tracking ISS-036 through ISS-041 plus the IAA upgrade. The changelog demonstrates genuine, point-by-point engagement with v4 review.

### Round-2 updates
N/A — no rebuttal round conducted.

### Rebuttal
N/A

---

## Final editor's note

Five rounds in, the primary verdict is: this paper has earned its way to a Major Revision recommendation through consistent, substantive engagement with reviewers, and the removal of the taxonomy reproducibility overclaim — the single most damaging claim in the paper's history — is a genuine turning point. The paper is not yet acceptable at NeurIPS. The κ=0.608 improvement needs to be explained, attributed, and bounded; the Landis-Koch scale needs one correction; ISS-010 needs a named limitation. None of this requires new experiments. The authors have demonstrated they can make precise textual and methodological changes on demand. Do it again, one more time, and this paper has a real path to acceptance.
