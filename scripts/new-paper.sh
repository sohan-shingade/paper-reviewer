#!/usr/bin/env bash
# new-paper.sh — initialize a new paper project
#
# Usage: ./scripts/new-paper.sh <slug> [title]
#
# Creates papers/<slug>/ with versions/ subdir and metadata.yaml.
# Also creates reviews/<slug>/ for review outputs.

set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "usage: $0 <slug> [title]" >&2
  echo "  slug: short identifier (e.g. 'attention-paper'). Used in directory names." >&2
  exit 2
fi

SLUG="$1"
TITLE="${2:-}"

# Validate slug
if ! [[ "$SLUG" =~ ^[a-z0-9][a-z0-9_-]*$ ]]; then
  echo "error: slug must start with [a-z0-9] and contain only [a-z0-9_-]" >&2
  exit 1
fi

PAPER_DIR="papers/$SLUG"
REVIEW_DIR="reviews/$SLUG"

if [[ -d "$PAPER_DIR" ]]; then
  echo "error: $PAPER_DIR already exists" >&2
  exit 1
fi

mkdir -p "$PAPER_DIR/versions"
mkdir -p "$REVIEW_DIR"

cat > "$PAPER_DIR/metadata.yaml" <<EOF
slug: $SLUG
title: "$TITLE"
current_version: ""
versions: []
created: $(date -u +%Y-%m-%dT%H:%M:%SZ)
EOF

cat > "$PAPER_DIR/history.md" <<EOF
# Changelog — $SLUG

Use this file to document what changed between versions. Reviewers read it in revision mode.

## v1 (initial draft)

- Initial submission.
EOF

echo "Created paper project: $PAPER_DIR/"
echo "Next: ./scripts/new-version.sh $SLUG <your-draft.pdf>"
