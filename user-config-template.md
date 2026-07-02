# 用户配置模板 - 外贸商业背调高级版

> **使用说明**：复制此文件为 `user-config.md`，然后填入您的产品信息。

## 基础信息配置

### 个人/公司信息
```yaml
# 您的姓名
YOUR_NAME: "您的姓名"

# 您的职位
YOUR_TITLE: "您的职位"

# 您的邮箱
YOUR_EMAIL: "your.email@company.com"

# 您的电话/WhatsApp
YOUR_PHONE: "+86 138 0000 0000"

# 您的公司网站
YOUR_WEBSITE: "www.yourcompany.com"

# 您的公司名称
YOUR_COMPANY: "您的公司名称"
```

### 产品信息配置
```yaml
# 您的品牌名称
YOUR_BRAND: "您的品牌名称"

# 您的品牌别名/简称（用于社媒、展会等非正式场景）
YOUR_BRAND_ALIASES: "品牌简称1, 品牌简称2"

# 您的产品线（多个产品用逗号分隔）
YOUR_PRODUCT_LINES: "产品线1, 产品线2, 产品线3"

# 您的核心产品类别
YOUR_CORE_PRODUCT_CATEGORY: "例如：交互式平板显示器"

# 您的产品主要应用场景
YOUR_PRODUCT_APPLICATIONS: "教育, 企业会议, 商业展示"
```

### 网站与域名配置（脱敏关键 — 发布前必须彻底替换）
```yaml
# 您的公司官网主域名（不含 https://，用于搜索语法 site: 限定）
YOUR_DOMAIN: "yourcompany.com"

# 官网完整URL
YOUR_WEBSITE_URL: "https://www.yourcompany.com"

# 子域名列表（逗号分隔，如 docs/blog/support/store 等）
YOUR_SUBDOMAINS: "docs.yourcompany.com, blog.yourcompany.com, support.yourcompany.com"

# 产品页面URL路径模式（不含域名，如 /products/ifp /solutions/education）
YOUR_PRODUCT_URL_PATTERNS: "/products/xxx, /solutions/xxx, /industry/xxx"

# 产品目录/画册PDF链接（逗号分隔，常用于 filetype:pdf 搜索命中）
YOUR_CATALOG_URLS: "https://www.yourcompany.com/catalog/xxx.pdf, https://www.yourcompany.com/brochure/xxx.pdf"

# 文档站/帮助中心URL
YOUR_DOCS_URL: "https://docs.yourcompany.com"
YOUR_HELP_CENTER_URL: "https://support.yourcompany.com"

# 开发者/API文档URL（如有）
YOUR_DEV_PORTAL_URL: ""

# 博客/新闻站URL
YOUR_BLOG_URL: "https://blog.yourcompany.com"

# 官网 favicon / logo 图片URL（用于图片反搜识别）
YOUR_LOGO_URL: ""
```

### 产品型号与目录配置（脱敏关键 — 型号是最易被反查的标识）
```yaml
# 核心产品型号列表（逗号分隔，如 IFP-8600, LED-P2.5）
YOUR_PRODUCT_MODELS: "型号1, 型号2, 型号3"

# 产品系列名称（逗号分隔，如 Pro系列, Edu系列）
YOUR_PRODUCT_SERIES: "系列1, 系列2"

# 产品认证编号/证书号（如 FCC ID, CE证书号，搜索可追溯到公司）
YOUR_CERT_NUMBERS: ""

# 产品手册/数据手册文件名模式（不含域名，如 datasheet_IFP-8600.pdf）
YOUR_DATASHEET_FILENAMES: ""

# B2B平台店铺URL（Alibaba/Made-in-China/GlobalSources等）
YOUR_B2B_STORE_URLS: ""

# 应用商店链接（Google Play/App Store 中的应用页面）
YOUR_APP_STORE_URLS: ""

# 软件下载页面URL
YOUR_DOWNLOAD_URLS: ""
```

### 营销与展会品牌露出配置（脱敏关键 — 展会/活动可被公开查询）
```yaml
# 品牌 Tagline / 宣传口号（英文，常出现在展会物料和官网footer）
YOUR_BRAND_TAGLINE: ""

# 参加的主要展会/活动名称（如 ISE, InfoComm, CES, Bett）
YOUR_EXHIBITIONS: ""

# 展会品牌露出形式（如 Booth, Sponsor, Speaker）
YOUR_EXHIBITION_ROLES: ""

# 品牌宣传视频标题/关键词（YouTube/Vimeo 可搜到）
YOUR_VIDEO_TITLES: ""

# 合作伙伴/OEM白牌品牌名（逗号分隔，这些品牌可能反向关联到您）
YOUR_OEM_PARTNERS: ""

# 白牌/贴牌产品品牌名（逗号分隔，客户可能不知道这些品牌实际是您代工）
YOUR_WHITE_LABEL_BRANDS: ""
```

### 社媒账号与数字资产配置（脱敏关键 — 社媒handle可被直接搜索）
```yaml
# LinkedIn公司页URL
YOUR_LINKEDIN_URL: ""

# Facebook主页URL
YOUR_FACEBOOK_URL: ""

# YouTube频道URL
YOUR_YOUTUBE_URL: ""

# Instagram账号URL
YOUR_INSTAGRAM_URL: ""

# Twitter/X账号URL
YOUR_TWITTER_URL: ""

# TikTok账号URL（如有）
YOUR_TIKTOK_URL: ""

# WhatsApp Business号码（用于社媒私信渠道搜索）
YOUR_WHATSAPP_BUSINESS: ""

# Google Business Profile 链接（如 g.page/yourcompany）
YOUR_GOOGLE_BUSINESS_URL: ""
```

