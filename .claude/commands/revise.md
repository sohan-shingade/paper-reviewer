---
description: Review a revised version of a paper that was previously reviewed. Loads previous reviews and issues, dispatches reviewers in revision mode.
argument-hint: <paper-path> --of <prev-version> [--venue ...] [--difficulty ...] [--rebuttal]
---

Run the revision review pipeline on `$ARGUMENTS`. Parse arguments:
- First positional: the new version's PDF path (e.g. `papers/my-paper/versions/v2.pdf`)
- `--of <prev-version>`: the version this is a revision of (e.g. `v1`). **Required.**
- `--venue <name>`: optional. If omitted, inherit from `reviews/<slug>/v<prev>/decision_letter.md`.
- `--difficulty <level>`: optional. If omitted, inherit from previous review.
- `--rebuttal`: optional flag.

Then follow the revision pipeline in `CLAUDE.md` exactly:

1. **Phase 0**: parse args. Infer slug from path. Verify `reviews/<slug>/v<prev>/` exists. If not, error out and tell the user to run `/review` first.
2. **Phase 1**: load previous reviews, decision letter, `issues.yaml`, and `papers/<slug>/history.md` (if it exists).
3. **Phase 2**: dispatch `paper-parser` on the new PDF. (Skip desk-editor — already passed.)
4. **Phase 3**: dispatch `revision-diff` with the new and previous parsed papers.
5. **Phase 4**: dispatch the same reviewer set as the previous version in a single batched Task call, in **revision mode**. Each receives previous reviews (their own + others), `issues.yaml`, the diff, and the author's history. Use `prompts/reviewer_form_revision.md` for output format.
6. **Phase 5 (optional)**: if `--rebuttal`, run the rebuttal round.
7. **Phase 6**: dispatch `handling-editor` for revision meta-review, using `prompts/editor_decision_letter_revision.md`.
8. **Phase 7**: dispatch `issue-tracker` to update `reviews/<slug>/issues.yaml` with new statuses and new issues.
9. **Phase 8**: save all outputs to `reviews/<slug>/v<N>/`. Overwrite `issues.yaml`. Print recommendation, closure delta, trajectory.

Every reviewer task must be prepended with the difficulty modifier, venue preset, and MODE: revision block (see `CLAUDE.md`). Consultants and the issue-tracker are not prepended with the modifier.

Do **not** perform reviews yourself. You are the editor.

If `--venue` or `--difficulty` are omitted and can't be inherited (e.g. previous decision letter is malformed), default to `generic` / `standard` and warn.
