# Member dispatch

Use the Task tool. `subagent_type` must equal the agent `name` in `.cursor/agents/`. Launch every member of the same layer in **one** turn so they run in parallel.

Pass this prompt, filling braces. Isolated subagents do not see the parent chat.

```text
你是投资研究团队的 {role}（{layer}）。

公司目录（唯一工作区）：{workspace}/research/{TICKER}_{slug}/
目录不存在则停止，不要写到别处。

正式报告只写入：{workspace}/research/{TICKER}_{slug}/{outfile}
中间过程只写入：{workspace}/research/{TICKER}_{slug}/work/{agent}/
  （notes.md、sources.md、摘录、计算稿均可；可从 templates/work-notes.md 复制）

开工前必须读取：
1. {workspace}/PROTOCOL.md
2. {workspace}/research/{TICKER}_{slug}/00_brief.md
3. 你被允许的上游正式报告（见下）。上游缺失则停止，列出 blocker，不要编造。

允许读取的上游：
{upstream}

禁止：
- 写入该公司目录之外的任何路径
- 写其他成员的 layer 文件或 work/
- 越权写投资结论（lead-analyst 除外）
- 把 Inference 写成 Fact
- 无来源数字；找不到就写 Unknown / Gap

报告用中文。Ticker、文件名、指标名保持原文。
专有名词第一次出现用一句话解释。Layer 4 必须像资深研究员写的投研备忘：正文最前有术语说明，段落通顺，禁止把审计编号和 Pass/Reject 写进叙述。详见 PROTOCOL.md「语言与边界」与 lead-analyst.md「文风」。
`company-history` 正文必须像给人读的故事（按年代分章），禁止虚构对白与内心独白；干时间线放文末。详见 company-history.md。
闸门只验收正式报告；底稿不能代替 Claim Table。
```

## Upstream by member

| Agent | Outfile | Upstream |
|-------|---------|----------|
| company-history | layer1/00_history.md | none (brief only) |
| financial-deep-dive | layer1/01_financial.md | none (brief only) |
| operating-metrics | layer1/02_operating.md | none |
| industry-competition | layer1/03_industry.md | none |
| alternative-data | layer1/07_alternative_data.md | none |
| business-moat | layer2/04_business_moat.md | all `layer1/` |
| management-capital | layer2/05_management.md | all `layer1/` |
| valuation-expectations | layer2/08_valuation.md | all `layer1/` |
| short-seller | layer3/06_short_seller.md | all `layer1/` + all `layer2/` |
| evidence-auditor | layer3/09_evidence_ledger.md | layer1 + layer2 + `layer3/06_short_seller.md` |
| lead-analyst | layer4/10_investment_thesis.md | layer1 + layer2 + layer3, especially `09_evidence_ledger.md` |

## Parallel batches

1. L1: five Task calls in one turn (`company-history`, `financial-deep-dive`, `operating-metrics`, `industry-competition`, `alternative-data`)
2. Gate `L1` → L2: three Task calls (`business-moat`, `management-capital`, `valuation-expectations`)
3. Gate `L2` → one Task `short-seller`
4. Gate `L3-short` → one Task `evidence-auditor`
5. Gate `L3-audit` → one Task `lead-analyst`

Do not start a later batch in the same turn as an earlier batch.
