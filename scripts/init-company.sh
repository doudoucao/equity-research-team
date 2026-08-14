#!/usr/bin/env bash
# Called by the dispatcher on /research — not by the user.
set -euo pipefail

TICKER="${1:?ticker, e.g. INTC}"
SLUG="${2:?lowercase ascii slug, e.g. intel}"
ROOT="research/${TICKER}_${SLUG}"
ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT_DIR"

mkdir -p "$ROOT"/{layer1,layer2,layer3,layer4}
for agent in \
  company-history \
  financial-deep-dive \
  operating-metrics \
  industry-competition \
  alternative-data \
  business-moat \
  management-capital \
  valuation-expectations \
  short-seller \
  evidence-auditor \
  lead-analyst
do
  mkdir -p "$ROOT/work/$agent"
done

copy_if_missing() {
  local src="$1"
  local dest="$2"
  if [[ ! -f "$dest" ]]; then
    cp "$src" "$dest"
  fi
}

copy_if_missing templates/00_brief.md "$ROOT/00_brief.md"
copy_if_missing templates/STATUS.md "$ROOT/STATUS.md"

echo "company_dir=$ROOT"
echo "created_or_exists=ok"
