#!/usr/bin/env bash
set -euo pipefail

# Patterns are quoted so rsync receives them literally. Unquoted, zsh aborts the
# whole command with "no matches found" before rsync ever runs.
rsync -av \
  --exclude='*.ps1' \
  --exclude='*.sh' \
  --exclude='package*.*' \
  --exclude='README.md' \
  ./_site/* ../sebagomez.github.io
