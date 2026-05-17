# Editor Decision Letter — Revision Mode

The handling editor uses this format when `MODE: revision`. Saved to `reviews/<slug>/v<N>/decision_letter.md`.

---

```
# REVISION DECISION — <Paper title> — v<N>

**Authors**: <list>
**Venue**: <venue>
**Difficulty level applied**: <gentle / standard / harsh / brutal>
**Previous version**: v<N-1>
**Previous recommendation**: <from v<N-1> decision letter>
**Current recommendation**: **<from venue taxonomy>**
**Trajectory**: <improving / plateau / regressing / fundamentally_changed>
**Editor confidence**: <low / medium / high>
**Decision date**: <date>

---

## Editor's letter to authors

Dear Authors,

Thank you for revising "<title>" and resubmitting to <venue>. Your revised manuscript and response were considered by the same <N> reviewers who evaluated v<N-1>.

[1–2 paragraphs of editor's summary: what was addressed, what remains, the overall trajectory, and the resulting decision.]

[Specific reference to the most important fixes or remaining concerns.]

Based on the revision, our decision is **<recommendation>**.

[If accept or further revision: brief framing of what's still needed, or what to do next.]
[If reject: brief framing of why the revision didn't resolve concerns, and whether further submission is invited.]

Sincerely,
The Editor

---

## State of the paper

<3–5 sentences in editor's voice. Where is this paper now, after revision? How does it compare to the original submission?>

## Issue closure summary

| Status | v<N-1> | v<N> | Δ |
|--------|--------|------|---|
| Open | N | N | ±K |
| Partial | N | N | ±K |
| Addressed | N | N | ±K |
| Deferred | N | N | ±K |
| Won't fix | N | N | ±K |
| Disputed | N | N | ±K |
| **Total** | N | N | (new issues raised: K) |

## Per-axis trajectory

| Axis | v<N-1> state | v<N> state | Direction |
|------|--------------|------------|-----------|
| Methods | <brief> | <brief> | ↑ / → / ↓ |
| Novelty / positioning | ... | ... | ... |
| Statistics | ... | ... | ... |
| Reproducibility | ... | ... | ... |
| Writing / clarity | ... | ... | ... |
| Claims calibration | ... | ... | ... |

## Per-reviewer recommendation deltas

| Reviewer | v<N-1> rec | v<N> rec | Confidence | Expertise | Weight |
|----------|-----------|----------|------------|-----------|--------|
| R1 (methods) | <rec> | <rec> | <c> | <e> | <c×e> |
| R2 (domain) | <rec> | <rec> | <c> | <e> | <c×e> |
| R3 (generalist) | <rec> | <rec> | <c> | <e> | <c×e> |

(If a reviewer changed recommendation between rounds, briefly note why.)

## Outstanding concerns

<For each currently-open issue with severity ≥ moderate:>

### ISS-<id> (<severity>, <category>) — first raised in v<X>
<summary>

Status: <open / partial / disputed>
Notes: <what would resolve this; whether this is the blocker>

## New concerns introduced in this revision

<If any. List with severity tags. If none, say so explicitly: "No new concerns introduced in this revision.">

## Author engagement assessment

<2–3 sentences. Did the authors engage seriously with previous reviews? Were the changes substantive or surface? This is editor-level synthesis the reviewers contribute toward but only you can write.>

## Required changes (for acceptance, if applicable)

1. <specific, actionable>
2. ...

## Suggested changes (improvements, not required)

1. ...
2. ...

---

## Detailed reviews (this round)

### Reviewer 1 (methods lens)
<full revision review>

### Reviewer 2 (domain lens)
<full revision review>

### Reviewer 3 (generalist lens) (if used)
<full revision review>

### Revision diff (for context)
<full revision-diff output>

### Author's changelog (if provided)
<contents of papers/<slug>/history.md>

### Round-2 updates (if rebuttal occurred this round)
<updated reviewer outputs>

### Rebuttal (if applicable)
<rebuttal-simulator output>

---

## Final editor's note

<2–4 sentences. The elevator pitch for this revision decision. What would a senior editor scanning 30 decisions remember about this one?>
```

---

## Format conventions

- **Trajectory** is independent of recommendation:
  - `improving`: paper is meaningfully better than v_{N-1}
  - `plateau`: paper is similar quality; revisions were minor
  - `regressing`: paper is worse than v_{N-1} on net
  - `fundamentally_changed`: paper is so different that comparison is hard (often a sign of unstable direction)

- **Editor confidence** in revisions: high if revision trajectory matches feedback; low if revisions are scattered, ignored previous concerns, or introduced new flaws.

- **Recommendation reflects current state**, not trajectory. The bar is the bar.

- **Required changes** in a revision are typically tighter than in initial review — at this point, the path to acceptance should be clear.
