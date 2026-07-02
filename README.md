# 外贸商业背调 Skill（高级版 / Advanced v1.2 - 社区模板）

> **可自定义的完整背调工具，首次使用时自动引导配置产品信息**

## 简介

这是一个基于实战经验总结的外贸商业背调工具，适用于大额订单（≥$20,000）、新市场开拓、竞品深度对标等场景。本版本为社区模板，已脱敏处理所有个人信息，用户可自定义配置自己的产品信息。

## 核心特性

- **7组全量并行采集**：无早期终止，确保信息完整度最高
- **行业知识库内嵌**：无需额外加载，包含Interactive Display/LED行业全景
- **5平台社媒深度分析**：LinkedIn/Facebook/YouTube/Instagram/Twitter，含12个月趋势
- **L1/L2/L3完整层级**：根据订单金额和风险等级自动选择采集深度
- **贸易参考核实**：大额订单可执行贸易参考核实
- **邮箱全量采集**：目标≥10个邮箱，支持开发信直接导入
- **补充验证工具箱**：Similarweb/Archive.org/Google Maps街景/Bigspy/Wappalyzer

## 快速开始

### 1. 安装

将本skill目录复制到您的WorkBuddy skills目录：

```bash
# Windows
copy trade-background-check-advanced-community "C:\ProgramData\WorkBuddy\users\[USER_ID]\.workbuddy\skills\"

# macOS/Linux
cp -r trade-background-check-advanced-community ~/.workbuddy/skills/
```

### 2. 配置产品信息

```bash
cd /path/to/trade-background-check-advanced-community
cp user-config-template.md user-config.md
```

编辑 `user-config.md` 文件，填入您的产品信息：

- 基础信息（姓名、邮箱、公司等）
- 产品信息（品牌、产品线、操作系统等）
- 竞品信息（T1/T2/LED竞品）
- 市场数据（数据来源、市场规模等）
- 产品优势（最多10个核心优势）

### 3. 验证配置

```bash
# 检查配置文件是否存在
if [ -f "user-config.md" ]; then
    echo "✅ 配置文件存在"
else
    echo "❌ 配置文件不存在"
fi
```

### 4. 执行背调

在WorkBuddy对话中输入：

```
高级背调 [公司名] [国家]
```

例如：

```
高级背调 TechNova Germany
```

## 配置详解

### 配置文件结构

```
trade-background-check-advanced-community/
├── SKILL.md                    # 主skill文件（脱敏版）
├── user-config-template.md     # 用户配置模板
├── user-config.md              # 您的配置文件（需创建）
├── README.md                   # 本说明文件
└── references/
    └── industry-knowledge-base.md  # 行业知识库（脱敏版）
```

### 配置项说明

#### 基础信息
```yaml
YOUR_NAME: "您的姓名"
YOUR_TITLE: "您的职位"
YOUR_EMAIL: "your.email@company.com"
YOUR_PHONE: "+86 138 0000 0000"
YOUR_WEBSITE: "www.yourcompany.com"
YOUR_COMPANY: "您的公司名称"
```

