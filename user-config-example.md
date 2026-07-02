# 用户配置示例 - 外贸商业背调高级版

> **注意**：这是一个示例配置文件，展示如何配置产品信息。请根据您的实际情况修改。

## 基础信息配置

### 个人/公司信息
```yaml
# 您的姓名
YOUR_NAME: "张三"

# 您的职位
YOUR_TITLE: "海外销售经理"

# 您的邮箱
YOUR_EMAIL: "zhangsan@yourcompany.com"

# 您的电话/WhatsApp
YOUR_PHONE: "+86 138 0000 0000"

# 您的公司网站
YOUR_WEBSITE: "www.yourcompany.com"

# 您的公司名称
YOUR_COMPANY: "深圳智能科技有限公司"
```

### 产品信息配置
```yaml
# 品牌与产品线
YOUR_BRAND: "SmartBoard"
YOUR_BRAND_ALIASES: "Smart, SB"
YOUR_PRODUCT_LINES: "交互式平板, 智慧黑板, 数字标牌"
YOUR_CORE_PRODUCT_CATEGORY: "交互式平板显示器"
YOUR_PRODUCT_APPLICATIONS: "教育, 企业会议, 商业展示"

# 网站与域名配置
YOUR_DOMAIN: "smartboard.com"
YOUR_WEBSITE_URL: "https://www.smartboard.com"
YOUR_SUBDOMAINS: "docs.smartboard.com, blog.smartboard.com, support.smartboard.com"
YOUR_PRODUCT_URL_PATTERNS: "/products/interactive-flat-panel, /solutions/education, /industry/retail"
YOUR_CATALOG_URLS: "https://www.smartboard.com/catalog/IFP-8600.pdf, https://www.smartboard.com/brochure/EduSeries.pdf"
YOUR_DOCS_URL: "https://docs.smartboard.com"
YOUR_HELP_CENTER_URL: "https://support.smartboard.com"

# 产品型号与目录
YOUR_PRODUCT_MODELS: "IFP-8600, Edu-750, Signage-500"
YOUR_PRODUCT_SERIES: "Pro系列, Edu系列, Signage系列"
YOUR_CERT_NUMBERS: "FCC ID: 2A2B3C4D5E, CE: 1234567890"
YOUR_DATASHEET_FILENAMES: "datasheet_IFP-8600.pdf, datasheet_Edu-750.pdf"
YOUR_B2B_STORE_URLS: "https://alibaba.com/smartboard, https://made-in-china.com/smartboard"
YOUR_APP_STORE_URLS: "https://play.google.com/store/apps/details?id=com.smartboard.app"
YOUR_DOWNLOAD_URLS: "https://www.smartboard.com/downloads"

# 营销与展会品牌露出
YOUR_BRAND_TAGLINE: "Smart Technology, Smart Learning"
YOUR_EXHIBITIONS: "ISE, InfoComm, Bett Show, CES"
YOUR_EXHIBITION_ROLES: "Booth, Sponsor, Speaker"
YOUR_VIDEO_TITLES: "SmartBoard in Education, SmartBoard Features Demo"
YOUR_OEM_PARTNERS: "TechNova, EduTech Solutions"
YOUR_WHITE_LABEL_BRANDS: "EduPro, SmartView"

# 社媒账号与数字资产
YOUR_LINKEDIN_URL: "https://www.linkedin.com/company/smartboard"
YOUR_FACEBOOK_URL: "https://www.facebook.com/smartboard"
YOUR_YOUTUBE_URL: "https://www.youtube.com/smartboard"
YOUR_INSTAGRAM_URL: "https://www.instagram.com/smartboard"
YOUR_TWITTER_URL: "https://twitter.com/smartboard"
YOUR_TIKTOK_URL: "https://www.tiktok.com/@smartboard"
YOUR_WHATSAPP_BUSINESS: "+86 138 0000 0000"
YOUR_GOOGLE_BUSINESS_URL: "https://g.page/smartboard"
```

### 软件生态配置
```yaml
# 您的操作系统名称
YOUR_OS_NAME: "SmartOS"

# 您的白板应用
YOUR_WHITEBOARD_APP: "SmartWhiteboard"

# 您的文件管理器
YOUR_FILE_MANAGER: "SmartFile"

# 您的录屏工具
YOUR_SCREEN_RECORDER: "SmartRecord"

# 您的截图工具
YOUR_SCREENSHOT_TOOL: "SmartCapture"

# 您的批注工具
YOUR_ANNOTATION_TOOL: "SmartAnnotate"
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
ADVANTAGE_1_DESC: "深度定制的SmartOS操作系统，提供流畅的用户体验"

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
COMPANY_INTRO_TEMPLATE: "我们是SmartBoard，专注于交互式平板显示器的研发和生产..."

# 产品优势模板
PRODUCT_ADVANTAGE_TEMPLATE: "我们的产品具有以下核心优势：1. 操作系统优势 2. 软件生态..."

# 合作邀请模板
COOPERATION_INVITE_TEMPLATE: "诚邀您成为我们的合作伙伴，共同开拓市场..."
```

## 配置完成检查清单

- [x] 基础信息已填写
- [x] 产品信息已配置
- [x] 软件生态已配置
- [x] 竞品信息已配置
- [x] 市场数据已配置
- [x] 产品优势已配置
- [x] 行业知识已配置
- [x] 邮件模板已配置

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