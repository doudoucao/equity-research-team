# Equity Research Team

按投资问题组织的 11 人 Cursor Agent 团队。成员定义在 `.cursor/agents/`。

整支团队只回答：

**公司是什么 → 公司好不好 → 市场怎么看 → 市场看错了吗。**

协作不是 11 篇报告一次性拼起来，而是：

**事实采集 → 解释 → 对抗 → 决策**

细节见 [PROTOCOL.md](PROTOCOL.md)。

## 11 个角色

| # | Agent | 角色 | 层 |
|---|--------|------|----|
| 11 | `company-history` | 公司编年史（给人读的故事） | L1 |
| 1 | `financial-deep-dive` | 财务细节挖掘 | L1 |
| 2 | `operating-metrics` | 经营细节挖掘 | L1 |
| 3 | `industry-competition` | 行业与竞争格局 | L1 |
| 4 | `business-moat` | 商业模式与护城河 | L2 |
| 5 | `management-capital` | 管理层与资本配置 | L2 |
| 6 | `short-seller` | Short Seller / 反方 | L3 |
| 7 | `alternative-data` | 产业链与另类数据 | L1 |
| 8 | `valuation-expectations` | 估值与市场预期 | L2 |
| 9 | `evidence-auditor` | 证据审计 | L3 |
| 10 | `lead-analyst` | Lead Analyst / CIO | L4 |

## 怎么跑

用 Cursor 打开本仓库。你只发指令；父 Agent 自己建目录、写 brief、按层派工。

- 完整尽调：`/research INTC` 或「对 INTC 做一轮完整研究」
- 续跑：`/research 继续` 或「Layer 1 完了，继续」
- 单兵：`/research INTC 先做财务` 或「先写公司史」，或指定某个 `.cursor/agents/` 角色

同层并行，下层等闸门。不要一次开 11 个再拼报告。

一家公司一个文件夹：`research/{TICKER}_{slug}/`。成员的中间过程在 `work/{agent}/`，正式结果在 `layer1/`–`layer4/`。不要写到目录外。
