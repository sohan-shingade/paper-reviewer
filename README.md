# paper-reviewer

**Multi-agent peer review with cross-revision issue tracking.**

A system that reviews scientific papers the way journals do -- with multiple independent reviewers, a handling editor who synthesizes their assessments, and a structured issue database that persists across revisions. Feed in a draft, get detailed peer reviews. Revise the paper and feed it back in. The same reviewers re-evaluate their own prior concerns, the issue tracker updates statuses, and the editor shows whether the paper is improving, plateauing, or regressing.

Built on the Claude Code multi-agent framework. 13 specialized agents. 3 commands. No code to install -- just Claude Code and a PDF.

---

## What Makes This Different

Most AI paper review tools produce a one-shot critique. This system models the full editorial lifecycle:

- **Stable reviewer personas.** Reviewer 2 in round 1 is still Reviewer 2 in round 3. Each reviewer maintains their perspective across revisions, just like at a real journal.
- **Cross-revision issue tracking.** Every concern raised becomes a tracked issue with an ID (`ISS-001`), severity, category, and lifecycle status. Issues persist until explicitly closed by the reviewer who raised them.
- **Weighted editor decisions.** The handling editor weights each reviewer's input by `confidence x expertise`, resolves conflicts between reviewers, and produces a decision letter that shows trajectory across versions.
- **Venue-calibrated reviews.** Presets for NeurIPS, Nature, JAMA, and a generic default shape reviewer count, mandatory checklists, consultant requirements, and recommendation taxonomy.
- **Tunable difficulty.** Four levels from `gentle` (constructive, lean-accept) to `brutal` (Reviewer 2 from hell -- evidence-tied, never personal, but unsparing).

---

## How It Works

### Initial Review Pipeline

```
Paper PDF
  |
  v
Desk Editor -----> [desk reject?] ---> STOP, write rejection letter
  |
  v
Paper Parser (extract structure)
  |
  v
Background Researcher (establish field context)
  |
  v
+---------------------------+---------------------------+
|                           |                           |
Reviewer: Methods     Reviewer: Domain     Reviewer: Generalist
|                           |                           |
+---------------------------+---------------------------+
  |
  v
Issue Tracker (extract all concerns --> issues.yaml)
  |
  v
Handling Editor (meta-review, weighted synthesis, decision letter)
  |
  v
Output: reviews/<slug>/v1/
```

The three reviewers run in parallel and do not see each other's output (round 1 is blind, like real journals). Each produces a complete review through their lens -- methodological rigor, domain expertise, or broad readability and impact. Consultants (statistics, citations, visuals) are available on demand during the review.

### Revision Workflow

When the author revises and resubmits:

```
Revised PDF
  |
  v
Paper Parser (extract new structure)
  |
  v
Revision Diff (semantic diff: sections changed, figures changed, claim shifts)
  |
  v
+---------------------------+---------------------------+
|                           |                           |
Reviewer: Methods     Reviewer: Domain     Reviewer: Generalist
(sees own prior review)  (sees own prior review)  (sees own prior review)
(sees all prior reviews) (sees all prior reviews) (sees all prior reviews)
(sees issues.yaml)       (sees issues.yaml)       (sees issues.yaml)
(sees the diff)          (sees the diff)          (sees the diff)
|                           |                           |
+---------------------------+---------------------------+
  |
  v
Issue Tracker (update statuses: addressed / partial / open; add new issues)
  |
  v
Handling Editor (revision meta-review, trajectory, updated recommendation)
  |
  v
Output: reviews/<slug>/v2/
```

In revision mode, reviewers see each other's prior reviews (cross-talk is allowed after round 1). For each previously-raised issue, they must verdict: `addressed`, `partial`, `not_addressed`, or `disputed`. New issues are raised only for genuinely new concerns. The decision letter shows the recommendation trajectory across all versions and the issue closure rate.

---

## Commands

### `/review` -- Initial review

```
/review papers/<slug>/versions/v1.pdf --venue neurips --difficulty standard
```

Runs the full pipeline. Creates `reviews/<slug>/issues.yaml` with all raised issues set to `open`. Outputs decision letter, individual reviews, consultant log, and background research to `reviews/<slug>/v1/`.

| Flag | Options | Default |
|------|---------|---------|
| `--venue` | `generic`, `neurips`, `nature`, `jama` | `generic` |
| `--difficulty` | `gentle`, `standard`, `harsh`, `brutal` | `standard` |
| `--rebuttal` | (flag) simulated rebuttal round | off |

### `/revise` -- Revision review

```
/revise papers/<slug>/versions/v2.pdf --of v1
```

Loads the previous version's reviews and the issues database. Dispatches reviewers in revision mode. Each reviewer verdicts every prior issue and reviews only what changed. The issue tracker updates `issues.yaml`. The decision letter shows trajectory.

