# Run Status

- Run: `PDD_pinduoduo`
- Ticker: PDD
- Company: 拼多多 / PDD Holdings Inc.
- Market: US（Nasdaq: PDD，中概股 ADR）
- Mode: `full`
- Started: 2026-08-14
- Updated: 2026-08-14
- Horizon: 3-year fundamental
- Overall: `completed`

进度只写在本文件。`00_brief.md` 不管 loop。全部过程与结果只允许落在本目录 `research/PDD_pinduoduo/`。

## Layer gates

| Layer | Required files | Status |
|-------|----------------|--------|
| L1 事实 | `00` `01` `02` `03` `07` | passed |
| L2 解释 | L1 passed + `04` `05` `08` | passed |
| L3-short | L2 passed + `06` | passed |
| L3-audit | `06` passed + `09` | passed |
| L4 决策 | `09` passed + `10` | passed |

Status: `pending` · `running` · `passed` · `blocked` · `skipped`

机械验收：`scripts/check-layer.sh research/PDD_pinduoduo {L1|L2|L3-short|L3-audit|L4}`

## Members

| # | Agent | File | Status | Blocker |
|---|-------|------|--------|---------|
| 11 | company-history | layer1/00_history.md | passed | |
| 1 | financial-deep-dive | layer1/01_financial.md | passed | |
| 2 | operating-metrics | layer1/02_operating.md | passed | |
| 3 | industry-competition | layer1/03_industry.md | passed | |
| 7 | alternative-data | layer1/07_alternative_data.md | passed | |
| 4 | business-moat | layer2/04_business_moat.md | passed | |
| 5 | management-capital | layer2/05_management.md | passed | |
| 8 | valuation-expectations | layer2/08_valuation.md | passed | |
| 6 | short-seller | layer3/06_short_seller.md | passed | |
| 9 | evidence-auditor | layer3/09_evidence_ledger.md | passed | |
| 10 | lead-analyst | layer4/10_investment_thesis.md | passed | |

Member status: `pending` · `running` · `passed` · `blocked` · `skipped`

## Gaps carried forward

- Temu 真实单位经济与分部盈亏：公司不单独披露，外部 2024 GMV（$54B–$71B）、单均盈亏（约 −$6 vs −$30）、2025 GMV（$40.9B–$80B+）口径互相冲突且多同源；估值 FCF、SOTP、「主站贡献几乎全部利润」均悬于此，只能用区间/情景，禁止当 Fact。
- 5,270 亿元净现金对小股东的可及性：现金规模是 A 级事实，但受 VIE/资本管制/零分红回购历史影响，折价率只能反推、无一手数据校准；这是全局最大的单一重估变量。
- 主站盈利与货币化可持续性：集团 FY2025 首次利润下滑是 Fact，但主站单独利润率与货币化天花板不可核验，决定「8x P/E」是安全边际还是「分母还会跌」的信号。
- 被 Evidence Auditor Reject、禁止进入事实层：Grizzly/Blue Orca 的「间谍软件/垂死欺诈/夸大 GMV」（E 级）、卖方「Temu 已盈利」预测（时点污染）。

## Next action

- 全部四层已完成，L4 闸门 PASS（10_investment_thesis.md 35.3KB）。一轮完整研究结束。
