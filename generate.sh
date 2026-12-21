#!/usr/bin/env bash
# Generate Switch-branded PDF and Word from docs/sow.md
# using the switch-document-gen submodule.
set -euo pipefail

FORMAT="${1:-both}"
INPUT="${2:-docs/sow.md}"

REPO_ROOT="$(cd "$(dirname "$0")" && pwd)"
DOC_GEN="$REPO_ROOT/switch-document-gen"
INPUT_PATH="$REPO_ROOT/$INPUT"
OUT_DIR="$REPO_ROOT/build"
STEM="$(basename "$INPUT_PATH" .md)"
OUT_PATH="$OUT_DIR/${STEM}.pdf"

if [[ ! -f "$DOC_GEN/switchdoc/cli.py" ]]; then
  git -C "$REPO_ROOT" submodule update --init switch-document-gen
fi
if [[ ! -f "$INPUT_PATH" ]]; then
  echo "error: input not found: $INPUT_PATH" >&2
  exit 1
fi

mkdir -p "$OUT_DIR"
cd "$DOC_GEN"
python -m switchdoc.cli "$INPUT_PATH" --format "$FORMAT" -o "$OUT_PATH"
