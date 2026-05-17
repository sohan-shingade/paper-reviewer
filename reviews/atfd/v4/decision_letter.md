# REVISION DECISION — ATFD: Agent Trajectory Failure Detection — v4

**Authors**: Saisohan Shingade (University of California, San Diego)
**Venue**: NeurIPS
**Difficulty level applied**: brutal
**Previous version**: v3
**Previous recommendation**: Reject
**Current recommendation**: **Reject**
**Trajectory**: improving
**Editor confidence**: medium
**Decision date**: 2026-05-15

---

## Editor's letter to authors

Dear Authors,

Thank you for submitting v4 of "ATFD: Agent Trajectory Failure Detection." This revision was considered by the same three reviewers who evaluated v3, each of whom has tracked this paper through four rounds of review.

I will be direct: v4 is a meaningfully better paper than v3. The trajectory has reversed from plateau to improving — the first time in this paper's review history that all three reviewers made that assessment independently. Several longstanding issues have been resolved: ISS-032 (Toolathlon two-bug correction), ISS-033 (domain difficulty ordering), ISS-030 ("six systems" text), ISS-028 (correction disclosure), and ISS-021 (FPR overlay in Figure 1) have all seen substantive work. The LLM-proxy IAA study represents the first empirical effort in four rounds to address the inter-annotator agreement deficiency. R2 notes, for the first time in this paper's review history, that they can see a path to acceptance without additional empirical work. That is meaningful.

Nevertheless, the revision cannot be accepted in its current state. The single most damaging element is a sentence introduced in the v4 abstract that is directly contradicted by data in the same paper. The abstract claims the IAA study "validates taxonomy reproducibility" by citing binary κ=0.751. In the same paper, category-level κ is reported at 0.229 — a score that represents fair agreement and that, by any conventional standard, directly refutes a reproducibility claim for the taxonomy's categorical structure. This overclaim was not present in v3; it was introduced in v4. All three reviewers independently flagged it as a serious concern. When a revision introduces a new false claim to its abstract — a claim contradicted by the paper's own reported numbers — that revision cannot be accepted.

The IAA methodology also carries new questions: the annotator sample may not be independent of the system under evaluation (ISS-037), the Fleiss' κ=0.557 was computed on a conditioned subsample excluding the highest-disagreement cases (ISS-038), and the IAA sample composition (15 pass trajectories vs. 0 pass trajectories in the synthetic set) is undisclosed (ISS-040). These are genuine threats to the validity of the IAA result as presented.

Beyond the abstract overclaim, two moderate issues remain: the McNemar framing is used inconsistently between the abstract and §8/§9.4 (ISS-039), and the domain difficulty ordering ignores FPR (ISS-041).

The path to acceptance is now genuinely short. It does not require new experiments. It requires: (1) removing or precisely qualifying the "validates taxonomy reproducibility" claim; (2) disclosing the IAA sample composition and conditioned-subsample methodology; (3) resolving the McNemar framing inconsistency; and (4) qualifying the domain difficulty ordering. If the authors address these items substantively, the reviewers have indicated that their remaining concerns are manageable limitations of a benchmark paper at this scale.

Based on the revision, our decision is **Reject**, with strong encouragement to resubmit. The paper has not yet met the NeurIPS bar, but it is measurably closer than at any prior submission, and the outstanding blockers are fixable without new data collection.

Sincerely,
The Editor

---

## State of the paper

ATFD at v4 is the most coherent version to date. The Toolathlon correction is resolved, domain ordering is consistent, real-domain CA=0.093 is foregrounded, an IAA study exists where none did before, and the paper's structure has been compressed. The primary remaining defect is a false claim in the abstract — introduced in this revision — that directly misrepresents the IAA study's findings. The paper's empirical foundation is genuine; its presentation continues to damage it.

---

## Issue closure summary

| Status | v3 | v4 | Δ |
|--------|----|----|---|
| Open | 10 | 8 | -2 |
| Partial | 15 | 13 | -2 |
| Addressed | 9 | 14 | +5 |
| Deferred | 0 | 0 | 0 |
| Won't fix | 0 | 0 | 0 |
| Disputed | 1 | 2 | +1 |
| **Total** | **35** | **41** | **(new issues raised: 6)** |

Notes on key movements:

