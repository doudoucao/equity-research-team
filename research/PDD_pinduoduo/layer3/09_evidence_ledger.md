# 09 Evidence Ledger · 拼多多 / PDD Holdings Inc.（Nasdaq: PDD）

> Layer 3 对抗 · evidence-auditor · 2026-08-14。
> 本报告不发表任何投资观点、不写 Bull/Base/Bear、不给目标价。唯一任务：把上游每一条会进入 CIO 推理的核心主张，沿 `Claim → Evidence → Source → Quality(A–E) → Fact/Estimate/Inference → Confidence` 走一遍，判 **Pass / Downgrade / Reject / Gap**，让 CIO 无法把推测误当成事实。
>
> **术语一句话解释**：**Fact**＝可被一手文件直接证实的既成事实；**Estimate**＝基于方法与假设的估算（改假设即改结论）；**Inference**＝基于事实的推断（非既成事实）；**Quality A**＝监管/年报季报法定披露，**B**＝公司 IR/电话会，**C**＝一线媒体/可核研报，**D**＝另类数据/二手转述，**E**＝传闻/匿名/做空指控无出处。**Downgrade**＝须降类型或降置信后才可用；**Reject**＝禁止进入 thesis 的事实层；**Gap**＝未知且可能改变结论。
>
> 引用记法：`财务`=layer1/01，`经营`=layer1/02，`行业`=layer1/03，`另类`=layer1/07，`编年史`=layer1/00，`护城河`=layer2/04，`管理层`=layer2/05，`估值`=layer2/08，`空头`=layer3/06。

---

## 审计范围

覆盖九份上游正式报告 Claim Table 中「若为假会改变投资结论」的核心主张，聚焦：三年增长与利润轨迹、利润质量、护城河判定、Temu 单位经济、货币化率、净现金与资本配置、治理与 VIE、监管尾部、做空指控、市场隐含预期。共入台账 **46 条**（非逐条抄全，聚焦决定性项）。

审计的第一原则：**公司零披露却被写死的数字，一律 Downgrade 或 Reject。** 拼多多的结构性特征是「披露黑箱」——不做分部财务、2021 年起停披主站 GMV/活跃买家、Temu 收入/GMV/盈亏从不单列。因此凡涉及 Temu 单独口径、主站货币化率、分部利润的一切数字，本质都是 Estimate/Inference，绝不能进入 CIO 的事实层。

上游报告在自我约束上整体做得**克制且诚实**：三份 L1（财务/经营/另类）、三份 L2 都反复声明「不把上游 Estimate 升格为 Fact」，空头也把 Grizzly/Blue Orca 指控明确标为 Quality E。本审计的主要工作不是抓「伪造事实」，而是**固化边界**：把哪些能当 Fact、哪些只能当 Estimate/Inference、哪些必须留为 Gap，给 CIO 列成清单。

---

## 硬事实清单（CIO 可当 Fact 使用）

以下均有 A 级（法定披露/20-F/业绩公告）支撑，审计后可放心当 Fact：

