# 发布到WorkBuddy Skills Marketplace指南

## 发布前准备

### 1. 验证文件完整性
确保以下文件存在且内容完整：

```
trade-background-check-advanced-community/
├── SKILL.md                    # 主skill文件
├── user-config-template.md     # 配置模板
├── user-config-example.md      # 配置示例
├── README.md                   # 使用说明
├── skill.json                  # 元数据文件
├── skill-card.md               # 展示文件
├── install.sh                  # 安装脚本
├── test-config.sh              # 测试脚本
└── references/
    └── industry-knowledge-base.md  # 行业知识库
```

### 2. 测试配置机制
```bash
# 运行测试脚本
bash test-config.sh

# 运行安装脚本
bash install.sh
```

### 3. 验证配置示例
```bash
# 使用示例配置测试
cp user-config-example.md user-config.md
bash test-config.sh
```

## 发布步骤

### 方法一：WorkBuddy Skills Marketplace（推荐）

1. **准备发布包**
   ```bash
   # 创建发布目录
   mkdir -p release
   
   # 复制文件
   cp -r * release/
   
   # 打包
   cd release
   zip -r ../trade-background-check-advanced-community-v1.0.0.zip .
   ```

2. **提交到WorkBuddy Skills Marketplace**
   - 访问WorkBuddy Skills Marketplace
   - 点击"Submit Skill"
   - 填写skill信息：
     - Name: `trade-background-check-advanced-community`
     - Version: `1.0.0`
     - Description: 见skill.json
     - License: MIT
     - Keywords: 见skill.json
   - 上传zip文件
   - 提交审核

### 方法二：GitHub仓库

1. **创建GitHub仓库**
   ```bash
   # 初始化git仓库
   git init
   git add .
   git commit -m "Initial commit: trade-background-check-advanced-community v1.0.0"
   
   # 创建GitHub仓库并推送
   git remote add origin https://github.com/yourusername/trade-background-check-advanced-community.git
   git push -u origin main
   ```

2. **创建Release**
   - 在GitHub仓库页面点击"Releases"
   - 点击"Create a new release"
   - 填写版本信息：
     - Tag: `v1.0.0`
     - Title: `v1.0.0 - Initial Community Release`
     - Description: 见下方模板
   - 上传zip文件
   - 发布Release

### 方法三：本地分享

1. **打包文件**
   ```bash
   zip -r trade-background-check-advanced-community-v1.0.0.zip \
     SKILL.md \
     user-config-template.md \
     user-config-example.md \
     README.md \
     skill.json \
     skill-card.md \
     install.sh \
     test-config.sh \
     references/
   ```

2. **分享zip文件**
   - 通过邮件/即时通讯分享zip文件
   - 提供安装说明（见README.md）

## 发布说明模板

### GitHub Release Description

```
# trade-background-check-advanced-community v1.0.0

## 简介
可自定义的外贸商业背调高级版社区模板，首次使用时自动引导配置产品信息。

## 核心特性
- ✅ 7组全量并行采集（无早期终止）
- ✅ 行业知识库内嵌（Interactive Display/LED行业全景）
- ✅ 5平台社媒深度分析（含12个月趋势）
- ✅ L1/L2/L3完整层级
- ✅ 贸易参考核实（L3）
- ✅ 邮箱全量采集
- ✅ 补充验证工具箱
- ✅ 首次使用自动引导配置
- ✅ 完全可自定义

## 快速开始
1. 下载并解压zip文件
2. 运行安装脚本：`bash install.sh`
3. 配置产品信息：编辑 `user-config.md`
4. 在WorkBuddy中使用：`高级背调 [公司名] [国家]`

## 文件结构
- SKILL.md: 主skill文件
- user-config-template.md: 配置模板
- user-config-example.md: 配置示例
- README.md: 使用说明
- skill.json: 元数据文件
- install.sh: 安装脚本

## 许可证
MIT License

## 支持
- 文档：README.md
- 问题反馈：GitHub Issues
- 邮箱：[您的邮箱]
```

## 发布后维护

### 1. 版本更新
- 更新 `skill.json` 中的版本号
- 更新 `changelog` 字段
- 重新打包发布

### 2. 用户反馈
- 监控GitHub Issues
- 收集用户建议
- 持续优化skill

### 3. 文档更新
- 及时更新README.md
- 添加使用示例
- 补充常见问题解答

## 注意事项

1. **许可证**：确保所有文件都包含MIT许可证声明
2. **个人信息**：再次确认所有个人信息已脱敏
3. **占位符**：确保所有占位符格式正确
4. **测试**：发布前充分测试配置机制
5. **文档**：确保文档清晰完整

## 发布检查清单

