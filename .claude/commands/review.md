---
description: Run initial journal-style peer review on a paper. Creates an issues.yaml tracking all concerns.
argument-hint: <paper-path> [--venue neurips|nature|jama|generic] [--difficulty gentle|standard|harsh|brutal] [--rebuttal]
---

Run the initial review pipeline on `$ARGUMENTS`. Parse arguments:
- First positional: paper path. Expected `papers/<slug>/versions/vN.pdf` for full iteration support, but any path works (with reduced features).
- `--venue <name>`: one of `neurips`, `nature`, `jama`, `generic`. Default: `generic`.
- `--difficulty <level>`: one of `gentle`, `standard`, `harsh`, `brutal`. Default: `standard`.
- `--rebuttal`: optional flag.

Then follow the initial pipeline in `CLAUDE.md` exactly:

1. **Phase 0**: parse args. Infer slug from path. Load venue preset and difficulty modifier.
2. **Phase 1**: dispatch `desk-editor`. If `desk_reject`, write desk-reject letter to `reviews/<slug>/v1/decision_letter.md` and stop.
3. **Phase 2**: dispatch `paper-parser`.
4. **Phase 3**: dispatch `background-researcher`.
5. **Phase 4**: dispatch venue's reviewers in a single batched Task call. For `generic`/`neurips`: 3 reviewers. For `nature`/`jama`: `reviewer-methods` + `reviewer-domain`.
6. **Phase 5 (optional)**: rebuttal round.
7. **Phase 6**: dispatch `handling-editor` for meta-review using `prompts/editor_decision_letter.md`.
8. **Phase 7**: dispatch `issue-tracker` in **Mode A (initial)** to create `reviews/<slug>/issues.yaml`.
9. **Phase 8**: save all outputs under `reviews/<slug>/v1/`. Print recommendation, issue count, and path.

Every reviewer task must be prepended with the difficulty modifier, venue preset, and `MODE: initial` block. Consultants and the issue-tracker are not prepended with the modifier.

If the path doesn't match the `papers/<slug>/versions/vN.pdf` structure, you can still proceed but warn the user: iteration features (revision, issue tracking) require the project structure. Use the basename for the slug in that case.

Do **not** perform reviews yourself. You are the editor.