1. **收入轨迹**：总收入 FY2022 1,306 亿 → FY2023 2,476 亿(+90%) → FY2024 3,938 亿(+59%) → FY2025 4,318 亿(+10%)；两条线为在线营销服务（广告）与交易服务（佣金/支付/含 Temu）。（`财务`F-01/F-02/F-03）
2. **FY2025 首次利润同比下滑**：经营利润 946 亿(−13%)、净利润 994 亿(−12%)；2025Q1 经营利润率从峰值 33.6% 骤降到 16.8%。（`财务`F-08/Q-02）
3. **利息及投资净收益** FY2025 达 255.8 亿，约占净利润四分之一，是真金白银但**非主营**。（`财务`F-10）
4. **净现金约 5,270 亿元**（现金+短投 4,223 亿 + 定存/持有至到期及可供出售债券 1,047 亿）、**有息负债归零**。（`财务`F-16/F-17/F-18）
5. **上市以来零现金分红、零实质回购**，FCF 全部沉淀为表内现金/投资。（`财务`F-19）
6. **占款模型**：应付商家 1,074 亿 + 保证金 177 亿等逾 2,000 亿无息经营性负债；OCF 长期 >净利润，OCF/NI 由 3.7x 收敛到 1.1x。（`财务`F-11/F-14/F-15）
7. **极致轻资产**：PP&E 净值 <总资产 0.3%，无自营存货。（`财务`F-20）
8. **利润质量干净**：GAAP 与 Non-GAAP 差异几乎只来自 SBC（FY2024 98.8 亿、FY2025 79.4 亿），无一次性粉饰、无大额商誉。（`财务`F-09）
9. **治理（一手 20-F）**：现为一股一票、B 类股在外流通 0 股；黄峥关联实体持 24.8%、腾讯 13.8%、全体董事高管合计 0.9%；VIE（杭州爱米）由陈磊 86.6%/赵佳臻 13.4% 两自然人个人代持。（`管理层`M-01/M-02/M-04/M-05/M-08）
10. **行业大盘**：2024 中国实物商品网上零售额 13.08 万亿、+6.5%、占社零 26.8%。（`行业`F-01）
11. **监管既成事实**：美国取消 de minimis（对华 2025-05-02、全球 2025-08-29）；PCAOB 2022-12 撤销认定、现无 active 退市风险但风险因子仍保留；SAMR 2021 罚阿里 182.28 亿。（`行业`F-07/F-11/F-09）
12. **披露黑箱本身是事实**：Temu 收入/GMV/盈亏从不单列、2021 起停披主站 GMV/活跃买家——这是可核验的**披露事实**（不是对经营真伪的判断）。（`财务`G-01/G-03；`经营`F-05；`管理层`M-16）

> 市价（$84.17 / 市值 $119.81B / P/E 8.8x）为 Fact，但来源是 Yahoo/finviz（Quality C 第三方报价，非法定披露），引用时标 C。（`估值`F-01/F-02）

---

## 禁止当事实的清单（CIO 不得写成 Fact）

1. **任何 Temu 单独口径数字**：GMV、take rate、单均盈亏、CAC、单独收入、各国盈利——公司零披露，全部 Estimate，且来源间冲突巨大（见下「跨报告冲突」）。
2. **「Temu 已盈利 / 2025 将盈亏平衡」**（Bernstein/Morgan Stanley）——卖方预测，且多在 2025 关税剧变前后发布，有时点污染。只能当 Estimate。
3. **主站综合货币化率 4.7–4.8%、主站 GMV ~5 万亿**——第三方反推，Estimate；只可用「方向」（广告升、佣金降），不可用绝对值。
4. **「主站贡献集团几乎全部经营利润 / 主站盈利 ≥946 亿」**——无分部披露下的 Inference，不可核验，禁止写成 Fact。
5. **Grizzly「间谍软件/垂死欺诈」、Blue Orca「夸大 GMV」**——Quality E 做空指控，未经监管或独立证据坐实，禁止当证据。
6. **「Temu 靠数据/间谍维生」「App 用于刺探用户」**——用途指控（E/Inference），Google 下架是 Fact、用途未经任何监管定性。

---

## 降级与拒绝（关键条目理由）

- **Downgrade：主站盈利归属**。「主站是唯一确定赚钱、贡献集团几乎全部经营利润」被 `经营`结论、`估值`C-04/V-07、`护城河`M-01 反复使用，读起来接近事实，但根子是合并口径反推的 **Inference**。降为 Inference/Med，CIO 用它做 SOTP 时必须显式标注「不可核验」。
- **Downgrade：Temu 全部单独口径**。声明为 Estimate 的上游做得对，但下游（估值反向 DCF 基准 FCF、SOTP Temu 估值、空头「制度地基」论）都依赖它。审计维持 Estimate/Low，并要求 CIO 用**区间**而非单点。
- **Reject（作为事实）：Temu「已盈利」**。任何把卖方盈利预测当既成事实的写法都拒绝进入事实层。
- **Reject（作为事实）：做空 E 级指控**。S-18（Grizzly/Blue Orca 核心指控）、H-25 后半（App 用途）拒绝当证据；但其「无分部披露、黑箱」的观察与我方独立结论重合，那部分**披露事实**可用（见硬事实 12）。
- **Downgrade：「无 CFO（自 2018）」**。此说源自 Grizzly（E）经 Bamboo Works（C）转述，`空头`S-01 采用。PDD 确以「财务副总裁」刘珺对外，但「法律意义上无 CFO」未经一手 20-F 高管名录核实，降为 Estimate/Med，作「披露风格」的软信号，不作硬指控。
- **Downgrade：FCF≈OCF ~1,050 亿**。`财务`F-13 声明为 Inference；`估值`指出第三方 stockanalysis 口径 FY2025 FCF 856 亿。两者差约 190 亿，源于对投资类现金流出的处理不同。标为口径分歧，CIO 用 FCF 做估值须给区间（见 Gap）。
- **Pass（保留 Inference）：主站边际资本回报趋于无穷**。基于负营运资本 + 极小固定资产两个 A 级事实，结构上成立，保留 Inference/High——但它是「主营层面」的推断，被 5,270 亿闲置现金稀释后合并 ROE 仅 27%，两者不可混用。

