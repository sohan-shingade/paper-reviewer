#!/usr/bin/env bash
# show-issues.sh — text-mode summary of issues for a paper
#
# Usage: ./scripts/show-issues.sh <slug>
#
# Reads reviews/<slug>/issues.yaml and prints a summary.
# Use the /issues slash command from Claude Code for a richer breakdown.

set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "usage: $0 <slug>" >&2
  exit 2
fi

SLUG="$1"
FILE="reviews/$SLUG/issues.yaml"

if [[ ! -f "$FILE" ]]; then
  echo "error: no issues file found at $FILE" >&2
  echo "       has this paper been reviewed yet?" >&2
  exit 1
fi

if command -v yq >/dev/null 2>&1; then
  echo "Paper: $(yq '.paper.title // .paper.slug' "$FILE") (current: $(yq '.paper.current_version' "$FILE"))"
  echo
  echo "Summary:"
  yq '.summary' "$FILE"
  echo
  echo "Open issues:"
  yq '.issues[] | select(.status == "open") | "  \(.id) [\(.severity) | \(.category) | raised \(.raised_in_version)] \(.summary)"' "$FILE"
else
  echo "yq not installed; printing raw file. install yq for a cleaner summary."
  echo
  cat "$FILE"
fi