- ISS-032 (Toolathlon correction): Addressed. Two-bug account now mechanistically coherent.
- ISS-033 (domain difficulty spectrum): Addressed. Single canonical ordering.
- ISS-030 ("six systems"): Addressed. Fixed to "seven" throughout.
- ISS-028 (correction disclosure): Addressed. Full per-bug, per-version, per-system account.
- ISS-021 (Figure 1 FPR overlay): Disputed between reviewers — R1 not_addressed, R2 partial, R3 addressed. Editor resolves as partial (FPR values in cells, but figure-level overlay concern persists per R1).
- ISS-035 (McNemar): R3 retracts as reviewer error; R1 not_addressed; R2 partial. Editor resolves as addressed on the narrow application question, with ISS-039 tracking the residual framing inconsistency.
- ISS-005: Upgraded from open to partial (R2 accepts design-choice reframe).
- ISS-009: Improved (abstract reworded) but new overclaim (ISS-036) partially offsets. Remains partial.
- ISS-014: Upgraded from open to partial (§10 elimination is genuine structural compression).
- ISS-026: Upgraded from open to partial (per-domain token breakdown in main text).
- ISS-034: Upgraded from open to partial (per-domain breakdown explains mean).

New issues ISS-036–041 assigned (see below).

---

## Per-axis trajectory

| Axis | v3 state | v4 state | Direction |
|------|----------|----------|-----------|
| Methods (core) | Weak IAA, no external validation | LLM-proxy IAA exists; carries non-independence and conditioning concerns | ↑ (real progress, real new questions) |
| Novelty / positioning | Overclaiming in abstract | Abstract reworded; new overclaim introduced ("validates taxonomy reproducibility") | → (mixed: body improved, abstract regressed) |
| Statistics | McNemar improved, κ reported | McNemar framing inconsistent; κ conditioning undisclosed | → |
| Reproducibility | Synthetic data opaque, Toolathlon contradictory | Toolathlon corrected, AgentRx added, domain ordering consistent | ↑ |
| Writing / clarity | Over page limit, §10 redundant | §10 eliminated; FPR overlay added; still over limit | ↑ |
| Claims calibration | Systematic overclaiming | Body improved; abstract introduces new uncalibrated claim | → (localized regression) |

---

## Per-reviewer recommendation deltas

| Reviewer | v3 rec | v4 rec | Confidence | Expertise | Weight | Note |
|----------|--------|--------|------------|-----------|--------|------|
| R1 (methods) | Reject | Reject | 5 | 4 | 20 | Trajectory: improving. 3 new issues (2 serious, 1 moderate) |
| R2 (domain) | Reject | Reject | 4 | 5 | 20 | Trajectory: improving. First time sees path to acceptance. 2 new issues |
| R3 (generalist) | Reject | Reject | 4 | 2 | 8 | Trajectory: improving. ISS-035 retracted. 3 new issues |

Weighted vote: 48/48 for Reject. Unanimous. However, the unanimous "improving" trajectory and R2's path-to-acceptance statement shift this from terminal to conditional rejection.

---

## Outstanding concerns

### ISS-036 (serious, claims) — raised v4 [PRIMARY BLOCKER]
Abstract claims "validates taxonomy reproducibility" from binary κ=0.751 while category κ=0.229 in the same paper directly refutes this for categorical reproducibility. All three reviewers raised this independently.

Status: open
Notes: This is the primary acceptance blocker. One-sentence fix.

### ISS-037 (serious, methods) — raised v4
IAA non-independence: Claude is both annotator and evaluated system; trajectories designed by same author.

Status: open
Notes: Requires disclosure paragraph. If sample is genuinely held-out, concern weakens.

### ISS-038 (serious, statistics) — raised v4
Fleiss' κ=0.557 computed on conditioned subsample (144/150 unanimous-fail cases). Selection bias not disclosed.

Status: open
Notes: Report full-sample κ or justify conditioning.

### ISS-001 (fatal→partial) — raised v1
κ=0.320 binary unchanged. LLM-proxy IAA is material improvement. Category-level still κ=0.229.

Status: partial

### ISS-002 (fatal→partial) — raised v1
Circularity disclosed but structurally unchanged.

Status: partial

### ISS-010 (serious) — raised v1
No human IAA after four versions. Category κ=0.229 confirms difficulty.

Status: open

### ISS-014 (moderate) — raised v1
Still over NeurIPS page limit. Structural compression genuine but insufficient.

Status: partial

---

## New concerns introduced in this revision

### ISS-036 (serious, claims) — all 3 reviewers
Abstract "validates taxonomy reproducibility" overclaim. Binary κ=0.751 does not measure taxonomy reproducibility; category κ=0.229 does and refutes the claim. Introduced in v4 abstract.

### ISS-037 (serious, methods) — R1
IAA non-independence. Claude is annotator, evaluated system, and taxonomy was designed by same author. 50 trajectories likely synthetic.

### ISS-038 (serious, statistics) — R1
Fleiss' κ=0.557 computed on 144/150 unanimous-fail cases, excluding 6 maximum-disagreement cases. Inflates estimate without disclosure.

### ISS-039 (moderate, claims) — R2
McNemar framing inconsistency: §8 says CLI comparison, abstract/§9.4 says model comparison. Internal contradiction.

### ISS-040 (moderate, methods) — R3
IAA sample includes 15 pass trajectories but synthetic set has 0 pass. Composition undisclosed.