---

## 跨报告冲突（禁止择一当事实，须给区间或标 Gap）

| 冲突项 | 口径 A | 口径 B | 口径 C | 审计处理 |
|--------|--------|--------|--------|----------|
| Temu 2024 GMV | $54B（Bernstein/雪球转述） | $55–66B（TechBuzz） | $70.8B（多家二手/Backlinko） | **Gap/区间 $54–71B**，跨度 >30%，禁止单点 |
| Temu 单均盈亏 | 亏 $6–7/单（Goldman） | 亏 $30/单（WIRED 2023） | 年化亏最高 ~$9.5 亿（推算） | **Gap**，相差 4–5 倍，方向为「亏损」但幅度不可定 |
| Temu 2025 GMV | $40.9B（amzscout） | $80B+（revenuememo） | 目标 800–925 亿美元（晚点/经营） | **Gap/区间**，分歧一倍 |
| Temu CAC | 单笔 ~$5（Goldman） | 转化买家 $45–50（TechBuzz） | — | **Gap**，口径不同不可比 |
| 主站 FCF（FY2025） | ~1,050 亿（≈OCF，`财务`） | 856 亿（stockanalysis） | — | **区间 856–1,050 亿** |
| 国内电商份额 | 网经社 23.6% | Lengow ~19% | USDA GMV 绝对值 | 仅可说「稳居第二、约两成」 |
| de minimis 后美国日活 | −48%（Reuters） | −52%（CNBC） | −58%（PYMNTS） | 方向一致「腰斩」，幅度给区间 |

---

## 跨 Agent 传染点（谁引用了谁的推测）

1. **主站盈利归属链**：`经营`结论（Inference）→ `估值`C-04、SOTP V-07（当准事实做分部加总）→ `护城河`M-01/M-02。**风险**：CIO 若读 `估值`SOTP，会误以为「主站 ≥946 亿经营利润」是已知数。**处置**：全链保持 Inference，SOTP 只作方向。
2. **Temu 单位经济链**：二手卖方/媒体 → `另类`D-05/D-06 ← `经营`E-05/E-06 ← `行业`E-04/E-05 → `护城河`Temu 段、`估值`基准 FCF、`空头`S-04/S-06。**风险**：同一批互相矛盾的估算被四份报告反复引用，产生「多源印证」的错觉，实则同源。**处置**：Estimate/Low，标明同源。
3. **de minimis「腰斩」链**：`另类`D-03/D-04（面板 D）→ `护城河`M-11 → `空头`S-04 → `估值`C-06。方向多源一致，保留 Estimate/方向 Med-High，绝对值不可引。
4. **做空指控链**：`编年史`H-26（E）→ `空头`S-18/S-01。空头已正确隔离为 E 级；审计再确认：CIO 禁止把「间谍软件/垂死/无 CFO」当事实。
5. **净现金占市值 65%**：`财务`F-16/F-17（A）→ `估值`结论/V-08 → `空头`S-11。底层是 Fact，占比与「对现金打折」是 Inference，Pass 但标 Inference。

---

## 未决 Gaps（会改变结论的未知）

见文末「Top Gaps that could change the thesis」。

---

## Evidence Ledger（全表）

