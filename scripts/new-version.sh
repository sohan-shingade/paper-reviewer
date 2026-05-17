#!/usr/bin/env bash
# new-version.sh — add a new version to a paper project
#
# Usage: ./scripts/new-version.sh <slug> <pdf-path>
#
# Copies <pdf-path> to papers/<slug>/versions/vN.pdf where N is the next
# available version number. Updates metadata.yaml.

set -euo pipefail

if [[ $# -lt 2 ]]; then
  echo "usage: $0 <slug> <pdf-path>" >&2
  exit 2
fi

SLUG="$1"
PDF="$2"
PAPER_DIR="papers/$SLUG"

if [[ ! -d "$PAPER_DIR" ]]; then
  echo "error: paper not found: $SLUG" >&2
  echo "       run ./scripts/new-paper.sh $SLUG first" >&2
  exit 1
fi

if [[ ! -f "$PDF" ]]; then
  echo "error: pdf not found: $PDF" >&2
  exit 1
fi

# Count existing versions
N=$(ls -1 "$PAPER_DIR/versions/" 2>/dev/null | grep -E '^v[0-9]+\.(pdf|tex|md)$' | wc -l)
NEXT=$((N + 1))

# Detect extension
EXT="${PDF##*.}"
DEST="$PAPER_DIR/versions/v${NEXT}.${EXT}"

cp "$PDF" "$DEST"

# Update metadata (basic — just append to versions list and bump current)
# In practice, you'd want a proper yaml editor; this works for the common case.
META="$PAPER_DIR/metadata.yaml"
if command -v yq >/dev/null 2>&1; then
  yq -i ".current_version = \"v$NEXT\" | .versions += [\"v$NEXT\"]" "$META"
else
  # Fallback: append a comment, don't try to edit yaml without a tool
  echo "# v$NEXT added $(date -u +%Y-%m-%dT%H:%M:%SZ)" >> "$META"
  echo "warning: yq not installed; metadata.yaml not fully updated. Install yq for cleaner tracking." >&2
fi

echo "Saved as: $DEST"
echo
echo "Next: open Claude Code in this directory and run:"
if [[ $NEXT -eq 1 ]]; then
  echo "  /review $DEST"
else
  echo "  /revise $DEST --of v$((NEXT - 1))"
fi
