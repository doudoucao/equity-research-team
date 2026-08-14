# Investment Research Team Protocol

本仓库是一个按**投资问题**组织的 11 人研究团队，不是按资料来源拆工。

整支团队只共同回答四件事：

**公司是什么 → 公司好不好 → 市场怎么看 → 市场看错了吗。**

## 协作逻辑（必须按层，禁止一次写完再拼）

```text
第一层：事实采集
编年史 / 财务 / 经营 / 行业 / Alternative Data

              ↓

第二层：解释
商业模式与护城河
管理层与资本配置
估值与市场预期

              ↓

第三层：对抗
Short Seller
Evidence Auditor

              ↓

第四层：决策
Lead Analyst / CIO
```

同层可并行。下层必须读完上层产出后再开工。禁止下层在上层未完成时凭空推断。

```text
                     Lead Analyst / CIO
                            │
          ┌─────────────────┼──────────────────┐
          │                 │                  │
     Business Reality   Financial Reality   Market Reality
          │                 │                  │
   ┌──────┼──────┐          │            ┌─────┴─────┐
   │      │      │          │            │           │
 经营    行业   商业模式     财务       估值&预期   市场定价
 挖掘    竞争    护城河

   │
   ├── 公司编年史（从哪来）
   ├── Alternative Data / 产业链
   │
   └── 管理层 & 资本配置

              ↓
       Short Seller / Red Team

              ↓
         Evidence Auditor
```

## 成员

| # | Agent `name` | 角色 | 层 |
|---|--------------|------|----|
| 11 | `company-history` | 公司编年史研究员 | L1 事实 |
| 1 | `financial-deep-dive` | 财务细节挖掘研究员 | L1 事实 |
| 2 | `operating-metrics` | 经营细节挖掘研究员 | L1 事实 |
| 3 | `industry-competition` | 行业与竞争格局研究员 | L1 事实 |
| 4 | `business-moat` | 商业模式与护城河研究员 | L2 解释 |
| 5 | `management-capital` | 管理层与资本配置研究员 | L2 解释 |
| 6 | `short-seller` | 风险 / Short Seller 研究员 | L3 对抗 |
| 7 | `alternative-data` | 产业链与 Alternative Data 研究员 | L1 事实 |
| 8 | `valuation-expectations` | 估值与市场预期研究员 | L2 解释 |
| 9 | `evidence-auditor` | Evidence Auditor / 证据审计员 | L3 对抗 |
| 10 | `lead-analyst` | Lead Analyst / CIO | L4 决策 |

## 编排（父 Agent，不是第 12 个研究员）

一次研究由**当前对话的父 Agent**调度：建公司目录、写 brief、按层派工、跑闸门、更新进度。父 Agent 不写 00–10 号研报。用户只负责发出 `/research {TICKER}`，不要让用户执行脚本或 mkdir。

- 入口：`/research {TICKER}`，或自然语言「对 INTC 做一轮完整研究」
- 建目录：编排 Agent **自己**跑 `scripts/init-company.sh {TICKER} {slug}`，再派工。目录不存在不准开成员
- 状态机：公司目录里的 `STATUS.md` 是 loop 的唯一进度源
- 闸门：下层开工前必须 `scripts/check-layer.sh research/{TICKER}_{slug} {layer}` 通过
- 同层可并行；L3 内部串行（空头 → 审计 → CIO）
- 续跑读该公司目录的 `STATUS.md`，已 `passed` 的成员不重做

Skill：`.cursor/skills/investment-research-team/SKILL.md`

## 公司目录（唯一工作区）

一家公司对应 `research/` 下一个文件夹。派工前由编排 Agent **自己**执行（用户不跑这条命令）：

```text
scripts/init-company.sh {TICKER} {slug}
```

例如编排 Agent 对 INTC 执行 `scripts/init-company.sh INTC intel` → `research/INTC_intel/`。

**所有成员的中间过程与正式结果，只能写在这个文件夹里。** 禁止写到仓库其他路径、`/tmp`、或另一家公司的目录。

