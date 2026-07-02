---
name: "trade-background-check-advanced-community"
description: "外贸商业背调-高级版（社区模板）- 可自定义的完整背调工具，首次使用时自动引导配置产品信息。含7组全量并行采集、搜索语法工具箱、L1/L2/L3完整层级、5平台社媒深度分析、行业知识库内嵌、贸易参考核实、邮箱全量采集。触发词：高级背调、深度背调、全量背调、详细背调"
read_when:
  - 用户明确要求"高级背调""深度背调""全量背调"时
  - 订单金额≥$20,000 需要完整背调时
  - 标准背调结果存疑需要补充验证时
agent_created: true
---

# 外贸商业背调 Skill（高级版 / Advanced v1.2 - 社区模板）

> **本Skill是标准版（v3.0）的全功能升级版社区模板**，基于实战背调经验总结。
> 与标准版的核心区别：**7组全量并行采集（无早期终止）** + **行业知识库内嵌** + **5平台社媒深度分析（含12个月趋势）** + **L1/L2/L3完整层级** + **贸易参考核实（L3）** + **邮箱全量采集** + **补充验证工具箱全量**。
> 
> **⚠️ 首次使用提醒**：检测到您尚未配置产品信息，请先完成配置。
> 
> **配置文件位置**：`user-config.md`
> **配置模板位置**：`user-config-template.md`
> 
> **快速配置步骤**：
> 1. 复制模板文件：`cp user-config-template.md user-config.md`
> 2. 编辑配置文件，填入您的产品信息
> 3. 重新执行背调命令
> 
> 标准版适合快速筛查（~52KB token），高级版适合高风险/大额订单（~100KB token）。
>
> 版本历史：v2.1行业知识库 → v2.2交叉验证+Trade Reference → v2.3社媒分析 → v2.4去重/分层采集/执行摘要 → v2.5软件生态关键词 → v2.6 P0/P1/P2全面修复升级 → v2.7社媒搜索优先 → v2.8 Website Footer Scan → v2.9去重压缩 → v2.10 LED应用产品知识库 → v2.11邮箱采集步骤 → v2.12搜索策略修正 → 高级版v1.0（独立打包全量功能） → 社区模板v1.0（脱敏版）

---

## 配置检查（首次使用）

> ⚠️ **首次使用提醒**：检测到您尚未配置产品信息，请先完成配置。

### 配置文件位置
- 配置文件：`user-config.md`
- 模板文件：`user-config-template.md`

### 快速配置步骤
1. 复制模板文件：`cp user-config-template.md user-config.md`
2. 编辑配置文件，填入您的产品信息
3. 重新执行背调命令

### 配置内容
- 产品品牌信息（含品牌别名、产品线、应用场景）
- 网站与域名配置（官网、子域名、产品页面URL模式、目录链接）
- 产品型号与目录配置（核心型号、产品系列、认证编号、文档文件名）
- 营销与展会品牌露出（品牌口号、展会参与、宣传视频、OEM/白牌品牌）
- 社媒账号与数字资产（LinkedIn/Facebook/YouTube等平台链接）
- 竞品品牌信息
- 软件生态信息
- 市场数据来源
- 产品优势配置

---

## 使用场景

1. **大额订单**（预估≥$20,000）需要完整背调
2. **标准背调结果存疑**（交叉验证发现矛盾）
3. **新市场开拓**（非洲/南亚/拉美等不熟悉的市场）
4. **竞品深度对标**（需要完整行业知识库支持）
5. 用户明确说"**高级背调**""**深度背调**""**全量背调**"

> ⚠️ **Token 消耗提示**：高级版约100KB（~1800行），每次执行消耗大量 token。请确认有必要再使用。

---

## 核心原则（5条铁律）

### 铁律1：同名实体必须先隔离，再核实；不同国同名实体绝不混入报告
同名不同国的现象极其常见（如Ousseynou Ciss同时存在于冈比亚和西班牙）。
**操作**：先通过 `公司名 + 国家` 精准锁定，再开始数据采集。不做模糊搜索。
**铁律**：搜索中发现其他国家/地区的同名实体（如新加坡/美国的同名公司），与目标公司完全无关，**绝不在报告中展示其任何信息**，以免误导。仅在报告"同名实体隔离"部分注明"已排除X国同名实体"，不展示其详情。

### 铁律2：联系人≠公司，LinkedIn查人比查公司更重要
公司可能有官网无实质，但个人LinkedIn能暴露真实背景。
**操作**：LinkedIn个人主页优先于企业主页。

### 铁律3：海关数据是B2B背调的黄金证据
无论公司网站多简陋，海关记录不会说谎。
**操作**：无海关记录的进口商 ≠ 不可信，但有海关记录的进口商 = 经营真实性有据可查。

### 铁律4：找不到信息是信号，不是失败
信息空白本身就是情报。
**操作**：区分"找不到"和"不存在"，输出"无公开信息"结论，并给出降级执行策略。

### 铁律5：制裁名单必查，合规底线不可破
任何客户在建立商业关系前，必须排除制裁风险。
**操作**：Step 1锁定对象后立即执行制裁名单快速核查（组0），发现命中则终止背调，输出"制裁风险"结论。

---

## 执行流程（5步）