### ISS-041 (moderate, claims) — R3
Domain difficulty ordering uses DR alone, ignoring FPR. Toolathlon placed 2nd-easiest despite 46% FPR.

---

## Author engagement assessment

The authors engaged more seriously in v4 than in any prior round. The Toolathlon two-bug correction, domain ordering consolidation, FPR overlay, IAA study, and structural compression are all substantive. For the first time, the authors resolved structural contradictions rather than just disclosing them.

The persistent problem remains abstract management. Each version has introduced or retained abstract claims exceeding evidence. In v4, the new overclaim ("validates taxonomy reproducibility") was introduced in a revision explicitly responding to overclaiming concerns. The pattern suggests the authors understand methodology (§7 is honest) but do not apply that understanding when writing the abstract.

No author changelog was provided for v4. Strongly recommended for v5.

---

## Required changes (for acceptance)

1. **Remove or precisely qualify "validates taxonomy reproducibility"** in the abstract. Report both binary κ=0.751 and category κ=0.229 accurately. This resolves ISS-036.
2. **Disclose conditioned-subsample methodology** for Fleiss' κ=0.557. Report full-sample κ or justify exclusion. This resolves ISS-038.
3. **Disclose IAA non-independence** — Claude as annotator/evaluated system, author-designed trajectories. One paragraph in limitations. This addresses ISS-037.
4. **Resolve McNemar framing inconsistency** between §8 and abstract/§9.4. Apply CLI caveat consistently. This resolves ISS-039.
5. **Disclose IAA sample composition** — source of 15 pass trajectories. This resolves ISS-040.
6. **Qualify domain difficulty ordering** — acknowledge DR-only basis, note FPR would produce different rankings. This resolves ISS-041.

---

## Suggested changes (improvements, not required)

1. Provide author's changelog with v5.
2. If IAA sample is genuinely independent of evaluation set, make this explicit.
3. Address ISS-014 in limitations with explicit synthetic-to-real generalizability framing.
4. Consider formally scoping ISS-005 as a deliberate design boundary per R2's framing.
5. Add confidence intervals to all primary result cells.

---

## Detailed reviews (this round)

### Reviewer 1 — methods lens
See `reviewer-methods.md` for full review.

**Summary**: Reject (unchanged). Confidence 5, Expertise 4. Trajectory: improving. ISS-030, ISS-032, ISS-033 addressed. Three new serious/moderate issues: abstract taxonomy validation overclaim (ISS-036), IAA non-independence (ISS-037), conditioned κ subsample (ISS-038). Assessment: "The most important concern is the specific false claim about 'validating taxonomy reproducibility.' If the authors address only one thing, it should be this sentence."

### Reviewer 2 — domain lens
See `reviewer-domain.md` for full review.

**Summary**: Reject (unchanged). Confidence 4, Expertise 5. Trajectory: improving. ISS-028, ISS-030, ISS-032, ISS-033 addressed. ISS-005 upgraded to partial. Two new issues: abstract overclaim (ISS-036), McNemar framing inconsistency (ISS-039). Assessment: "The path to acceptance is short — three text changes, no new experiments. First version where I can see a path."

### Reviewer 3 — generalist lens
See `reviewer-generalist.md` for full review.

**Summary**: Reject (unchanged). Confidence 4, Expertise 2. Trajectory: improving. ISS-021, ISS-028, ISS-030, ISS-032, ISS-033 addressed. ISS-035 retracted as reviewer error. Three new issues: abstract overclaim (ISS-036), IAA sample composition (ISS-040), domain ordering methodology (ISS-041). Assessment: "The work is legitimate; the presentation still overclaims."

### Revision diff (for context)
See `diff_from_v3.md` for full semantic diff.

Key changes: New LLM-proxy IAA study (κ=0.751 binary, 0.229 category), Toolathlon two-bug correction resolved, domain ordering consolidated, abstract reworded, §10 eliminated, AgentRx added, Fleiss' κ=0.557 foregrounded, Figure 1 FPR overlay added, real-domain CA=0.093 in abstract.

### Author's changelog
None provided.

### Round-2 updates
N/A — no rebuttal round conducted.

### Rebuttal
N/A

---

## Final editor's note

This is the first version of ATFD where rejection is clearly not terminal. The paper has made genuine progress across four rounds, and all three reviewers now acknowledge improving trajectory. The outstanding blockers are: one false claim in the abstract (fixable in one sentence), three methodological disclosure gaps in the IAA study, and two framing inconsistencies. None require new data collection. The authors built a real benchmark and did real empirical work; the paper's persistent problem has been that its claims outrun its evidence. In v4, that gap is smaller than ever in the body text — but it is newly present in the abstract. Fix the abstract. Disclose the methodology. Submit v5.