### 基础检查
- [ ] 所有文件存在且完整
- [ ] 测试脚本通过（`bash test-config.sh`）
- [ ] 安装脚本正常工作（`bash install.sh`）
- [ ] 文档清晰完整
- [ ] 许可证声明正确
- [ ] 版本号正确
- [ ] CHANGELOG 已更新
- [ ] 打包文件正常

### 🔴 产品关键词脱敏专项检查（必须全部通过）

> ⚠️ 以下任一项未通过，**禁止发布**。这些检查项是防止通过产品可追溯信息反推真实身份的关键防线。

#### 一、官网与域名
- [ ] 文件中不含真实主域名（如 `riotouch.com`、`yourbrand.com`）
- [ ] `YOUR_DOMAIN` 占位符正确，无真实域名残留
- [ ] 不含真实子域名（如 `support.xxx.com`、`blog.xxx.com`）
- [ ] `YOUR_SUBDOMAINS` 占位符正确
- [ ] 不含真实产品页面路径（如 `/products/ifp-series`、`/item/riotouch-r86`）
- [ ] `YOUR_PRODUCT_PAGES` 占位符正确，无真实 URL 路径

#### 二、品牌与商标
- [ ] 文件中不含真实品牌名（中/英文）
- [ ] `YOUR_BRAND` 占位符正确，无真实品牌残留
- [ ] 不含真实品牌别名或变体（缩写、大小写变体、拼写变体）
- [ ] `YOUR_BRAND_ALIASES` 占位符正确
- [ ] 不含真实创始人/高管姓名（搜索 "founder"、"CEO"、"your name" 等）

#### 三、产品型号与规格
- [ ] 文件中不含真实产品型号（如 `R86`、`T-86`、`IFP-750`）
- [ ] `YOUR_PRODUCT_MODELS` 占位符正确
- [ ] 不含真实库存编号或货号（如 `SKU`、`part number`）

#### 四、营销物料与数字资产
- [ ] 不含真实产品目录 PDF 链接（如 `/pdf/catalog.pdf`、YouTube 视频链接）
- [ ] `YOUR_PDF_CATALOGS`、`YOUR_VIDEO_CHANNELS` 占位符正确
- [ ] 不含真实图片 CDN 域名（如包含品牌名的 S3/CloudFront URL）
- [ ] 不含真实帮助中心 URL 片段
- [ ] `YOUR_DOCS_URL` 占位符正确

#### 五、展会与活动品牌露出
- [ ] 不含真实展会名称/年份（如 `ISE 2024 Booth #5A`）
- [ ] `YOUR_TRADE_SHOWS` 占位符正确，无真实展会品牌残留
- [ ] 不含真实合作伙伴品牌名（如 OEM 客户名单）

#### 六、社媒与外部平台
- [ ] 不含真实社媒账号名、频道 URL
- [ ] `YOUR_SOCIAL_HANDLES` 占位符正确
- [ ] 不含真实新闻稿/PR来源链接

#### 七、搜索语法隔离
- [ ] 所有 Google/社交搜索语法中不含己方品牌关键词
- [ ] `site:`、`intitle:`、`inurl:` 等运算符中已用 `[YOUR_BRAND]` 替换真实品牌名
- [ ] 竞品搜索语法中不含己方公司名

#### 八、行业知识库引用
- [ ] `industry-knowledge-base.md` 中同类产品对比表的己方品牌已用 `[YOUR_BRAND]` 占位
- [ ] 技术参数表中的己方品牌规格已用占位符替代
- [ ] 所有内容中的 `[YOUR_*]` 格式一致，无真实数据遗漏

#### 九、配置与示例文件
- [ ] `user-config-example.md` 中的示例占位符完整，无真实数据混入
- [ ] `skill.json` 中无真实个人信息
- [ ] `skill-card.md` 中无真实产品细节
- [ ] `README.md` 中无真实品牌/域名引用

#### 十、git/发布包最终验证
- [ ] `.gitignore` 中包含 `user-config.md`（防止真实配置泄露）
- [ ] 发布包 `.zip` 中不含 `user-config.md`
- [ ] 最终 ZIP 包已用关键词搜索工具二次确认无泄露

> **验证命令**（发布前请在 Skill 目录中逐个执行）：
> ```bash
> # 检查关键词残留（替换 YOUR_BRAND 为您的真实品牌名，多个用空格分隔）
> grep -rn "YOUR_BRAND" --include="*.md" --include="*.sh" --include="*.yml" .
> grep -rn "yourdomain\.com" --include="*.md" --include="*.sh" .
> grep -rn "ProductModel1" --include="*.md" --include="*.sh" .
> # ... 逐一检查所有产品关键词
>
> # 检查 user-config.md 是否被错误打包
> zipinfo release/*.zip | grep user-config.md
> # 应无返回结果
>
> # 检查 .zip 内所有文件的原始内容
> unzip -l release/*.zip
> ```

---

**发布成功后，请通知社区用户并收集反馈！**