```
Step 1  →  锁定调研对象（接收信息 + 同名实体隔离 + 选择采集层级L1/L2/L3）
Step 2  →  全量并行数据采集（7组全部执行，无早期终止）
Step 3  →  交叉验证（6组三方比对 + 矛盾自动触发动作）
Step 4  →  按7大模块整理信息（含执行摘要 + 背调完整度自评 + 邮箱专项）
Step 5  →  输出背调报告 + 邮箱清单 + 3条核心跟进建议 + 竞品对标快捷输出
```

> **与标准版区别**：Step 2 的7组全部执行（无漏斗式门控终止），行业知识库内嵌（无需额外加载），社媒分析全量执行（5平台+12个月趋势）。

---

## Step 1：锁定调研对象（接收任务）

### 必须确认的信息

| 信息类型 | 优先级 | 说明 |
|----------|--------|------|
| **目标公司名** | 必须 | 英文/当地语言全称 |
| **所在国家/城市** | 必须 | 精确到城市 |
| **联系人姓名** | 推荐 | 可关联LinkedIn核查 |
| **联系方式** | 推荐 | 邮箱/电话/平台截图 |
| **接触来源** | 推荐 | 展会/平台/推荐/主动开发，影响调查侧重点 |
| **预估订单金额** | 推荐 | 高级版默认L2，≥$20,000升级L3 |

### 同名实体隔离（如果发现多个匹配）

1. 用 `公司名 + 国家` 做精确搜索
2. 用 `联系人姓名 + 公司名 + 国家` 三词搜索
3. 在报告开头单独标注"调研对象识别"，防止混淆
4. **不同国同名实体处理**：发现其他国家存在同名公司时，仅注明"已排除X国同名实体"，**绝不在报告中展示其任何详情**

### 降级策略：用户只给了姓名，没有公司名

1. `姓名 + 国家 + 业务关键词` 搜索
2. LinkedIn直接搜索该姓名
3. 平台反查（用户若提供截图，从邮箱/电话反推）
4. 若全无匹配，输出"公开数据空白"结论，进入降级背调模式

### 采集层级决策（高级版默认L2，金额≥$20,000自动L3）

| 层级 | 触发条件 | 执行内容 | 适用场景 |
|------|---------|---------|----------|
| **L1 基础层** | 所有背调必执行 | 组0制裁 + 组1基础 + 组2 LinkedIn + 组3海关 | 所有客户 |
| **L2 标准层** | 高级版默认 | L1 + 组4口碑 + 组5社媒（全量）+ 组6软件生态 + 组7邮箱 | 有线上存在的中小客户 |
| **L3 深度层** | 订单≥$20,000 或交叉验证发现高矛盾 | L2 + Archive.org + 街景 + Bigspy + Wappalyzer + 贸易参考核实 | 大额订单 / 高风险客户 |

> 高级版**默认从L2开始执行全部7组**，L3根据金额/矛盾自动触发。

---

---

## 搜索语法工具箱：背调与联系人开发专用语法（Step 1.5）

> **核心理念**：高命中率不在于知道多少运算符，而在于"约束条件 × 目标特征"的精确交叉。每叠加一个约束淘汰噪音，每叠加一个特征锁定信号。
> **使用时机**：Step 2 的7组采集开始前，先对照本工具箱，为每组采集预选最优语法组合。下方 D 表直接给出每组推荐的语法 → 降级语法映射。

### A. 背调场景：从公司名到关键情报的5条黄金路径

#### A1. 强制匹配 + 文件类型锁定（命中率最高的组合）

```
"公司名" filetype:pdf site:公司官网                        ← 官网域内PDF
"公司名" filetype:pdf                                     ← 全局PDF
"公司名" filetype:pdf intitle:annual | intitle:financial | intitle:report
"公司名" filetype:ppt | filetype:pptx                     ← 公司PPT（常含组织架构）
"公司名" filetype:xls | filetype:csv                      ← 贸易/名单数据
```

**为什么有效？** PDF 通常是官方文档（年报/手册/证书），未被 SEO 索引但 Google 能爬。PPT 文件常含管理层名单和部门结构——官网上反而看不到。

#### A2. 政府/协会/第三方数据库穿透

```
site:gov.* "公司名"                                       ← 进出口备案/招标/海关
site:org.* "公司名"                                       ← 行业协会会员名录
"公司名" site:alibaba.com | site:tradekey.com | site:globalsources.com
```

#### A3. 负面信号筛查（背调最易忽略的一环）

```
"公司名" fraud | scam | complaint | "bad experience"
"公司名" lawsuit | litigation | bankruptcy
"公司名" "sanctions list" | "blacklist" | "warning"
```

> 找不到 = 好消息；一旦命中 = 省一笔坏账。

#### A4. 基于地理位置的当地情报

```
"公司名" site:.ae     ← 阿联酋本地域
"公司名" site:.de     ← 德国本地域
"公司名" site:.br     ← 巴西本地域
"公司名" intitle:news | intitle:press | intitle:media
```

> ccTLD 搜索结果携带当地媒体/论坛/合作伙伴信息，英文全局搜索看不到。

#### A5. B2B平台交叉比对（一鱼多吃）

