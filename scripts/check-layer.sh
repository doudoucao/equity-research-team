#!/usr/bin/env bash
# Gate checker for one research run.
# Usage: scripts/check-layer.sh <company_dir> <L1|L2|L3-short|L3-audit|L4|all>
set -euo pipefail

RUN_DIR="${1:?company directory, e.g. research/INTC_intel}"
LAYER="${2:?L1|L2|L3-short|L3-audit|L4|all}"
MIN_BYTES="${MIN_BYTES:-800}"

if [[ ! -d "$RUN_DIR" ]]; then
  echo "FAIL company directory missing: $RUN_DIR"
  exit 1
fi

files_for() {
  case "$1" in
    L1)
      printf '%s\n' \
        layer1/00_history.md \
        layer1/01_financial.md \
        layer1/02_operating.md \
        layer1/03_industry.md \
        layer1/07_alternative_data.md
      ;;
    L2)
      printf '%s\n' \
        layer2/04_business_moat.md \
        layer2/05_management.md \
        layer2/08_valuation.md
      ;;
    L3-short)
      printf '%s\n' layer3/06_short_seller.md
      ;;
    L3-audit)
      printf '%s\n' layer3/09_evidence_ledger.md
      ;;
    L4)
      printf '%s\n' layer4/10_investment_thesis.md
      ;;
    *)
      echo "FAIL unknown layer: $1" >&2
      return 1
      ;;
  esac
}

check_file() {
  local rel="$1"
  local path="$RUN_DIR/$rel"
  if [[ ! -f "$path" ]]; then
    echo "FAIL missing: $rel"
    return 1
  fi
  local bytes
  bytes="$(wc -c < "$path" | tr -d ' ')"
  if [[ "$bytes" -lt "$MIN_BYTES" ]]; then
    echo "FAIL too short (${bytes}B < ${MIN_BYTES}B): $rel"
    return 1
  fi
  if ! grep -q '[^[:space:]]' "$path"; then
    echo "FAIL empty: $rel"
    return 1
  fi
  echo "PASS $rel (${bytes}B)"
}

check_layer() {
  local layer="$1"
  local fail=0
  local rel
  echo "== $layer =="
  while IFS= read -r rel; do
    if ! check_file "$rel"; then
      fail=1
    fi
  done < <(files_for "$layer")
  if [[ "$fail" -eq 0 ]]; then
    echo "SUMMARY $layer PASS"
    return 0
  fi
  echo "SUMMARY $layer FAIL"
  return 1
}

if [[ "$LAYER" == "all" ]]; then
  overall=0
  for layer in L1 L2 L3-short L3-audit L4; do
    if ! check_layer "$layer"; then
      overall=1
    fi
  done
  exit "$overall"
fi

check_layer "$LAYER"