| Ledger ID | Origin Agent | Claim | Evidence | Source | Quality | Type (declared) | Type (audited) | Conf. (declared) | Conf. (audited) | Verdict | Notes |
|-----------|--------------|-------|----------|--------|---------|-----------------|----------------|------------------|-----------------|---------|-------|
| L-01 | financial | 总收入 FY22 1,306→FY23 2,476(+90%)→FY24 3,938(+59%)→FY25 4,318 亿(+10%) | 合并利润表 | FY24/FY25 业绩公告(ex99.1) | A | Fact | Fact | High | High | **Pass** | A 级法定披露，可当硬事实 |
| L-02 | financial | 两条收入线：在线营销 FY23–25 1,535/1,979/2,178 亿；交易服务 941/1,959/2,141 亿(FY24 +108%) | 分部收入表 | FY24/FY25 业绩公告 | A | Fact | Fact | High | High | **Pass** | 交易服务爆发含 Temu，但两行合并口径不可再拆 |
| L-03 | financial | FY2025 首次利润下滑：经营利润 946 亿(−13%)、净利 994 亿(−12%) | 利润表 | FY2025 业绩公告 | A | Fact | Fact | High | High | **Pass** | 用户点名核心事实，成立 |
| L-04 | financial | 利息及投资净收益 FY2025 255.8 亿，约占净利 1/4，非主营 | 利润表明细 | FY2025 业绩公告 | A | Fact | Fact | High | High | **Pass** | CIO 算「经营 P/E」须剔除这块 |
| L-05 | financial | 净现金约 5,270 亿（现金+短投 4,223 + 定存/债券 1,047），有息负债归零 | 资产负债表 | FY2025 业绩公告 | A | Fact | Fact | High | High | **Pass** | 用户点名；受限现金 738 亿已正确排除 |
| L-06 | financial | 上市以来零分红、零实质回购，FCF 全沉淀为表内现金 | 现金流量表/权益表 | 各年业绩公告 | A | Fact | Fact | High | High | **Pass** | 用户点名；是「价值陷阱」论的事实底座 |
| L-07 | financial | 占款：应付商家 1,074 亿+保证金 177 亿等逾 2,000 亿无息负债；OCF/NI 3.7x→1.1x | 三表勾稽 | FY2023 20-F + 各年公告 | A | Fact | Fact | High | High | **Pass** | 「占款红利」金额与倍数是 Fact |
| L-08 | financial | 占款红利在枯竭（增速放缓→无息融资增量接近枯竭）；若结算账期被压缩或转负 | OCF/NI 倍数收敛趋势 | `财务`F-11；`护城河`M-04；`空头`S-16 | A | Inference | Inference | High | Med | **Downgrade** | 倍数收敛是 Fact，「枯竭/转负」是前瞻推断，无前瞻数据，Conf 降 Med |
| L-09 | financial | 极致轻资产：PP&E 净值 <总资产 0.3%，无自营存货 | 资产负债表 | FY2025 业绩公告 | A | Fact | Fact | High | High | **Pass** | — |
| L-10 | financial | 利润质量干净：GAAP/Non-GAAP 差异仅 SBC（FY24 98.8/FY25 79.4 亿），无一次性粉饰 | Non-GAAP 调节表 | FY24/FY25 业绩公告 | A | Fact | Fact | High | High | **Pass** | 会计造假角度弱的证据基础 |
| L-11 | financial | FCF≈OCF ~1,050 亿（FY2025） | PP&E<15 亿、D&A 小 | `财务`F-13 | A | Inference | Inference | High | Med | **Downgrade** | 与第三方 856 亿冲突（见 L-12/Gap），CIO 用 FCF 须给区间 |
| L-12 | valuation | FY2025 FCF 第三方口径 856 亿（vs L1 ~1,050 亿） | stockanalysis | `估值`Gaps | C | — | — | — | — | **Gap** | 口径分歧，源于投资类现金流处理不同，标区间 856–1,050 亿 |
| L-13 | financial | ROE 39%(23)/45%(24)/27%(25)，被 5,270 亿闲置现金稀释 | NI÷平均权益 | `财务`F-21 | A | Inference | Inference | Med | Med | **Pass** | 计算基于 A 级；「主营 ROE 远高」是 Inference，不可写成 Fact |
| L-14 | financial | Temu 收入/GMV/盈亏从不单独披露，混入交易服务 | 分部表仅两行 | FY23–25 业绩公告/20-F | A | Fact | Fact | High | High | **Pass** | 这是「非披露」的事实，非对经营真伪的判断 |
| L-15 | financial | 全公司及主站均不披露 GMV，故任何 take rate 为估算 | 2021 起停披 | 历史披露对比 | A | Fact | Fact | High | High | **Pass** | 固定所有货币化率为 Estimate 的根据 |
| L-16 | financial | VIE 合并抵消项 FY2023 达 2,152 亿、关联往来颗粒度低 | 20-F 合并明细 | FY2023 20-F | A | Inference | Inference | Med | Med | **Pass** | 金额是 Fact，「透明度低→审计难」是合理 Inference |
| L-17 | operating | 主站是唯一确定赚钱、贡献集团几乎全部经营利润；Temu 净拖累 | 无分部，合并口径反推 | `经营`结论；`估值`C-04/V-07；`护城河`M-01 | A/D | Fact/Inference | **Inference** | Med | Med | **Downgrade** | **关键传染点**：无分部披露不可核验，禁止当 Fact；SOTP 只作方向 |
| L-18 | operating | 主站综合货币化率 Estimate 2024 ~4.7–4.8%，趋势升 | 卖方研报反推 | `经营`E-01 | D | Estimate | Estimate | Med | Med | **Downgrade** | 可用「方向」，绝对值禁止当 Fact |
| L-19 | operating | 主站 2024 GMV Estimate ~5 万亿元 | Bernstein/雪球转述 | `经营`E-02 | D | Estimate | Estimate | Low | Low | **Downgrade** | 二手；仅量级参考 |
| L-20 | operating/alt/industry | Temu 2024 GMV：$54B vs $55–66B vs $70.8B | 多家二手互相冲突 | `经营`E-05/`行业`E-04/`另类`D-06 | C/D | Estimate | Estimate | Low | Low | **Gap** | **用户点名冲突**；给区间 $54–71B，禁止单点当事实 |
| L-21 | operating/alt | Temu 单均亏损：$6–7(Goldman) vs $30(WIRED) | 卖方/媒体推算冲突 | `经营`E-06/`另类`D-05 | D | Estimate | Estimate | Low | Low | **Gap** | **用户点名冲突**；差 4–5 倍，仅「方向为亏」可用 |
| L-22 | alt/operating | Temu 2025 GMV：$40.9B 到 $80B+/目标 800–925 亿美元 | amzscout / revenuememo / 晚点 | `另类`D-06/`经营`E-05 | D | Estimate | Estimate | Low | Low | **Gap** | 分歧一倍，给区间 |
| L-23 | alt | Temu 获客成本 $5(Goldman)–$50(TechBuzz) | 卖方/媒体口径不一 | `另类`E-07 | D | Estimate | Estimate | Low | Low | **Gap** | 口径不同不可比 |
| L-24 | industry | Temu 2024 美国已盈利 / 2025 整体可盈利（Bernstein/MS） | 卖方预测 | `行业`竞争段/E-05 | C | Estimate | Estimate | Med | Low | **Reject（作事实）** | 卖方预测 + 时点污染（多在关税剧变前后），禁止当既成事实 |
| L-25 | alt | Temu 盈利路径无法被外部独立验证（Inconclusive） | 互相矛盾的估算 | `另类`主张2/D-05 | D | Estimate/Inconclusive | Inconclusive | High（对不可核） | High | **Pass** | 「不可核」这一判断本身成立且重要 |
| L-26 | alt | Temu 全球 MAU 2025-08 峰值 ~5.3 亿、累计下载 >12 亿 | Sensor Tower 转述 | `另类`D-01 | D | Estimate | Estimate | Med | Med | **Pass** | 面板建模，方向可信，绝对值不精确 |
| L-27 | alt | de minimis 后 Temu 美国日活对比 3 月腰斩 −48~58% | Sensor Tower（三口径） | `另类`D-03 | D | Estimate | Estimate | Med-High | Med-High | **Pass** | 多源方向一致；用区间不用单点 |
| L-28 | alt | Temu 低价部分依赖 de minimis 关税套利，非纯供应链效率 | 电商件占中美空运 50–60%、寻租 12 货机 | `另类`主张4/D-07；`护城河`M-10 | C-D | Inference（部分证伪） | Inference | Med-High | Med-High | **Pass** | 物流证据支撑；是对「纯效率」叙事的合理证伪 |
| L-29 | alt | 商业模式转半托管：美国半托管 ~75%、本地抽佣 ~6% | TechBuzz/Ed Sander | `另类`D-08；`经营`E-08 | D | Estimate | Estimate | Med | Med | **Pass** | 方向可信，占比为估算 |
| L-30 | operating | 多多买菜 2024 GMV ~2000 亿→2025 近 3000 亿、份额 ~62% | 晚点 LatePost 转述 | `经营`E-09/E-10 | C | Estimate | Estimate | Med | Med | **Pass** | 媒体口径，方向可信 |
| L-31 | industry | 2024 中国实物电商 13.08 万亿、+6.5%、占社零 26.8% | 国家统计局原文 | stats.gov.cn | A | Fact | Fact | High | High | **Pass** | 「行业 Beta 耗尽」的分母，硬事实 |
| L-32 | industry | 拼多多 2023 超京东成中国第二大电商 | 多源 | Statista/多源 | C | Fact | Fact | High | Med | **Pass** | 定性一致，但份额绝对值仅区间（见 L-33） |
| L-33 | industry | 国内份额：网经社 23.6% / Lengow ~19% / USDA GMV 绝对值 | 三套口径冲突 | `行业`E-01/E-02/E-03 | C/D | Estimate | Estimate | Med/Low | Low | **Gap** | 无官方 GMV，仅可说「约两成、稳居第二」 |
| L-34 | industry | de minimis 取消：对华 2025-05-02、全球 2025-08-29 | Federal Register/CBP/EO | `行业`F-07；`另类`C-04 | A | Fact | Fact | High | High | **Pass** | 用户点名的监管事实，成立 |
| L-35 | industry | 欧盟 DSA 2026-05-28 罚 Temu €2 亿，成瘾设计调查未结 | EC 新闻稿+多家媒体 | `行业`F-08；`空头`S-07 | A/C | Fact | Fact | High | Med | **Pass** | 罚款为 Fact；「最高可 6% 全球营收」为理论上限（Inference） |
| L-36 | industry | PCAOB 2022-12 撤销认定，现无 active 退市风险，风险因子仍保留 | 20-F/PCAOB/SEC | `行业`F-11 | A | Fact | Fact | High | High | **Pass** | 折现率含「尾部保险费」的事实依据 |
| L-37 | industry | 仅退款 2025-04-22 全行业集体取消 | 财经媒体/监管约谈 | `行业`F-10；`另类`C-03 | C | Fact | Fact | High | High | **Pass** | 取消是 Fact；「抹平体验差」是 Inference |
| L-38 | management | 一股一票、B 类股 0；黄峥 24.8%/腾讯 13.8%/高管合计 0.9% | 20-F 主要股东表 | FY24/FY25 20-F | A | Fact | Fact | High | High | **Pass** | 一手核实，治理正面事实 |
| L-39 | management | VIE 杭州爱米由陈磊 86.6%/赵佳臻 13.4% 个人代持；VIE 占收入 45.7%(23)→13.1%(25) | 20-F VIE 章节 | FY24/FY25 20-F | A | Fact | Fact | High | High | **Pass** | 结构性尾部风险的事实依据 |
| L-40 | management | 三权分离（黄峥握约 31% 不开车、两 CEO 持 0.9%、无独立董事长） | 20-F + 6-K | `管理层`M-02/M-03/M-05/M-06 | A | Fact/Inference | Fact | High | Med-High | **Pass** | 持股为 Fact；「约 31% 可影响」含 GP 影响属 Inference |
| L-41 | management | 2024Q2 示警「接受盈利下降」已兑现（FY2025 首次下滑） | 6-K + FY2025 数据 | `管理层`M-15；`编年史`H-32 | A | Fact | Fact | High | High | **Pass** | 「言行一致」的可核样本 |
| L-42 | management | 同业阿里/京东已回购+分红，拼多多为三家唯一零返还 | 公开报道，未逐笔一手核 | `管理层`M-19 | C | Fact | Fact | Med | Med | **Pass** | 定性成立；精确金额未核，作背景 |
| L-43 | valuation | 市价 $84.17 / 市值 $119.81B / P/E(TTM) 8.8x；净现金占市值 ~65% | 第三方报价 | Yahoo/finviz/stockanalysis | C | Fact | Fact | High | High | **Pass** | 市价为 Fact 但源为 C 级；65% 占比是 Inference |
| L-44 | valuation | 反向 DCF 隐含经营现金流永续 −11~−14%（信现金时）；SOTP 主站 10x EBIT ≈9,460 亿 | 自建模型 | `估值`V-03/V-05/V-07 | — | Estimate | Estimate | Med/Low | Low | **Downgrade** | 依赖 r、终值、基准 FCF、主站盈利归属（L-17）等假设，改假设即改结论；只作情景，不作事实 |
| L-45 | short-seller | Grizzly（2023）「间谍软件/垂死欺诈」、Blue Orca（2018）「夸大 GMV」 | 做空报告 | `空头`S-18；`编年史`H-26 | E | 空头指控（非 Fact） | 非 Fact | Low | Low | **Reject（作事实）** | E 级，未经监管/独立坐实；「垂死」已被 FY24 业绩证伪。CIO 禁止当证据 |
| L-46 | short-seller | Google 2023-03 因恶意软件下架 Pinduoduo App；用途（间谍/卖数据）指控 | CNN 报道+安全厂商 | `空头`S-17；`编年史`H-25 | C | Fact（下架）/Inference（用途） | 同 | High/Low | High/Low | **Pass（下架）/ Reject（用途作事实）** | 下架是 Fact；用途未经任何监管定性，禁止当事实 |
| L-47 | short-seller | 「无 CFO（自 2018），仅财务副总裁」 | Grizzly（E）经 Bamboo Works（C）转述 | `空头`S-01 | C | Fact | Estimate | High | Med | **Downgrade** | 未经一手 20-F 高管名录核实；作「披露风格」软信号，不作硬指控 |