```
site:tradekey.com "公司名"
site:exportersindia.com "公司名"
site:ec21.com "公司名"
site:made-in-china.com "公司名"
```

> 只在单一平台存在且与其他来源信息矛盾 → 异常信号，应在报告中标注。

---

### B. 联系人挖掘场景：从公司到决策人的精确锁定

#### B1. LinkedIn 精确钓鱼（替代付费 Sales Navigator 的核心手法）

```
site:linkedin.com/in/ "公司名" procurement | purchasing | buyer
site:linkedin.com/in/ "公司名" CEO | "Managing Director" | Founder | Owner
site:linkedin.com/in/ "公司名" "职位关键词"
```

> **关键技巧**：`/in/` 只锁个人主页，不加则返回公司页、招聘帖、营销内容 → 信噪比崩塌。

#### B2. 邮箱格式破解——先还原再搜

```
"@公司域名" site:公司官网                                  ← 官网找邮箱痕迹
"@公司域名" filetype:pdf                                   ← PDF中常含员工邮箱
"@公司域名" intext:"procurement" | intext:"purchasing"     ← 采购相关文件中找
```

#### B3. 邮件 × 职位交叉（联系人开发的杀手锏）

```
"@公司域名" "procurement manager"
"@公司域名" "purchasing director"
"@公司域名" CEO | "general manager"
"@公司域名" import | export | international
```

> **为什么比直接搜名字靠谱？** 名字会变（离职/升迁），但 `@公司域名` 持久。用职位框定当前岗位的人。

#### B4. 多平台决策人画像（免费替代付费服务）

```
site:twitter.com "公司名" founder | CEO | director
site:facebook.com "公司名" "works at" | procurement
site:crunchbase.com "公司名"
site:zoominfo.com "公司名"
site:rocketreach.co "公司名"
```

> Crunchbase/ZoomInfo/RocketReach 聚合分散在多个渠道的联系人数据。用 `site:` 限定等于白嫖其结构化预览。

#### B5. 展会/名录/电话直接定位

```
"公司名" intitle:"contact" | intitle:"about" | intitle:"team"
site:exhibition.com | site:tradefair.com "公司名" contact
"公司名" phone | "tel:" | "phone:" intext:"+971" | intext:"+49"
```

---

### C. 运算符速查卡（按搜索意图选择）

| 意图 | 首选运算符 | 示例 |
|---|---|---|
| 找公司官方文件 | `"公司名" filetype:pdf` | `"TechNova" filetype:pdf` |
| 只在官网找 | `site:域名 关键词` | `site:technova.com procurement` |
| 排除干扰 | `-关键词` | `-job -career -招聘` |
| 标题必须含 | `intitle:关键词` | `intitle:"annual report"` |
| URL必须含 | `inurl:关键词` | `inurl:about` |
| 模糊位置补全 | `*` 通配 | `"*@company.com"` |
| 多选一 | `\|` (OR) | `buyer \| procurement \| purchasing` |
| 数字范围 | `..` | `"revenue" "$10..$100 million"` |
| 发现同类网站 | `related:域名` | `related:competitor.com` |
| 看缓存旧版 | `cache:URL` | `cache:company.com/team` |

---

### D. 搜索语法 × 7组采集对应表

> **使用方法**：Step 2 执行每组采集前，对照此表选择首选语法。首选无效时立即降级到阶梯备选。

| 采集组 | 首选语法组合 | 首选无效时的降级备选 |
|---|---|---|
| **组1 基础搜索** | `"公司名" "国家"` ← 双引号精确锁定 | `公司名 国家` ← 去引号扩面 |
| **组2 LinkedIn** | `site:linkedin.com/in/ "公司名"` | `"人名" "公司名" LinkedIn` |
| **组3 海关** | `site:volza.com "公司名"` | `"公司名" import HS编码` |
| **组4 口碑** | `"公司名" fraud \| scam \| complaint` | `"公司名" review` |
| **组5 社媒** | Footer Scan 优先 → `site:facebook.com "公司名"` | `"公司名" Facebook` |
| **组6 软件生态** | `"公司名" filetype:pdf intitle:software \| intitle:OS` | `"公司名" "[YOUR_OS_NAME]" \| "Bytello" \| "myViewBoard"` |
| **组7 邮箱** | `"@公司域名"` ← 直接搜域名捕获所有曝光邮箱 | `"公司名" email` |

---

## Step 2：全量并行数据采集（7组全部执行，无早期终止）

> **核心区别（vs 标准版v3.0）**：标准版使用漏斗式3阶段门控（查不到就停），高级版**7组全量并行执行**，确保不遗漏任何信息。Token消耗高，但信息完整度最高。

### 组0：制裁名单快速核查（所有背调必执行，Step 1第一步）

> **合规底线**：在开始任何数据采集之前，先排除制裁风险。发现命中则立即终止背调。

**核查来源（3个免费公开数据库）**：

| 来源 | 网址 | 核查内容 |
|------|------|---------|
| **OFAC SDN List** | ofac.treasury.gov/sanctions-programs-and-country-information | 美国财政部特别指定国民名单（个人+实体） |
| **EU Sanctions Map** | webgate.ec.europa.eu/fsd-mf-furniture/sanctions | 欧盟统一制裁名单 |
| **UN Security Council** | scsanctions.un.org | 联合国安理会制裁名单 |