#### 产品信息
```yaml
# 品牌与产品线
YOUR_BRAND: "您的品牌名称"
YOUR_BRAND_ALIASES: "品牌简称1, 品牌简称2"
YOUR_PRODUCT_LINES: "产品线1, 产品线2, 产品线3"
YOUR_CORE_PRODUCT_CATEGORY: "例如：交互式平板显示器"
YOUR_PRODUCT_APPLICATIONS: "教育, 企业会议, 商业展示"

# 网站与域名配置
YOUR_DOMAIN: "yourcompany.com"
YOUR_WEBSITE_URL: "https://www.yourcompany.com"
YOUR_SUBDOMAINS: "docs.yourcompany.com, blog.yourcompany.com, support.yourcompany.com"
YOUR_PRODUCT_URL_PATTERNS: "/products/xxx, /solutions/education, /industry/xxx"
YOUR_CATALOG_URLS: "https://www.yourcompany.com/catalog/xxx.pdf, https://www.yourcompany.com/brochure/xxx.pdf"
YOUR_DOCS_URL: "https://docs.yourcompany.com"
YOUR_HELP_CENTER_URL: "https://support.yourcompany.com"

# 产品型号与目录
YOUR_PRODUCT_MODELS: "型号1, 型号2, 型号3"
YOUR_PRODUCT_SERIES: "系列1, 系列2"
YOUR_CERT_NUMBERS: ""
YOUR_DATASHEET_FILENAMES: ""
YOUR_B2B_STORE_URLS: ""
YOUR_APP_STORE_URLS: ""
YOUR_DOWNLOAD_URLS: ""

# 营销与展会品牌露出
YOUR_BRAND_TAGLINE: ""
YOUR_EXHIBITIONS: ""
YOUR_EXHIBITION_ROLES: ""
YOUR_VIDEO_TITLES: ""
YOUR_OEM_PARTNERS: ""
YOUR_WHITE_LABEL_BRANDS: ""

# 社媒账号与数字资产
YOUR_LINKEDIN_URL: ""
YOUR_FACEBOOK_URL: ""
YOUR_YOUTUBE_URL: ""
YOUR_INSTAGRAM_URL: ""
YOUR_TWITTER_URL: ""
YOUR_TIKTOK_URL: ""
YOUR_WHATSAPP_BUSINESS: ""
YOUR_GOOGLE_BUSINESS_URL: ""
```

#### 软件生态
```yaml
YOUR_OS_NAME: "您的操作系统名称"
YOUR_WHITEBOARD_APP: "您的白板应用名称"
YOUR_FILE_MANAGER: "您的文件管理器名称"
YOUR_SCREEN_RECORDER: "您的录屏工具名称"
YOUR_SCREENSHOT_TOOL: "您的截图工具名称"
YOUR_ANNOTATION_TOOL: "您的批注工具名称"
```

#### 竞品信息
```yaml
# T1级竞品（国际品牌）
COMPETITOR_T1_1: "ViewSonic"
COMPETITOR_T1_2: "BenQ"
COMPETITOR_T1_3: "Samsung"
COMPETITOR_T1_4: "LG"

# T2级竞品（中国品牌）
COMPETITOR_T2_1: "MAXHUB"
COMPETITOR_T2_2: "IQBoard"
COMPETITOR_T2_3: "HiteVision"
COMPETITOR_T2_4: "Changhong"

# LED显示屏竞品
COMPETITOR_LED_T1: "YLRLED"
COMPETITOR_LED_T2: "Leyard"
COMPETITOR_LED_T3: "Unilumin"
```

#### 市场数据
```yaml
DATA_SOURCE_PRIMARY: "Statista"
DATA_SOURCE_SECONDARY: "Grand View Research"
DATA_SOURCE_INDUSTRY_REPORTS: "Futuresource Consulting"
MARKET_SIZE_GLOBAL_IFPD: "150"
MARKET_SIZE_CHINA_IFPD: "300"
MARKET_CAGR: "8.5"
MARKET_FORECAST_YEAR: "2030"
```

#### 产品优势
```yaml
ADVANTAGE_1_TITLE: "操作系统优势"
ADVANTAGE_1_DESC: "深度定制的操作系统，提供流畅的用户体验"

ADVANTAGE_2_TITLE: "软件生态"
ADVANTAGE_2_DESC: "完整的软件生态，满足多种应用场景需求"

# ... 最多10个优势
```

## 使用场景

### 1. 大额订单背调
当订单金额≥$20,000时，自动升级到L3层级，执行完整背调。

### 2. 新市场开拓
开拓非洲/南亚/拉美等不熟悉的市场时，获取完整市场情报。

### 3. 竞品深度对标
需要完整行业知识库支持，进行竞品分析和差异化卖点提炼。

### 4. 标准背调存疑
标准背调结果存疑时，升级到高级版进行交叉验证。

## 执行流程