---

## Top Gaps that could change the thesis

以下未知项，任何一个的真实值若落在区间某一端，都可能实质改变 CIO 的结论。CIO 必须**显式处理**，不得默认某一端。

1. **Temu 的真实单位经济与分部盈亏（最大 Gap）**。公司零披露；外部对 2024 GMV（$54–71B）、单均盈亏（亏 $6 到 $30）、2025 GMV（$40.9B 到 $80B+）的估算互相冲突且同源。**为什么会改变结论**：估值的反向 DCF 基准 FCF、SOTP 的 Temu 记账、以及「主站盈利 ≥946 亿」的推断全部悬在这个 Gap 上。若 Temu 亏损远超市场假设，合并现金机器成色打折；若已接近盈亏平衡，则空头「制度地基」论被削弱。CIO 必须用**区间 + 情景**，禁止取单点。（关联 L-17/L-20/L-21/L-22/L-24/L-25）

2. **5,270 亿净现金对小股东的可及性（决定 65% 市值该给几折）**。现金是 Fact，但它是人民币、在 VIE + 资本管制下、且公司 7 年零返还。`估值`测算显示估值对「现金是否值面值」最敏感（50% 折价≈抹掉 33% 市值），超过多数经营情景。**为什么会改变结论**：这不是经营问题而是资本配置/治理问题——只要公司启动一次实质性分红或回购，就等于向市场证明现金≈面值，是最大的单一重估开关；反之维持零返还，则「价值陷阱」的折价可长期维持。CIO 须把「现金折价率」作为独立变量显式给区间。（关联 L-05/L-06/L-43/L-44）