**操作步骤**：
1. 打开上述3个网站，分别搜索目标公司名 + 联系人姓名
2. 注意搜索变体：公司全称 / 简称 / 别名（如 Ltd → Limited, GmbH → AG）
3. 记录核查结果

**判断规则**：

| 核查结果 | 操作 |
|---------|------|
| 3个名单均未命中 | ✅ 通过，继续正常背调流程 |
| 1-2个名单无数据/无法访问 | ⚠️ 部分核查，在报告中标注"未完成全量制裁核查"，建议通过第三方合规工具补充 |
| 任一名单命中 | 🚫 **立即终止背调**，输出"制裁风险"结论 |
| 名单中有相似但非完全匹配的实体 | ⚠️ 标注"疑似关联"，在报告中列出匹配实体信息供用户人工判断 |

---

### 组1：基础信息搜索（4条并行｜L1起执行）

> **核心原则**：拿到公司名后，首要验证顺序为：公司名+国家 → 公司名+人名 → 公司名+邮箱 → 公司名+行业。

```
"[公司名]" + [国家]                                   ← 首要：确认公司是否在该国存在
"[公司名]" + [联系人名]                                ← 首要：验证联系人与公司的关联
"[公司名]" + [邮箱/邮箱域名]                           ← 首要：验证邮箱归属
"[公司名]" + [行业/产品关键词]                         ← 首要：验证公司业务真实性
```

**操作要点**：
1. 上述4条搜索是**必须首先执行**的核心验证
2. 每条搜索结果中，重点关注：是否有匹配的公司注册信息、官网、业务记录
3. 若4条搜索均无任何匹配 → 标注"基础验证未通过"，但**继续后续组采集**（高级版不终止）
4. **🚨 东欧市场特殊规则（v1.1 新增）**：波兰/捷克/匈牙利/罗马尼亚公司的第1条搜索（公司名+国家）结果中，**优先点击KRS/注册数据库链接**而非官网。这些国家的注册数据公开透明，直接从KRS提取法人姓名/注册地址/NIP，比从官网找About页高效5倍。

---

### 组2：LinkedIn核查（4条并行｜L1起执行）

> **核心原则**：LinkedIn 是 B2B 背调最重要的数据源之一。`人名+公司名` 在 LinkedIn 上通常可以找到有效数据，绝不能轻言"LinkedIn无数据"。

```
"[联系人姓名]" + "[公司名]" + LinkedIn                  ← 优先：人名+公司名直接搜索
site:linkedin.com/in "[联系人姓名]" [国家]               ← 精准：限制在LinkedIn个人页
site:linkedin.com/company "[公司名]" [国家]              ← 精准：限制在LinkedIn企业页
"[联系人姓名]" + [公司名] + [国家] + profile             ← 补充：Google搜索LinkedIn个人档案
```

**操作要点**：
1. 第1条搜索（人名+公司名+LinkedIn）是最关键的一条
2. 若 site:linkedin.com 搜索受限，务必用 Google/Bing 搜索 `"人名" "公司名" LinkedIn` 作为替代
3. 如果首次搜索无结果，尝试：姓名变体、公司名缩写/简称、去除JSC/Ltd后缀重搜
4. 找到LinkedIn个人页后，重点提取：当前职位、在职时长、过往经历、教育背景、联系人数量

---

### 组3：海关数据查询（3条并行｜L1起执行）

```
site:volza.com "[公司名]"
site:tradedata.pro "[公司名]"
"[公司名]" + import + [产品类别/HS编码]
```

> 💡 **关键判断**：无海关记录 → 不直接否定，但需标注"经营真实性待核实"；有记录 → 提取HS编码、原产国、供应商、贸易量级。

> ⚠️ **小公司处理**：如果组1已确认公司规模极小（SOHO/个人），仍执行搜索但标注"小公司可能无海关记录"。

---

### 组4：口碑与域名（2条并行｜L2及以上执行）

```
"[公司名]" + review / scam / fraud / complaint
"[公司名]" + domain / whois / website
```

**补充操作**（L2及以上）：
- WHOIS查询：用 `whois [域名]` 或网页工具查询域名注册日期、注册人、到期日
- 官网内容深度分析：用 WebFetch 抓取官网，提取 About Us/About/Company 页面的成立年份、团队规模、业务范围

---

### 组5：社媒活跃度分析（全量执行｜L2及以上执行）

> **高级版全量执行**：5平台全量搜索 + 浏览 + 12个月发帖趋势表。**无"不满足条件就跳过"规则**。

#### 5.0 Website Footer Scan（Tier 0，优先执行）

> **策略：先扫官网 → 提取社媒链接 → 缺失平台再搜索。**

用 WebFetch 抓取客户官网首页，Prompt：提取所有指向 Linkedin.com、Facebook.com、YouTube.com、Instagram.com、Twitter.com/x.com 的 `<a>` 标签链接。

**结果处理**：

| footer 提取结果 | 动作 |
|---------------|------|
| 提取到 1 个或多个平台链接 | → 该平台跳过 5.1 Step A 搜索，直接进入 5.1 Step B 浏览 |
| 对应平台未提取到 | → 进入 5.1 Step A 搜索发现 |
| 官网无法访问（Cloudflare/403等) | → 全部 5 平台进入 5.1 Step A 搜索发现 |