```
Step 1  →  锁定调研对象（接收信息 + 同名实体隔离 + 选择采集层级L1/L2/L3）
Step 2  →  全量并行数据采集（7组全部执行，无早期终止）
Step 3  →  交叉验证（6组三方比对 + 矛盾自动触发动作）
Step 4  →  按7大模块整理信息（含执行摘要 + 背调完整度自评 + 邮箱专项）
Step 5  →  输出背调报告 + 邮箱清单 + 3条核心跟进建议 + 竞品对标快捷输出
```

## 输出内容

### 背调报告
- 完整背调报告（Markdown格式）
- 执行摘要（核心发现、风险等级、建议行动）
- 公司背景、贸易记录、信誉评估、社媒分析、软件生态、邮箱挖掘

### 邮箱清单
- 已确认邮箱表格
- 推理人名邮箱表格
- 功能邮箱表格
- 社媒私信渠道表格
- 可直接导入邮件系统

### 跟进建议
- 3条具体、可执行的跟进建议
- 竞品对标分析表格
- 差异化卖点建议

## 注意事项

1. **Token消耗**：高级版约100KB，每次执行消耗大量token，请确认有必要再使用
2. **配置文件**：确保 `user-config.md` 文件存在且配置完整
3. **占位符替换**：所有 `[YOUR_XXX]` 占位符需在配置文件中替换为实际值
4. **行业知识库**：请根据您的产品线补充和调整行业知识库内容
5. **竞品信息**：请根据您的市场实际情况更新竞品信息

## 版本信息

- **版本**：社区模板 v1.1.0
- **许可证**：MIT License
- **基于**：外贸商业背调高级版 v1.2
- **脱敏处理**：已移除所有个人信息、品牌标识、产品型号、官网域名、展会信息等产品关键词
- **配置机制**：首次使用时自动引导配置，支持完整产品关键词导入（网站/目录/型号/展会/社媒等）
- **发布检查**：内置10大类50+子项脱敏检查清单，防止可追溯标识残留

## 产品关键词脱敏说明

> **v1.1.0 重大更新**：原 v1.0 版本仅对品牌名和产品大类做占位符处理，存在通过官网URL、产品型号、展会品牌露出等可追溯信息反推真实身份的风险。v1.1.0 新增完整产品关键词导入体系，覆盖以下维度的脱敏：

| 脱敏维度 | 配置占位符 | 说明 |
|---------|-----------|------|
| 官网与域名 | `YOUR_DOMAIN` / `YOUR_SUBDOMAINS` / `YOUR_PRODUCT_PAGES` | 防止通过网站反推品牌 |
| 品牌别名 | `YOUR_BRAND_ALIASES` | 缩写、大小写变体、拼写变体 |
| 产品型号 | `YOUR_PRODUCT_MODELS` | 具体 SKU/型号列表 |
| 营销物料 | `YOUR_PDF_CATALOGS` / `YOUR_VIDEO_CHANNELS` | 目录PDF、视频频道等链接 |
| 文档中心 | `YOUR_DOCS_URL` | 帮助中心/文档站 URL |
| 展会活动 | `YOUR_TRADE_SHOWS` | 展会名称/年份/展位等 |
| 社媒账号 | `YOUR_SOCIAL_HANDLES` / `YOUR_EXTERNAL_PLATFORMS` | 各平台账号名 |
| 搜索语法 | `YOUR_BRAND_FOR_SEARCH` | 搜索运算符中使用的品牌名 |

> ⚠️ **核心原则**：背调执行时，所有对己方的引用必须通过 `user-config.md` 配置读取占位符替换，**禁止在 Skill 内容中硬编码**任何真实产品信息。详细脱敏规则见 SKILL.md「产品关键词脱敏机制」章节。

## 许可证

MIT License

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

## 支持与反馈

如有问题或建议，请通过以下方式联系：

- GitHub Issues：[项目地址]
- 邮箱：[您的邮箱]

---

**享受高效的外贸背调体验！**