| Flag | Options | Default |
|------|---------|---------|
| `--of` | previous version (e.g. `v1`) | **required** |
| `--venue` | inherited from prior review if omitted | -- |
| `--difficulty` | inherited from prior review if omitted | -- |
| `--rebuttal` | (flag) simulated rebuttal round | off |

### `/issues` -- Issue trajectory

```
/issues atfd
```

Reads `issues.yaml` and shows the current state: total issues, breakdown by status and severity, trajectory across versions (issues opened vs. closed per round), trend direction, and all currently-open issues sorted by severity.

---

## Agent Architecture

### Pipeline Agents

| Agent | Role |
|-------|------|
| `desk-editor` | First-pass screening. Checks scope, format, completeness. Can desk-reject to short-circuit the pipeline. |
| `paper-parser` | Extracts paper structure: sections, figures, tables, references, claims. |
| `background-researcher` | Establishes field context: related work, competing systems, recent developments. |
| `handling-editor` | Synthesizes all reviews into a meta-review and decision letter. Weights reviewers by confidence x expertise. Resolves inter-reviewer conflicts. The only agent that sees every reviewer's output. |

### Reviewers

| Agent | Lens |
|-------|------|
| `reviewer-methods` | Methodological rigor: experimental design, statistical validity, reproducibility, controls. |
| `reviewer-domain` | Domain expertise: novelty relative to the field, positioning against prior work, technical depth. |
| `reviewer-generalist` | Broad readability: clarity, structure, impact framing, accessibility to a wider audience. |

### Consultants (on-demand)

| Agent | Specialty |
|-------|-----------|
| `citation-checker` | Verifies citation accuracy, identifies missing references, checks for misattributions. |
| `statistics-consultant` | Audits statistical methods, checks for misapplied tests, validates confidence intervals. |
| `visuals-consultant` | Reviews figures and tables for clarity, accuracy, and misleading presentations. |

### Revision Agents

| Agent | Role |
|-------|------|
| `revision-diff` | Produces a semantic diff between paper versions: sections changed/added/removed, figure changes, reference changes, claim language shifts. |
| `issue-tracker` | Maintains `issues.yaml` as the cross-version source of truth. Extracts issues on initial review, updates statuses on revision. The only agent that writes to the issues file. |
| `rebuttal-simulator` | Drafts a simulated author response to reviewer concerns; reviewers then update their assessments. |

---

## Configuration

### Venue Presets (`config/venues.yaml`)

| Venue | Reviewers | Mandatory Consultants | Checklists |
|-------|-----------|----------------------|------------|
| `generic` | methods, domain, generalist | none | none |
| `neurips` | methods, domain, generalist | none | NeurIPS reproducibility |
| `nature` | methods, domain | statistics | none |
| `jama` | methods, domain | statistics | CONSORT, PRISMA |

Each venue also defines its own recommendation taxonomy and decision letter format.

### Difficulty Levels (`config/difficulty.yaml`)

| Level | Tone | Default Lean |
|-------|------|-------------|
| `gentle` | Generous, constructive, leads with strengths | Accept |
| `standard` | Fair top-tier reviewer, rigorous and balanced | Neutral |
| `harsh` | Demanding senior reviewer, high bar, terse | Revise |
| `brutal` | Reviewer 2 from hell -- unsparing but evidence-tied | Reject |

The difficulty modifier is prepended to every reviewer and the handling editor. Consultants and the issue tracker are unaffected -- they remain factual regardless of difficulty.

---

## Getting Started

### Prerequisites