#### 5.1 社媒账号发现与浏览（搜索优先 → 确认后浏览，至少覆盖LinkedIn + Facebook）

**Step A：搜索发现（并行执行，5条搜索）**

```
"[公司名]" + Facebook
"[公司名]" + LinkedIn
"[公司名]" + YouTube
"[公司名]" + Instagram
"[公司名]" + Twitter / X
```

**Step B：主页浏览（仅对 Step A 确认存在的账号执行）**

使用 WebFetch 或浏览器工具访问已确认的社媒页面，提取：账号URL / 粉丝数 / 近12月总发帖数 / 最近发帖日期 / 内容类型 / 互动水平

#### 5.2 12个月发帖趋势判断

统计每个日历月（或近似月份）的发帖数量，绘制月度趋势表（在报告中输出）。

#### 5.3 发帖活跃度评级（唯一定义）

| 评级 | LinkedIn | Facebook | YouTube | Instagram | Twitter/X |
|------|---------|----------|---------|-----------|------------|
| 🔥 极活跃 | ≥8帖/月 | ≥15帖/月 | ≥4视频/月 | ≥10帖/月 | ≥20帖/月 |
| ✅ 活跃 | 3-7帖/月 | 5-14帖/月 | 1-3视频/月 | 3-9帖/月 | 5-19帖/月 |
| 🟡 低活跃 | 1-2帖/月 | 1-4帖/月 | <1视频/月 | 1-2帖/月 | 1-4帖/月 |
| 🔴 休眠 | 0帖/月 | 0帖/月 | 0视频/月 | 0帖/月 | 0帖/月 |
| ⬛ 无账号 | 无账号 | 无账号 | 无账号 | 无账号 | 无账号 |

#### 5.4 综合社媒活跃度结论

基于各平台数据，输出一句话判断（上升/稳定/下降/波动/无社媒存在）。

---

### 组6：Cloud/软件生态关键词采集（L2起执行，全量执行）

**执行条件**（满足任一即执行，高级版默认全量执行）：
1. 客户是教育行业的学校/经销商/集成商
2. 客户网站/社媒提到 interactive display / smart board / IFP / digital signage / LED
3. 客户是AV系统集成商或IT解决方案提供商

**操作流程（3步）**：

#### 6.1 Cloud/OS识别搜索

```
"operating system" OR "smart OS" OR "Android OS" OR "education OS" + [公司名]
"cloud platform" OR "cloud management" OR "device management" OR "DMS" OR "MDM" + [公司名]
"AI" OR "artificial intelligence" OR "AI teaching" OR "AI whiteboard" OR "AI assistant" + [公司名]
"OEM" OR "ODM" OR "CKD" OR "white label" OR "brand customization" + [公司名]
```

**识别目标品牌关键词**（请根据您的配置文件替换占位符）：

| 品牌信号 | 搜索词 |
|---------|-------|
| [YOUR_BRAND]生态 | "[YOUR_OS_NAME]" OR "[YOUR_WHITEBOARD_APP]" OR "[YOUR_FILE_MANAGER]" OR "[YOUR_SCREEN_RECORDER]" OR "[YOUR_BRAND]" + "software" OR "OS" |
| Bytello/Seewo | "Bytello OS" OR "Bytello Class" OR "Bytello DMS" OR "Seewo" |
| [COMPETITOR_T1_1] | "[COMPETITOR_T1_1_SOFTWARE]" |
| [COMPETITOR_T1_2] | "[COMPETITOR_T1_2_SOFTWARE]" |
| [COMPETITOR_T2_1] | "[COMPETITOR_T2_1_SOFTWARE]" |
| Promethean | "ActivPanel" OR "ActivInspire" OR "ActivSync" |
| [COMPETITOR_T2_2] | "[COMPETITOR_T2_2_SOFTWARE]" |

#### 6.2 AI功能认知水平评估

| 认知等级 | 识别信号 | 谈单策略 |
|---------|---------|---------|
| 🟢 高认知（主动提AI需求） | 客户社媒/网站主动提到AI lesson planning、AI assistant | 直接对标[YOUR_BRAND] AI全功能 |
| 🟡 中认知（被动了解） | 客户知道AI但仅限于基础功能 | 从[YOUR_WHITEBOARD_APP] AI白板切入 |
| 🔴 低认知（无AI概念） | 客户网站无任何AI相关关键词 | 不主动强推AI功能 |

#### 6.3 软件生态对标评估

根据6.1-6.2的搜索结果，对照行业知识库中的速查表输出客户软件生态评估。

---

### 组7：邮箱采集（L1起执行，全量执行）

> **核心目标**：为客户写开发信提供尽可能多的邮箱（目标≥10个）。

#### 7.1 已确认邮箱采集（5条并行搜索）

```
"[公司名]" + email OR "@" OR "contact" OR "kontakt"
"[公司名]" + site:linkedin.com + email
"[公司名]" + site:rocketreach.co OR site:6sense.com
"[公司名]" + NIP OR KRS + email（欧洲公司）
"[联系人名]" + email OR "@" + [公司名]
```

#### 7.2 MX记录验证