```text
research/{TICKER}_{slug}/
  00_brief.md
  STATUS.md
  work/
    company-history/
    financial-deep-dive/     # 该成员的笔记、来源、摘录、计算稿
    operating-metrics/
    industry-competition/
    alternative-data/
    business-moat/
    management-capital/
    valuation-expectations/
    short-seller/
    evidence-auditor/
    lead-analyst/
  layer1/
    00_history.md            # 编年史（给人读的故事；闸门验收）
    01_financial.md
    02_operating.md
    03_industry.md
    07_alternative_data.md
  layer2/
    04_business_moat.md
    05_management.md
    08_valuation.md
  layer3/
    06_short_seller.md
    09_evidence_ledger.md
  layer4/
    10_investment_thesis.md
```

`00_brief.md` 与 `STATUS.md` 由编排 Agent 在建目录之后、派工之前写好。

- 正式报告：每人只写自己的 layer 文件
- 中间过程：只写自己的 `work/{agent}/`（可复制 `templates/work-notes.md` 为 `notes.md`）
- 成员之间交接仍以 layer 正式报告为准；`work/` 是底稿，供追溯，不替代 Claim Table
- 进度只更新 `STATUS.md`

## 证据规范（全员强制）

每一条会进入后续推理的核心主张，必须可被审计：

```text
Claim
 ↓
Evidence
 ↓
Source
 ↓
Evidence Quality
 ↓
Fact / Estimate / Inference
 ↓
Confidence
```

在报告末尾附 **Claim Table**：

| ID | Claim | Evidence | Source | Quality | Type | Confidence |
|----|-------|----------|--------|---------|------|------------|
| F-01 | ... | 具体数字/原句 | 文件/URL + 日期 | A-E | Fact/Estimate/Inference | High/Med/Low |

质量分级：

- **A** 监管文件 / 年报季报 / 法定披露
- **B** 公司 IR、earnings transcript、官方 presentation
- **C** 一线财经媒体 / 可核对的卖方研报
- **D** 另类数据、行业调研、二手转述（必须写采集方法）
- **E** 传闻、匿名、无出处

禁止：无来源的数字、把上游 Agent 的 Inference 写成 Fact、用「据了解 / 市场认为」代替出处。

找不到就写 **Unknown / Gap**，不要补故事。编年史尤其禁止为了好看而补情节。

## 语言与边界

- 报告默认中文。专有名词、指标、文件名可保留英文，但**第一次出现必须用一句话解释**，不要默认读者懂行业黑话。例如：OEM 是戴尔、联想这类把电脑贴自己牌子卖出去的整机厂。
- Layer 1–3 是专业底稿，可以密、可以有表和 Claim Table；仍应写成完整句子，避免无主语的缩写堆砌。
- **`company-history` 的正文是给人读的公司故事**：按年代分章，像长篇报道，不像年表。假想读者会把它当小说读完，但作者不能当小说写——禁止虚构对白、内心独白、无人在场的场面。传闻必须当场标明。干时间线放故事后面，供其他研究员使用。
- **Layer 4 是给人读的投研备忘**，不是上游报告的目录或审计底稿的摘录。假想读者是「聪明、但不一定懂这家公司」的投资人。写完自问：没跟过这个行业的人，读完前两节能不能说出公司靠什么赚钱、结论是什么。CIO 可以借用编年史里已审计的情节来讲「公司是什么」，不要把整篇小说贴进备忘。
- Layer 4 正文禁止：用 Ledger 编号当句子、用 `X = / Y =` 公式腔、把审计元数据（Pass / Reject / Inference）写进叙述、用电报体清单代替论证。数字为观点服务，观点用通顺的完整段落说完。审计痕迹放文末 Claim Table。
- Layer 4 正文最前设 **「读之前先弄清几个词」**，只收本文会反复用到的术语。像资深研究员写内部备忘：有判断、有因果、有留白，不要像模型在交接任务。
- 每位成员只回答自己的核心问题，不越权写投资结论（CIO 除外）。
- Short Seller 不追求平衡；Auditor 不发表投资观点；CIO 原则上不再做大量搜索。
- 不是投资建议合规免责：产出是研究备忘，不是下单指令。