### 软件生态配置
```yaml
# 您的操作系统名称
YOUR_OS_NAME: "您的操作系统名称"

# 您的白板应用
YOUR_WHITEBOARD_APP: "您的白板应用名称"

# 您的文件管理器
YOUR_FILE_MANAGER: "您的文件管理器名称"

# 您的录屏工具
YOUR_SCREEN_RECORDER: "您的录屏工具名称"

# 您的截图工具
YOUR_SCREENSHOT_TOOL: "您的截图工具名称"

# 您的批注工具
YOUR_ANNOTATION_TOOL: "您的批注工具名称"
```

## 竞品信息配置

### T1级竞品（国际品牌）
```yaml
# T1级竞品1
COMPETITOR_T1_1: "ViewSonic"

# T1级竞品2
COMPETITOR_T1_2: "BenQ"

# T1级竞品3
COMPETITOR_T1_3: "Samsung"

# T1级竞品4
COMPETITOR_T1_4: "LG"
```

### T2级竞品（中国品牌）
```yaml
# T2级竞品1
COMPETITOR_T2_1: "MAXHUB"

# T2级竞品2
COMPETITOR_T2_2: "IQBoard"

# T2级竞品3
COMPETITOR_T2_3: "HiteVision"

# T2级竞品4
COMPETITOR_T2_4: "Changhong"
```

### LED显示屏竞品
```yaml
# LED T1级竞品
COMPETITOR_LED_T1: "YLRLED"

# LED T2级竞品
COMPETITOR_LED_T2: "Leyard"

# LED T3级竞品
COMPETITOR_LED_T3: "Unilumin"
```

## 市场数据配置

### 数据来源
```yaml
# 主要市场数据来源
DATA_SOURCE_PRIMARY: "Statista"

# 次要市场数据来源
DATA_SOURCE_SECONDARY: "Grand View Research"

# 行业报告来源
DATA_SOURCE_INDUSTRY_REPORTS: "Futuresource Consulting"
```

### 市场规模数据
```yaml
# 全球IFPD市场规模（亿美元）
MARKET_SIZE_GLOBAL_IFPD: "150"

# 中国IFPD市场规模（亿元人民币）
MARKET_SIZE_CHINA_IFPD: "300"

# 年复合增长率（%）
MARKET_CAGR: "8.5"

# 预测年份
MARKET_FORECAST_YEAR: "2030"
```

## 产品优势配置

### 核心优势（最多10个）
```yaml
# 优势1
ADVANTAGE_1_TITLE: "操作系统优势"
ADVANTAGE_1_DESC: "深度定制的操作系统，提供流畅的用户体验"

# 优势2
ADVANTAGE_2_TITLE: "软件生态"
ADVANTAGE_2_DESC: "完整的软件生态，满足多种应用场景需求"

# 优势3
ADVANTAGE_3_TITLE: "性价比"
ADVANTAGE_3_DESC: "在同等配置下提供更具竞争力的价格"

# 优势4
ADVANTAGE_4_TITLE: "定制能力"
ADVANTAGE_4_DESC: "支持深度定制，满足特殊需求"

# 优势5
ADVANTAGE_5_TITLE: "售后服务"
ADVANTAGE_5_DESC: "快速响应的本地化售后服务"
```

## 行业知识配置

### 目标行业
```yaml
# 主要目标行业
TARGET_INDUSTRIES_PRIMARY: "教育, 企业"

# 次要目标行业
TARGET_INDUSTRIES_SECONDARY: "医疗, 政府"

# 新兴目标行业
TARGET_INDUSTRIES_EMERGING: "智能家居, 数字标牌"
```

### 客户类型
```yaml
# 主要客户类型
CUSTOMER_TYPES_PRIMARY: "系统集成商, 分销商"

# 次要客户类型
CUSTOMER_TYPES_SECONDARY: "终端用户, OEM合作伙伴"
```

## 邮件模板配置

### 开发信模板变量
```yaml
# 公司介绍模板
COMPANY_INTRO_TEMPLATE: "我们是[品牌名称]，专注于[产品类别]的研发和生产..."

# 产品优势模板
PRODUCT_ADVANTAGE_TEMPLATE: "我们的产品具有以下核心优势：1. [优势1] 2. [优势2]..."

# 合作邀请模板
COOPERATION_INVITE_TEMPLATE: "诚邀您成为我们的[合作类型]，共同开拓市场..."
```

## 配置完成检查清单

- [ ] 基础信息已填写
- [ ] 产品信息已配置
- [ ] 软件生态已配置
- [ ] 竞品信息已配置
- [ ] 市场数据已配置
- [ ] 产品优势已配置
- [ ] 行业知识已配置
- [ ] 邮件模板已配置

## 配置验证

配置完成后，运行以下命令验证配置：

```bash
# 验证配置文件是否存在
if [ -f "user-config.md" ]; then
    echo "✅ 配置文件存在"
else
    echo "❌ 配置文件不存在，请先创建配置文件"
fi
```

## 配置更新

如需更新配置，直接编辑 `user-config.md` 文件即可。配置更改会在下次执行背调时生效。

---

**提示**：配置文件中的占位符会在背调过程中自动替换为您的实际信息。