通过 `nslookup -type=MX [域名]` 查询MX记录，确认邮箱格式和服务器类型。

#### 7.3 人名邮箱推理

基于7.1采集的人名 + 7.2确认的邮箱格式，按优先级推理邮箱。

#### 7.4 功能邮箱推理

根据客户官网/社媒识别出的业务部门，推理对应的功能邮箱。

#### 7.5 社交媒体私信渠道

必查平台：LinkedIn个人页 → Facebook企业页 → Instagram DM → WhatsApp → 官网联系表单

#### 7.6 邮箱验证建议

免费验证工具：Hunter.io（25次/月）、ZeroBounce（100次/月）、NeverBounce（1000次/月试用）、Snov.io（50次/月）

#### 7.7 邮箱采集输出格式

在背调报告中新增 **📧 邮箱挖掘专项** 模块，包含4张表格（已确认邮箱/推理人名邮箱/功能邮箱/社媒私信渠道）。

---

### 辅助搜索（按需触发）

| 触发条件 | 搜索内容 |
|----------|----------|
| 公司有官网 | WHOIS + 域名年龄 + 网站内容深度分析 |
| 公司有Facebook | 搜索 `site:facebook.com "[公司名]" reviews` |
| 公司有Google Business | Google Maps搜索地址，查看街景和评价 |
| 公司在东南亚/南亚 | Google搜索"`[公司名] + [城市] + directory`" |
| 联系人无公司归属 | LinkedIn直接搜姓名 + 该城市/国家 |
| 公司在非洲 | Google Maps查地址 + 当地黄页网站 |
| 核实竞品同行 | Google搜索"`[产品关键词] + [国家] + distributor/supplier`" |

---

### 市场背景补充搜索（高级版默认执行，按需展示）

> **高级版原则**：市场背景数据**默认采集**，但**仅在非常见国家（非洲小国/中亚/拉美）时展示在报告中**。东南亚/欧美/日韩等用户熟悉的市场，**采集但不展示**，仅当用户明确要求时展示。

| 市场 | 采集 | 展示条件 |
|------|------|---------|
| 东南亚 | ✅ | 仅用户要求时 |
| 非洲 | ✅ | 默认展示 |
| 南亚 | ✅ | 默认展示 |
| 中东 | ✅ | 默认展示 |
| 拉美 | ✅ | 默认展示 |
| 欧美/日韩 | ✅ | 仅用户要求时 |

**采集内容**：
- 目标市场GDP、人口、主要进口来源
- Interactive Display/LED市场需求规模（CAGR）
- 进口关税（HS 8528）、VAT税率
- 外汇管制情况
- 主要港口/物流信息
- 当地竞品分析

---

### 补充验证工具箱（5个免费工具，L3层级触发）

> 以下工具用于补充基础搜索无法覆盖的维度，全部有免费版本。

#### 工具1：Similarweb — 客户网站流量与营销分析

**用途**：判断客户的线上营销投入规模、主要市场来源、流量渠道结构。
**操作步骤**：打开 `similarweb.com`，输入客户官网域名，提取：月访问量、流量来源构成、主要市场国家、跳出率。

#### 工具2：Archive.org Wayback Machine — 网站历史快照

**用途**：验证客户真实从业年限，发现业务转型历史。
**操作步骤**：打开 `archive.org/web/`，输入客户官网域名，点击"Browse History"查看历史快照时间线，提取：最早存档日期、快照频率、内容变迁。

#### 工具3：Google Maps 街景 — 实体地址验证

**用途**：验证客户办公地址的真实性、公司规模、营商环境。
**操作步骤**：在Google Maps搜索客户注册地址，切换到 Street View 街景模式，核查：地址是否存在、建筑外观、周边环境、公司招牌是否可见。

#### 工具4：Bigspy — 社媒广告情报

**用途**：监控客户在Facebook/Instagram/Twitter的广告投放，判断营销预算。
**操作步骤**：打开 `bigspy.com`，搜索客户公司名或域名，查看是否有投放记录：广告类型、投放平台、广告文案和着陆页。

#### 工具5：Wappalyzer — 网站技术栈分析

**用途**：判断客户网站的专业程度和营销工具投入。
**操作步骤**：安装Wappalyzer浏览器插件，访问客户官网，查看检测到的技术栈：Google Analytics、Google Tag Manager、Facebook Pixel、LinkedIn Insight Tag、WordPress/Shopify、SSL证书。

---

### 贸易参考核实（L3层级触发，高级版全量执行）

> **高级版原则**：当订单金额≥$20,000 或交叉验证发现高矛盾时，执行贸易参考核实。

**操作步骤**：
1. 在背调报告中提取客户提到的现有供应商/合作伙伴
2. 用 `供应商名 + 国家 + review / feedback` 搜索
3. 尝试通过 LinkedIn 联系该供应商的对接人，核实与客户的交往历史
4. 若客户提供了贸易参考人（Trade Reference），用 `参考人姓名 + 公司名 + 国家` 搜索，验证真实性
5. 输出"贸易参考核实结论"小节

**电话核实话术模板**（仅当邮件核实无果时）：

