# Run Status

- Run: `{TICKER}_{slug}`
- Ticker:
- Company:
- Market:
- Mode: `full` | `partial`
- Started:
- Updated:
- Horizon: 3-year fundamental
- Overall: `not_started` | `in_progress` | `blocked` | `complete`

进度只写在本文件。`00_brief.md` 不管 loop。全部过程与结果只允许落在本目录 `research/{TICKER}_{slug}/`。

## Layer gates

| Layer | Required files | Status |
|-------|----------------|--------|
| L1 事实 | `00` `01` `02` `03` `07` | pending |
| L2 解释 | L1 passed + `04` `05` `08` | pending |
| L3-short | L2 passed + `06` | pending |
| L3-audit | `06` passed + `09` | pending |
| L4 决策 | `09` passed + `10` | pending |

Status: `pending` · `running` · `passed` · `blocked` · `skipped`

机械验收：`scripts/check-layer.sh research/{TICKER}_{slug} {L1|L2|L3-short|L3-audit|L4}`

## Members

| # | Agent | File | Status | Blocker |
|---|-------|------|--------|---------|
| 11 | company-history | layer1/00_history.md | pending | |
| 1 | financial-deep-dive | layer1/01_financial.md | pending | |
| 2 | operating-metrics | layer1/02_operating.md | pending | |
| 3 | industry-competition | layer1/03_industry.md | pending | |
| 7 | alternative-data | layer1/07_alternative_data.md | pending | |
| 4 | business-moat | layer2/04_business_moat.md | pending | |
| 5 | management-capital | layer2/05_management.md | pending | |
| 8 | valuation-expectations | layer2/08_valuation.md | pending | |
| 6 | short-seller | layer3/06_short_seller.md | pending | |
| 9 | evidence-auditor | layer3/09_evidence_ledger.md | pending | |
| 10 | lead-analyst | layer4/10_investment_thesis.md | pending | |

Member status: `pending` · `running` · `passed` · `blocked` · `skipped`

## Gaps carried forward

-

## Next action

- Dispatch Layer 1（5 agents in parallel）
