#!/usr/bin/env bash
set -euo pipefail

DOCS_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
errors=0

echo "==> Validating mavericks-docs ($DOCS_DIR)"

required_files=(
  "README.md"
  "ARCHITECTURE.md"
  "ROADMAP.md"
  "design/TOKENS.md"
  "protocols/README.md"
  "protocols/labwc-fedora45.md"
  "protocols/labwc-fedora45.json"
)

for f in "${required_files[@]}"; do
  if [[ ! -s "$DOCS_DIR/$f" ]]; then
    echo "  [ERROR] Missing or empty required doc: $f" >&2
    errors=1
  else
    echo "  [OK] $f"
  fi
done

expected_adrs=(
  "adr/001-shell-first-development.md"
  "adr/002-nested-labwc-development.md"
  "adr/003-option-a-login-handoff.md"
  "adr/004-compositor-owned-backdrop-blur.md"
  "adr/005-hybrid-global-menu.md"
)

required_headings=(
  "## Context"
  "## Decision"
  "## Alternatives"
  "## Consequences"
  "## Criteria for Reconsidering"
)

for adr in "${expected_adrs[@]}"; do
  adr_path="$DOCS_DIR/$adr"
  if [[ ! -s "$adr_path" ]]; then
    echo "  [ERROR] Missing ADR: $adr" >&2
    errors=1
    continue
  fi
  for heading in "${required_headings[@]}"; do
    if ! grep -qF "$heading" "$adr_path"; then
      echo "  [ERROR] $adr missing heading: $heading" >&2
      errors=1
    fi
  done
  echo "  [OK] $adr"
done

for json_file in "$DOCS_DIR"/protocols/*.json; do
  if python3 -m json.tool "$json_file" >/dev/null 2>&1; then
    echo "  [OK] valid JSON: $(basename "$json_file")"
  else
    echo "  [ERROR] invalid JSON: $json_file" >&2
    errors=1
  fi
done

if [[ $errors -ne 0 ]]; then
  exit 1
fi

echo "==> Documentation validation passed."