```
Hello, this is [Your Name] from [Your Company].

We are considering establishing a business relationship with [Customer Company], and they provided your contact as a trade reference.

Could you please share your experience working with them? Specifically:
1. How long have you been working with them?
2. What is their typical payment behavior?
3. Would you recommend them as a reliable business partner?

Thank you for your time.
```

---

## Step 3：交叉验证（6组三方比对 + 矛盾自动触发动作）

> **核心逻辑**：将 Step 2 采集的数据按6组进行三方比对，发现矛盾时自动触发升级动作。

### 交叉验证分组

| 验证组 | 比对内容 | 矛盾信号 |
|--------|---------|---------|
| **组A：公司真实性** | 官网 vs 注册数据 vs LinkedIn | 地址不符/规模矛盾/成立年份冲突 |
| **组B：联系人身份** | LinkedIn vs 公司官网 vs 邮箱域名 | 职位不符/在职时间矛盾/邮箱不匹配 |
| **组C：贸易记录** | 海关数据 vs 官网产品 vs B2B平台 | HS编码不符/贸易量级矛盾/供应商冲突 |
| **组D：口碑信誉** | 搜索结果 vs 评价平台 vs 社媒评论 | 负面信息集中/评价异常/投诉记录 |
| **组E：社媒活跃** | 各平台数据 vs 官网声明 vs 行业对标 | 活跃度与规模不符/内容质量异常 |
| **组F：软件生态** | 官网声明 vs 社媒提及 vs 行业知识库 | 软件功能虚标/竞品关系矛盾 |

### 矛盾自动触发动作

| 矛盾等级 | 触发条件 | 自动动作 |
|---------|---------|---------|
| **高矛盾** | 3组以上出现矛盾信号 | 自动升级到L3层级，执行补充验证工具箱 |
| **中矛盾** | 2组出现矛盾信号 | 在报告中标注"需人工核实"，建议电话确认 |
| **低矛盾** | 1组出现矛盾信号 | 在报告中标注"轻微不一致"，记录详情 |

---

## Step 4：报告整理（7大模块）

### 模块1：执行摘要
- 背调目标公司基本信息
- 背调完整度自评（L1/L2/L3完成情况）
- 核心发现（3-5条）
- 风险等级评估（高/中/低）
- 建议行动方案

### 模块2：公司背景
- 注册信息（公司名、注册号、注册地址、成立年份）
- 股权结构（如有）
- 管理团队（LinkedIn提取）
- 业务范围与产品线

### 模块3：贸易记录
- 海关数据摘要（HS编码、贸易量级、主要供应商）
- B2B平台存在情况
- 贸易伙伴分析

### 模块4：信誉评估
- 搜索结果中的负面信号
- 评价平台评分与评论
- 投诉记录与解决情况

### 模块5：社媒分析
- 各平台存在情况
- 12个月发帖趋势表
- 活跃度评级
- 内容类型分析

### 模块6：软件生态
- 当前使用的软件/OS识别
- AI功能认知水平
- 竞品对标分析
- 差异化卖点建议

### 模块7：邮箱挖掘专项
- 已确认邮箱表格
- 推理人名邮箱表格
- 功能邮箱表格
- 社媒私信渠道表格
- 邮箱验证建议

---

## Step 5：输出与跟进建议

### 背调报告输出
- 完整背调报告（Markdown格式）
- 邮箱清单（可直接导入邮件系统）
- 风险等级评估

### 3条核心跟进建议
基于背调结果，提供3条具体、可执行的跟进建议。

### 竞品对标快捷输出
基于行业知识库，提供竞品对标分析表格，支持快速谈单。

---

## 行业知识库（内嵌）

> **使用说明**：以下知识库为通用框架，请根据您的配置文件（`user-config.md`）中的产品信息进行替换。

### Interactive Display 行业全景

**产品类别**：
- Interactive Flat Panel Display (IFPD)
- Interactive Whiteboard (IWB)
- Digital Signage
- LED Display

**主要应用场景**：
- 教育（K-12、高等教育）
- 企业会议
- 商业展示
- 医疗
- 政府

**技术趋势**：
- AI集成（智能白板、语音助手、自动批改）
- 云平台管理（设备管理、内容分发）
- 4K/8K超高清
- 触控技术（红外、电容、电磁）
- 操作系统定制化

### 竞品分层框架

**T1级（国际品牌）**：
- [COMPETITOR_T1_1]
- [COMPETITOR_T1_2]
- [COMPETITOR_T1_3]
- [COMPETITOR_T1_4]

**T2级（中国品牌）**：
- [COMPETITOR_T2_1]
- [COMPETITOR_T2_2]
- [COMPETITOR_T2_3]
- [COMPETITOR_T2_4]

**LED显示屏竞品**：
- [COMPETITOR_LED_T1]
- [COMPETITOR_LED_T2]
- [COMPETITOR_LED_T3]

### 软件生态对标表

