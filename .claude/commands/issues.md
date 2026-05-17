---
description: Show the issue trajectory for a paper across versions.
argument-hint: <paper-slug-or-path>
---

Show the issue state for `$ARGUMENTS`. Don't dispatch any agents — this is direct file reading and computation.

1. Parse the argument as either a slug (`my-paper`) or a path (`papers/my-paper`). Extract the slug.
2. Read `reviews/<slug>/issues.yaml`. If it doesn't exist, tell the user that no reviews have been run for this paper yet.
3. Also peek at `papers/<slug>/metadata.yaml` for the title and current version, if available.
4. Compute summary statistics (see `CLAUDE.md` for required output format):
   - Total issues, by status, by severity, by category
   - Trajectory across versions (issues opened vs closed per version)
   - Trend: improving / plateau / regressing
5. List the currently open issues sorted by severity (fatal → serious → moderate → minor).

Output as plain text in the format specified in `CLAUDE.md` under the `/issues` section.

Be concise. The point is for the author to see what's left to address at a glance.
