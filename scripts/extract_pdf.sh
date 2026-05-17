#!/usr/bin/env bash
# extract_pdf.sh — helper for paper-parser
# Extract text and image inventory from a PDF.
#
# Usage: ./extract_pdf.sh <paper.pdf>
#
# Outputs to stdout:
#   - Plaintext (via pdftotext -layout)
#   - Image inventory (via pdfimages -list)
#
# Requires poppler-utils. On macOS: `brew install poppler`.

set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "usage: $0 <paper.pdf>" >&2
  exit 2
fi

PDF="$1"

if [[ ! -f "$PDF" ]]; then
  echo "error: file not found: $PDF" >&2
  exit 1
fi

if ! command -v pdftotext >/dev/null 2>&1; then
  echo "error: pdftotext not found. install poppler-utils (brew install poppler)." >&2
  exit 1
fi

echo "===== PLAINTEXT ====="
pdftotext -layout "$PDF" -

if command -v pdfimages >/dev/null 2>&1; then
  echo
  echo "===== IMAGE INVENTORY ====="
  pdfimages -list "$PDF" || true
fi

if command -v pdfinfo >/dev/null 2>&1; then
  echo
  echo "===== METADATA ====="
  pdfinfo "$PDF" || true
fi