- [Claude Code CLI](https://docs.anthropic.com/en/docs/claude-code) installed and authenticated

### Workflow

```bash
# 1. Clone and enter the project
git clone https://github.com/sohanshingade/paper-reviewer.git
cd paper-reviewer

# 2. Initialize a paper project
./scripts/new-paper.sh my-paper

# 3. Add your draft as v1
./scripts/new-version.sh my-paper ~/path/to/draft.pdf
# --> papers/my-paper/versions/v1.pdf

# 4. Launch Claude Code and run the initial review
claude
> /review papers/my-paper/versions/v1.pdf --venue neurips --difficulty harsh

# 5. Read the decision letter
# --> reviews/my-paper/v1/decision_letter.md

# 6. Revise your paper based on the feedback

# 7. Add the revised version
./scripts/new-version.sh my-paper ~/path/to/revised_draft.pdf
# --> papers/my-paper/versions/v2.pdf

# 8. Run the revision review
> /revise papers/my-paper/versions/v2.pdf --of v1

# 9. Check your issue trajectory
> /issues my-paper

# 10. Repeat until issues are mostly closed and the recommendation improves
```

### Optional: Author's Changelog

Add a `history.md` file to your paper's directory (`papers/<slug>/history.md`) with notes on what you changed and why. Reviewers read it during revision rounds.

---

## Project Structure

```
paper-reviewer/
├── CLAUDE.md                              # Orchestrator playbook
├── README.md
├── .claude/
│   ├── agents/
│   │   ├── desk-editor.md                 # Pipeline: screening
│   │   ├── paper-parser.md                # Pipeline: structure extraction
│   │   ├── background-researcher.md       # Pipeline: field context
│   │   ├── handling-editor.md             # Pipeline: meta-review + decision
│   │   ├── reviewer-methods.md            # Reviewer: methodological rigor
│   │   ├── reviewer-domain.md             # Reviewer: domain expertise
│   │   ├── reviewer-generalist.md         # Reviewer: broad readability
│   │   ├── citation-checker.md            # Consultant: references
│   │   ├── statistics-consultant.md       # Consultant: statistical methods
│   │   ├── visuals-consultant.md          # Consultant: figures and tables
│   │   ├── revision-diff.md               # Revision: semantic diff
│   │   ├── issue-tracker.md               # Revision: issue database
│   │   └── rebuttal-simulator.md          # Revision: simulated author response
│   └── commands/
│       ├── review.md                      # /review command definition
│       ├── revise.md                      # /revise command definition
│       └── issues.md                      # /issues command definition
├── config/
│   ├── venues.yaml                        # Venue presets (generic, neurips, nature, jama)
│   └── difficulty.yaml                    # Difficulty levels (gentle to brutal)
├── prompts/
│   ├── reviewer_form.md                   # Initial review output format
│   ├── reviewer_form_revision.md          # Revision review output format
│   ├── editor_decision_letter.md          # Initial decision letter template
│   ├── editor_decision_letter_revision.md # Revision decision letter template
│   ├── difficulty_modifiers.md            # Full prompt text for each difficulty level
│   ├── issue_schema.md                    # issues.yaml schema documentation
│   └── checklists/
│       ├── neurips_reproducibility.md     # NeurIPS reproducibility checklist
│       ├── consort.md                     # CONSORT checklist (RCTs)
│       └── prisma.md                      # PRISMA checklist (systematic reviews)
├── scripts/
│   ├── new-paper.sh                       # Initialize a paper project directory
│   ├── new-version.sh                     # Add a new version PDF to a project
│   ├── extract_pdf.sh                     # PDF text extraction utility
│   └── show-issues.sh                     # Terminal-based issue summary
├── papers/
│   └── example/                           # Skeleton showing the expected structure
│       ├── metadata.yaml
│       ├── history.md
│       └── versions/
└── reviews/
    └── atfd/                              # Example: 4 revision rounds, 41 tracked issues
        ├── issues.yaml
        ├── v1/  (decision letter, 3 reviewer reports, consultant log, background research)
        ├── v2/  (decision letter, 3 reviewer reports, consultant log, revision diff)
        ├── v3/  ( ... )
        └── v4/  ( ... )
```

---

## Example Output

The `reviews/atfd/` directory contains a complete worked example: the ATFD paper ("Agent Trajectory Failure Detection") reviewed across 4 versions at NeurIPS venue with `brutal` difficulty.

- **41 issues** tracked across 4 revision rounds
- **14 addressed**, 19 partial, 7 open, 1 disputed after 4 versions
- v1 opened 23 issues; v2 closed 9 and opened 8; v3 closed 2 and opened 4; v4 closed 5 and opened 6
- Issues range from fatal (unexecuted ground truth protocol, synthetic dataset circularity) to minor (truncated dataset names, stale section counts)
- The issue database tracks every status change with the reasoning from whichever reviewer made the call
- Decision letters show the recommendation trajectory: Reject (v1) through the revision series

Each version's directory includes the full decision letter, all three reviewer reports, the consultant log, and (from v2 onward) the semantic diff from the prior version.

---

## Design Decisions

- **Round 1 reviewers are blind to each other.** Round 2+ they see all prior reviews. This mirrors real journal practice: independent assessment first, then informed re-evaluation.
- **Issues persist until explicitly closed.** A reviewer must verdict each prior issue in every revision round. Skipping issues is not allowed. This prevents concerns from being silently dropped.
- **New issues in revisions are flagged.** If a reviewer raises a new concern in v3, it is tagged `raised_in: v3` so you can see whether revisions are introducing new problems.
- **Consultants are factual, not tone-calibrated.** The difficulty modifier shapes reviewer and editor tone, but consultants (statistics, citations, visuals) always give straight answers regardless of difficulty setting.
- **The issue tracker is the only writer of issues.yaml.** This ensures a single source of truth. Reviewers report verdicts; the tracker commits them.
