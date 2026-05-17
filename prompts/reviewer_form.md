# Reviewer Form

Every reviewer persona (methods / domain / generalist) emits output in this structure. The handling editor depends on this consistency to synthesize.

---

```
# REVIEW — <reviewer-persona>

## Recommendation
<from venue taxonomy — see venue preset>

## Confidence
<1–5, where 1 = "low — please weight my views accordingly" and 5 = "high — I am very sure">

## Expertise
<1–5, where 1 = "I'm an outsider to this subfield" and 5 = "I work in this exact area">

## Summary of the paper (in my words)
<3–5 sentences. Proves you read it. State the contribution and the evidence.>

## Strengths
1. ...
2. ...
3. ...

## Weaknesses
1. ... *(severity: minor / moderate / serious / fatal)*
2. ...
3. ...

## Specific line-referenced comments
- Line/section <ref>: <comment>
- Line/section <ref>: <comment>
...

## Questions for the authors
1. ...
2. ...
3. ...

## Consultants invoked (if any)
- <consultant-name> — query: "<query>" — finding: <one-line summary>
- ...

## Minor comments / typos
- <small thing>
- <small thing>

## Confidential comments to the editor (optional)
<things you want only the editor to see — suspected COI, suspected duplicate submission, unprofessional concerns about the paper that you don't want in the author-facing review>
```

---

## Notes

- **Recommendation** uses the venue's exact taxonomy. The orchestrator passes this in the venue preset; don't invent a custom scale.
- **Confidence** and **Expertise** are independent. You can be highly confident in a topic you're an outsider to (because the issue is clear regardless), or unsure in your own field (because the question is genuinely open).
- **Severity tags** on weaknesses help the editor weight. A "fatal" weakness from one reviewer is more significant than three "minor" weaknesses combined.
- **Specific line-referenced comments** are what makes reviews useful. Vague critique is useless. Cite where you saw the problem.
- **Consultants invoked**: if you called citation-checker or stats-consultant or visuals-consultant, note what you asked and what you got. Helps the editor see your reasoning chain.
- **Confidential comments**: optional. Most reviews don't need them. Use only for things genuinely inappropriate to include in the author-facing review.