3. **主站盈利与货币化的可持续性（利润分母还会不会跌）**。FY2025 已是首次利润下滑，2026Q1 净利再 −15%，卖方由连续大 beat 翻转为连续大 miss；但主站单独利润率、货币化率天花板均**不可核验**（无分部、无 GMV）。**为什么会改变结论**：「8x P/E 便宜」的前提是分母（利润）企稳；若主站货币化触顶叠加生态让利持续，低倍数是「分母还要跌」的领先信号而非安全边际。方向有 A 级利润数据支撑，但主站层面的驱动只能推断。CIO 须区分「集团利润（Fact）」与「主站盈利能力（Inference）」。（关联 L-03/L-08/L-17/L-18）

次级 Gaps（重要但杀伤力略低）：de minimis 取消对 Temu **全球（非美国）**包裹量的量化冲击（只有美国腰斩数据）；FCF 口径分歧（856 vs 1,050 亿）；黄峥退居幕后后对重大资本配置的实际影响力（Unknown）；近年内部人交易披露稀薄，无法系统核验。

> 边界声明：本报告为对抗层审计卷宗，只判证据、不判投资。所有 Temu 相关数字维持 Estimate/Inconclusive，未升格为 Fact；做空 E 级指控未作已证实欺诈。硬事实清单与「禁止当事实清单」供 CIO 显式取用；Top Gaps 须由 CIO 逐条显式处理，不得默认某一端。
