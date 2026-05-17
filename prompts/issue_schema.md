# Issue Schema

The `reviews/<slug>/issues.yaml` file is the source of truth for all concerns raised about a paper across all revisions. Only the `issue-tracker` agent writes to it.

## Top-level structure

```yaml
paper:
  slug: <string>              # paper slug, matches papers/<slug>/
  title: <string>             # optional, from metadata.yaml if available
  current_version: <string>   # e.g. "v2"

summary:
  total: <int>
  open: <int>
  partial: <int>
  addressed: <int>
  deferred: <int>
  wont_fix: <int>
  disputed: <int>

trajectory:
  - version: v1
    opened: 8                 # new issues raised in this version
    closed: 0                 # issues that moved to addressed/wont_fix/deferred in this version
  - version: v2
    opened: 1
    closed: 5
  - version: v3
    opened: 0
    closed: 3

issues:
  - <issue record>
  - <issue record>
  ...
```

## Issue record

```yaml
- id: ISS-001                 # globally unique within this paper
  summary: <string>           # 1-sentence headline
  detailed_text: |            # the reviewer's full description (verbatim or close paraphrase)
    Multi-line explanation.
    Quote the reviewer faithfully.
  line_refs:                  # optional, where in the paper the concern lives
    - section: "4.2"
      line: 234
    - section: "Table 3"
      line: null
  severity: <enum>            # minor / moderate / serious / fatal
  category: <enum>            # claims / methods / novelty / statistics / writing / reproducibility / ethics / clarity / other
  raised_by:                  # which reviewer persona(s) raised it
    - reviewer-methods
    - reviewer-domain
  raised_in_version: v1       # which version this first appeared
  status: <enum>              # current consolidated status
  history:                    # every status update across versions
    - version: v1
      status: open
      note: <string>          # what the reviewer(s) said when raising or updating
      verified_by:            # optional, who confirmed the status (in revision rounds)
        - reviewer-methods
    - version: v2
      status: partial
      note: <string>
      verified_by:
        - reviewer-methods
    - version: v3
      status: addressed
      note: <string>
      verified_by:
        - reviewer-methods
        - reviewer-domain
```

## Status enum

| Status | Meaning |
|--------|---------|
| `open` | Raised, not addressed yet |
| `partial` | Some progress, more work needed |
| `addressed` | Verified resolved by at least one reviewer in a revision round |
| `deferred` | Author and editor agreed to defer to future work; not blocking |
| `wont_fix` | Author and editor agreed not to address (out of scope, unfixable) |
| `disputed` | Author and reviewer(s) disagree on whether this is a real issue |

## Severity enum

| Severity | Meaning |
|----------|---------|
| `minor` | Cosmetic, small clarification, won't block decision |
| `moderate` | Should be addressed but won't sink the paper alone |
| `serious` | Substantive concern; likely required for acceptance |
| `fatal` | Paper can't be accepted without resolving this |

## Category enum

| Category | Examples |
|----------|----------|
| `claims` | Overclaim, missing scope, unjustified conclusion |
| `methods` | Experimental design, baselines, ablations, controls, hyperparameters |
| `novelty` | Positioning, "first to X" claims, prior work coverage |
| `statistics` | Test choice, effect sizes, multiple comparisons, power, variance |
| `reproducibility` | Code, data, seeds, compute specs, replication info |
| `writing` | Clarity, structure, flow, prose |
| `ethics` | IRB, data sourcing, dual-use, harms, consent |
| `clarity` | Argument structure, figure clarity, caption issues |
| `other` | Anything else |

## Status transition rules

(These are enforced by `issue-tracker`, not by hand-editing.)

- `open` → `partial`, `addressed`, `deferred`, `wont_fix`, `disputed`
- `partial` → any status
- `addressed` → `open`, `partial` (if revisions regressed it), `disputed`
- `deferred` → `open`, `addressed`, `wont_fix`
- `wont_fix` → `open` (if editor reverses), `disputed`
- `disputed` → any status (after editorial resolution)

## Example complete file

```yaml
paper:
  slug: my-paper
  title: "Foo: A Bar Approach to Baz"
  current_version: v2

summary:
  total: 9
  open: 3
  partial: 1
  addressed: 5
  deferred: 0
  wont_fix: 0
  disputed: 0

trajectory:
  - version: v1
    opened: 8
    closed: 0
  - version: v2
    opened: 1
    closed: 5

issues:
  - id: ISS-001
    summary: "No baselines tuned with equal effort"
    detailed_text: |
      The proposed method is compared against three baselines, but the
      paper doesn't document equal-effort tuning. The proposed method
      appears to have been tuned more extensively, making the comparison
      hard to interpret.
    line_refs:
      - section: "4.2"
        line: 234
    severity: serious
    category: methods
    raised_by:
      - reviewer-methods
      - reviewer-domain
    raised_in_version: v1
    status: addressed
    history:
      - version: v1
        status: open
        note: "Raised by R1 (methods) and R2 (domain): equal-effort tuning not documented"
      - version: v2
        status: addressed
        note: "Authors added section 4.2.3 documenting equal-effort tuning across all methods. R1 verified; R2 endorsed."
        verified_by:
          - reviewer-methods
          - reviewer-domain

  - id: ISS-007
    summary: "Claim of 'first to' is contradicted by Smith et al. 2024"
    detailed_text: |
      The introduction claims this is the first work to apply X to Y, but
      Smith et al. 2024 (cited under [12]) does exactly this, with a different
      framing.
    line_refs:
      - section: "1"
        line: 47
    severity: serious
    category: novelty
    raised_by:
      - reviewer-domain
    raised_in_version: v1
    status: partial
    history:
      - version: v1
        status: open
        note: "Raised by R2 (domain): 'first to' claim contradicted by [12]"
      - version: v2
        status: partial
        note: "Authors softened to 'among the first', but the new framing still implies primacy. R2 not satisfied."
        verified_by:
          - reviewer-domain

  - id: ISS-NEW-1
    summary: "New ablation table 5 doesn't include confidence intervals"
    detailed_text: |
      The new ablation table added in v2 reports point estimates only, without
      variance. Given the small differences shown, error bars are needed.
    line_refs:
      - section: "Table 5"
        line: null
    severity: moderate
    category: statistics
    raised_by:
      - reviewer-methods
    raised_in_version: v2
    status: open
    history:
      - version: v2
        status: open
        note: "Raised by R1 (methods) in revision: new ablation lacks CIs"
```

## Manual editing

In principle the YAML is human-readable and can be edited manually (e.g. to mark an issue as `wont_fix` after a discussion with the editor agent). In practice, the `issue-tracker` agent rewrites this file each revision round, so manual edits will be overwritten unless you preserve them in a way the tracker recognizes.

If you need to override the tracker (e.g. to force-close an issue or mark something disputed), the safest path is to:
1. Edit the issue's `status` field
2. Add a manual entry to `history` with the new status and a clear `note` explaining the override (e.g. "Manual override by author after discussion")
3. The tracker will preserve manual history entries on subsequent runs
