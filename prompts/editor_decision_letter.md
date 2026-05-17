# Editor Decision Letter Template

The handling editor uses this format to produce the final consolidated review. The orchestrator writes it to `reviews/<basename>__<venue>__<difficulty>.md`.

---

```
# DECISION — <Paper title>

**Authors**: <list>
**Venue**: <venue>
**Difficulty level applied**: <gentle / standard / harsh / brutal>
**Rebuttal round**: <yes / no>
**Recommendation**: **<from venue taxonomy>**
**Editor confidence**: <low / medium / high>
**Decision date**: <date>

---

## Editor's letter to authors

<This is the author-facing letter. Tone reflects the difficulty modifier. Format:

Dear Authors,

Thank you for submitting "<title>" to <venue>. The manuscript was reviewed by <N> reviewers, whose comments are appended below.

[1–2 paragraphs of the editor's summary of the reviews, what they said, what the cross-cutting themes are, what the path forward (or lack thereof) is.]

Based on the reviews, [if rebuttal: and your response,] our decision is **<recommendation>**.

[If accept or revision: brief framing of what changes are required/suggested.]
[If reject: brief framing of why, and whether resubmission is invited.]

[Closing.]

Sincerely,
The Editor>

---

## Summary of the paper (for the record)

<3–5 sentences in editor's voice. What does this paper claim, what's its method, what's the key result?>

## Summary of strengths

Consolidated across reviewers, in order of significance:
1. ... (cited by R1, R3)
2. ... (cited by R2)
3. ...

## Summary of weaknesses

Consolidated, with severity:
1. ... *(serious — cited by R1, R2, R3)*
2. ... *(moderate — R1)*
3. ...

## Per-reviewer summary

| Reviewer | Persona | Recommendation | Confidence | Expertise | Weight |
|----------|---------|----------------|------------|-----------|--------|
| R1 | methods | <rec> | <c> | <e> | <c×e> |
| R2 | domain | <rec> | <c> | <e> | <c×e> |
| R3 | generalist | <rec> | <c> | <e> | <c×e> |

## Cross-cutting issues

<This is the editor's value-add. 2–4 paragraphs of synthesis only the editor can write — patterns spanning reviewers, integration of disparate concerns, identification of the "real" problem when reviewers each saw a piece.>

## Reviewer conflicts (if any)

<Where reviewers disagreed, name the disagreement, identify the locus, state how it was resolved and why. Don't paper over conflicts.>

## Rebuttal assessment (if rebuttal round occurred)

<Did the rebuttal address the major concerns? Which reviewers updated their recommendations? What remains unresolved?>

## Required changes (for acceptance, if applicable)

1. <specific, actionable change>
2. ...

## Suggested changes (improvements, not required)

1. ...
2. ...

---

## Detailed reviews

### Reviewer 1 — methods lens
<full reviewer-methods output>

### Reviewer 2 — domain lens
<full reviewer-domain output>

### Reviewer 3 — generalist lens (if used)
<full reviewer-generalist output>

### Background research (for editor context)
<full background-researcher output>

### Consultant invocations (across the review)
<consolidated log of every consultant call made during the review, with summary of finding>

### Round-2 updates (if rebuttal occurred)
<updated reviewer outputs and any changes to recommendation>

### Rebuttal (if applicable)
<the rebuttal-simulator output>

---

## Final editor's note

<2–4 sentences. The elevator pitch of the decision. The tone reflects the difficulty modifier. This is what an area chair scanning 30 decision letters would remember.>
```

---

## Format conventions

- **Recommendation values by venue**:
  - `neurips` / `generic`: Accept (oral), Accept (poster), Borderline accept, Borderline reject, Reject, Strong reject
  - `nature`: Accept, Revise (minor or major), Reject
  - `jama`: Accept, Minor revision, Major revision, Reject

- **Editor confidence**: not the same as paper quality. Low confidence is appropriate when reviewers strongly disagreed, when the rebuttal was incomplete, or when the relevant expertise wasn't well covered.

- **Tone is set by the difficulty modifier**. At `brutal`, the letter is direct and unsparing; at `gentle`, it's encouraging and forward-looking. But the recommendation itself comes from the evidence, not the modifier.

- **The "Editor's letter to authors"** is the part the authors would actually receive in a real journal. Write it that way — first-person editor, addressed to authors, professional.