| 维度 | [YOUR_BRAND] [YOUR_OS_NAME] | Bytello OS (Seewo) | myViewBoard ([COMPETITOR_T1_1]) | EZWrite ([COMPETITOR_T1_2]) | [COMPETITOR_T2_1] |
|------|---------------------------|-------------------|--------------------------------|----------------------------|-------------------|
| 操作系统 | [YOUR_OS_NAME] | Bytello OS | Android/Linux | Android/Linux | Android/Linux |
| 白板应用 | [YOUR_WHITEBOARD_APP] | Bytello Class | myViewBoard | EZWrite | [COMPETITOR_T2_1_SOFTWARE] |
| 文件管理 | [YOUR_FILE_MANAGER] | Bytello File | myViewBoard File | X-Sign | [COMPETITOR_T2_1_SOFTWARE] |
| 录屏工具 | [YOUR_SCREEN_RECORDER] | Bytello Record | myViewBoard Record | - | [COMPETITOR_T2_1_SOFTWARE] |
| 截图工具 | [YOUR_SCREENSHOT_TOOL] | Bytello Screenshot | myViewBoard Screenshot | - | [COMPETITOR_T2_1_SOFTWARE] |
| 批注工具 | [YOUR_ANNOTATION_TOOL] | Bytello Annotation | myViewBoard Annotation | - | [COMPETITOR_T2_1_SOFTWARE] |
| AI功能 | [YOUR_BRAND] AI | 无 | 有限 | 有限 | 有限 |
| 云平台 | [YOUR_BRAND] Cloud | Bytello DMS | myViewBoard Cloud | - | [COMPETITOR_T2_1_SOFTWARE] |
| OEM支持 | 支持 | 不支持 | 不支持 | 不支持 | 不支持 |

### 产品优势配置（请根据您的配置文件替换）

**核心优势（最多10个）**：
1. [ADVANTAGE_1_TITLE]：[ADVANTAGE_1_DESC]
2. [ADVANTAGE_2_TITLE]：[ADVANTAGE_2_DESC]
3. [ADVANTAGE_3_TITLE]：[ADVANTAGE_3_DESC]
4. [ADVANTAGE_4_TITLE]：[ADVANTAGE_4_DESC]
5. [ADVANTAGE_5_TITLE]：[ADVANTAGE_5_DESC]

---

## 配置验证

在执行背调前，请验证配置文件是否完整：

```bash
# 验证配置文件是否存在
if [ -f "user-config.md" ]; then
    echo "✅ 配置文件存在"
    # 验证关键配置项
    if grep -q "YOUR_BRAND" user-config.md; then
        echo "✅ 品牌信息已配置"
    else
        echo "❌ 品牌信息未配置，请编辑 user-config.md"
    fi
    
    if grep -q "YOUR_DOMAIN" user-config.md; then
        echo "✅ 网站域名已配置"
    else
        echo "⚠️ 网站域名未配置（可选）"
    fi
    
    if grep -q "YOUR_PRODUCT_MODELS" user-config.md; then
        echo "✅ 产品型号已配置"
    else
        echo "⚠️ 产品型号未配置（可选）"
    fi
    
    if grep -q "YOUR_SUBDOMAINS" user-config.md; then
        echo "✅ 子域名已配置"
    else
        echo "⚠️ 子域名未配置（可选）"
    fi
    
    if grep -q "YOUR_BRAND_ALIASES" user-config.md; then
        echo "✅ 品牌别名已配置"
    else
        echo "⚠️ 品牌别名未配置（可选）"
    fi
    
    if grep -q "YOUR_OS_NAME" user-config.md; then
        echo "✅ 操作系统信息已配置"
    else
        echo "❌ 操作系统信息未配置，请编辑 user-config.md"
    fi
    
    if grep -q "COMPETITOR_T1_1" user-config.md; then
        echo "✅ 竞品信息已配置"
    else
        echo "❌ 竞品信息未配置，请编辑 user-config.md"
    fi
else
    echo "❌ 配置文件不存在，请先创建配置文件"
    echo "1. 复制模板：cp user-config-template.md user-config.md"
    echo "2. 编辑配置：填入您的产品信息"
    echo "3. 重新执行背调命令"
fi
```

---

## 版本信息

- **版本**：社区模板 v1.1.0
- **许可证**：MIT License
- **基于**：外贸商业背调高级版 v1.2
- **脱敏处理**：已移除所有个人信息、品牌标识、产品型号、官网域名、展会信息等产品关键词
- **配置机制**：首次使用时自动引导配置，支持完整产品关键词导入（网站/目录/型号/展会/社媒等）
- **发布检查**：内置10大类50+子项脱敏检查清单，防止可追溯标识残留

---

## 使用示例

### 首次使用流程

1. **安装skill**：将本skill目录复制到您的WorkBuddy skills目录
2. **配置产品信息**：
   ```bash
   cd /path/to/trade-background-check-advanced-community
   cp user-config-template.md user-config.md
   # 编辑 user-config.md，填入您的产品信息
   ```
3. **执行背调**：
   ```
   高级背调 [公司名] [国家]
   ```

### 后续使用

配置完成后，直接执行背调命令即可。如需修改配置，编辑 `user-config.md` 文件。

---

## 注意事项

1. **Token消耗**：高级版约100KB，每次执行消耗大量token，请确认有必要再使用
2. **配置文件**：确保 `user-config.md` 文件存在且配置完整
3. **占位符替换**：所有 `[YOUR_XXX]` 占位符需在配置文件中替换为实际值
4. **行业知识库**：请根据您的产品线补充和调整行业知识库内容
5. **竞品信息**：请根据您的市场实际情况更新竞品信息

---

**MIT License**

Copyright (c) 2026

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.