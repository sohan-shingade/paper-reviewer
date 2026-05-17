# Reviewer Form — Revision Mode

When a reviewer is dispatched in revision mode (`MODE: revision`), they use this output structure instead of the initial-review form. The handling editor and issue-tracker depend on this consistency.

---

```
# REVISION REVIEW — <reviewer-persona> — v<N>

## Updated recommendation
<from venue taxonomy>

## Updated confidence
<1–5>

## Updated expertise
<1–5>

## Trajectory verdict
<one of: improving / plateau / regressing / fundamentally_changed>

## Summary
<3–5 sentences. What's the state of the paper now? How does it compare to v<N-1>?>

## Per-issue verdicts

For each issue I previously raised or co-raised, my verdict:

### ISS-001
- Verdict: <addressed / partial / not_addressed / disputed>
- Evidence: <where in the new paper this is addressed, or where it should have been and isn't. Cite line/section refs.>
- Notes: <any context — e.g. "authors addressed this with section 4.2.3 which now contains tuned baselines; the approach is reasonable but I'd still prefer 5 seeds rather than 3">

### ISS-002
- Verdict: ...
...

## Issues I did NOT comment on in v<N-1> but want to verdict now

(Optional — only if you have a verdict on an issue raised by another reviewer.)

### ISS-005 (originally raised by reviewer-domain)
- Verdict: ...
- Evidence: ...

## New issues raised

(Should be rare — only when genuinely new concerns appear.)

### NEW-1
- Summary: <one sentence>
- Detailed: <full description>
- Severity: <minor / moderate / serious / fatal>
- Category: <claims / methods / novelty / statistics / writing / reproducibility / ethics / clarity / other>
- Line refs: <section, line>
- Why it's new (not in v<N-1>): <explanation — what changed in the paper, or what did I miss earlier>

### NEW-2
...

## Strengths added in this revision

<What got meaningfully better. Honest credit.>

## Weaknesses introduced in this revision

<What got worse, if anything. Honest critique.>

## Comments on author engagement

<Did the authors engage seriously with the previous reviews? Or did they make surface-level changes? Be specific.>

## Specific line-referenced comments (new this round)

- Line/section <ref>: <comment>
- ...

## Questions for the authors (new this round)

1. ...
2. ...

## Consultants invoked (this round)

- <consultant-name> — query: "..." — finding: ...
- ...

## Confidential comments to the editor (optional)

<things only the editor should see — e.g. "the author response was professional but evasive on issue ISS-007; I suspect they don't want to admit the original framing was wrong">
```

---

## Notes

- **Per-issue verdicts are required for every issue in `issues.yaml` that you raised or co-raised.** Don't skip any. If you have no verdict — because the issue is in a section you can't assess — say so explicitly with `partial` and explain.
- **New issues should be exceptional.** A reviewer who raises 5 new issues per revision is doing something wrong: either fishing for problems, or originally too lenient. Aim for 0–2 new issues per round unless the paper changed substantially.
- **"Why it's new"** is mandatory for new issues. The issue-tracker uses this to verify that new issues actually correspond to revision changes, not to reviewer drift.
- **Updated recommendation** must reflect the *current* state of the paper, not its trajectory. A paper that improved a lot but is still broken doesn't get accepted because it improved.
- **Trajectory verdict** is separate from recommendation. A paper can be `regressing` (worse than v_{N-1}) and still be `borderline accept` (if v_{N-1} was strong accept). Trajectory informs the editor's confidence, not the recommendation per se.
- **Cross-talk is allowed** in revisions. You can endorse another reviewer's previous issue, dispute it, or extend it.
