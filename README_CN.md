# 🔍 外贸商业背调 Skill（高级版 · 社区模板）

> **WorkBuddy AI 技能 — 可自定义的完整外贸背调工具，首次使用自动引导配置**

[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](https://opensource.org/licenses/MIT)
[![Version](https://img.shields.io/badge/version-1.0.0-blue.svg)](https://github.com/your-repo/trade-background-check-advanced-community/releases)
[![Platform](https://img.shields.io/badge/Platform-WorkBuddy-orange.svg)](https://www.codebuddy.cn)
[![Skill Type](https://img.shields.io/badge/Type-Community%20Template-brightgreen.svg)](https://github.com/your-repo/trade-background-check-advanced-community)

---

## 📖 简介

**外贸商业背调 Skill（高级版）** 是一个基于实战经验淬炼的 WorkBuddy AI 技能，专为 B2B 外贸从业者设计。当你面对大额订单、陌生市场、或需要深度竞品分析时，它能一键执行**全量信息采集 + 交叉验证 + 风险评级 + 贸易参考核实**，5-15 分钟生成一份结构化的背调报告。

本版本为**社区模板（脱敏版）**，已移除原始作者的所有个人信息和品牌数据，采用占位符系统 + 配置向导机制。**你只需 10 分钟完成首次配置，即可拥有自己的专属背调引擎。**

---

## ✨ 核心特性

| 特性 | 说明 |
|------|------|
| 🧩 **7组全量并行采集** | 从制裁筛查到邮箱挖掘，7个维度一次性拉满，无漏斗式早期终止 |
| 📚 **行业知识库内嵌** | Interactive Display / LED 行业全景知识库开箱即用，可自定义扩展 |
| 🌐 **5平台社媒深度分析** | LinkedIn / Facebook / YouTube / Instagram / Twitter，含 12 个月趋势 |
| 📊 **L1/L2/L3 三级深度** | 自动根据订单金额（≥$20,000 → L3）选择采集层级 |
| 🔗 **贸易参考核实** | 大额订单可执行 Trade Reference 验证 |
| 📧 **邮箱全量采集** | 目标 ≥10 个邮箱，结构化输出，可直接导入邮件群发系统 |
| 🛠 **补充验证工具箱** | Similarweb / Archive.org / Google Maps 街景 / Bigspy / Wappalyzer |
| ⚡ **一键配置引导** | 首次使用自动检测，引导完成产品信息配置 |
| 🔧 **完全可自定义** | 品牌、竞品、产品线、市场数据 — 所有业务信息由你定义 |

---

## 🎯 适用场景

- 💰 **大额订单背调**（≥$20,000）— 自动升级 L3 深度层，贸易参考核实
- 🌍 **新市场开拓** — 非洲、南亚、拉美等不熟悉市场的客户验证
- 🎯 **竞品深度对标** — 需要完整行业知识库进行差异化分析
- ⚠️ **标准背调存疑** — 初筛结果有矛盾，需要交叉验证补充信息

---

## 🚀 快速开始

### 前置要求

- 安装了 [WorkBuddy](https://www.codebuddy.cn) 桌面端
- 常规网络访问权限（用于搜索和 API 调用）

### 第一步：安装 Skill

```bash
# 将 skill 目录复制到 WorkBuddy skills 目录

# Windows
xcopy trade-background-check-advanced-community "%ProgramData%\WorkBuddy\users\[YOUR_USER_ID]\.workbuddy\skills\trade-background-check-advanced-community\" /E /I

# macOS / Linux
cp -r trade-background-check-advanced-community ~/.workbuddy/skills/
```

### 第二步：配置你的产品信息

```bash
cd ~/.workbuddy/skills/trade-background-check-advanced-community
cp user-config-template.md user-config.md
```

用任意文本编辑器打开 `user-config.md`，填入你的业务信息：

```yaml
# 基础信息
YOUR_NAME: "张三"
YOUR_TITLE: "Sales Manager"
YOUR_EMAIL: "zhangsan@yourcompany.com"
YOUR_COMPANY: "你的公司名"

# 产品 & 竞品信息
YOUR_BRAND: "你的品牌"
COMPETITOR_T1_1: "行业头部竞品1"
# ... 更多配置项
```

> 💡 完整配置项清单见 [user-config-template.md](user-config-template.md)，共 60+ 可配置项。

### 第三步：开始背调

在 WorkBuddy 对话框中输入：

```
高级背调 TechNova Germany
```

或：

```
深度背调 ABC Trading UAE
```

Skill 会在首次执行时自动检测配置状态，如未配置则引导完成。

---

## 📊 执行流程

```
Step 1 ── 锁定调研对象
          ├── 同名实体隔离（不同国不混入）
          ├── 降级策略（只有姓名没有公司名）
          └── L1/L2/L3 采集层级决策

Step 2 ── 全量并行数据采集（7组全部执行）
          ├── 组0：制裁名单快速核查
          ├── 组1：Google + 官网基础信息
          ├── 组2：LinkedIn 人员背景
          ├── 组3：海关 / 贸易数据
          ├── 组4：Google 口碑与评价
          ├── 组5：5平台社媒深度分析
          ├── 组6：Wappalyzer 软件生态扫描
          └── 组7：邮箱全量采集

Step 3 ── 交叉验证
          └── 6组三方比对 + 矛盾自动触发补充验证

Step 4 ── 7大模块整理
          ├── 执行摘要（核心发现、风险评级、建议行动）
          ├── 公司背景、贸易记录、信誉评估
          ├── 社媒分析、软件生态、邮箱挖掘
          └── 背调完整度自评

Step 5 ── 输出交付物
          ├── 结构化背调报告（Markdown）
          ├── 邮箱清单（已确认 / 推理 / 功能分类）
          ├── 3条核心跟进建议
          └── 竞品对标分析表
```

---

## 📁 文件结构

```
trade-background-check-advanced-community/
├── SKILL.md                         # 主 Skill 文件（脱敏版）
├── user-config-template.md          # 用户配置模板
├── user-config-example.md           # 配置示例（参考用）
├── skill.json                       # 元数据文件
├── skill-card.md                    # 展示卡片
├── install.sh                       # 安装脚本
├── test-config.sh                   # 配置检测脚本
├── CHANGELOG.md                     # 更新日志
├── LICENSE                          # MIT 许可证
└── references/
    └── industry-knowledge-base.md   # 行业知识库（脱敏版）
```

---

## ⚙️ 配置项速览

| 配置分类 | 典型配置项 | 数量 |
|---------|-----------|------|
| 基础信息 | 姓名、职位、邮箱、公司、网站 | 6项 |
| 产品信息 | 品牌、产品线、操作系统、应用场景 | 8项 |
| 软件生态 | 白板应用、文件管理、录屏、截图等 | 6项 |
| 竞品信息 | T1/T2 国际/中国/区域竞品、LED竞品 | 15项+ |
| 市场数据 | 数据来源、市场规模、增长率等 | 10项 |
| 产品优势 | 核心卖点标题+描述（最多10条） | 20项 |

---

## 📈 技术规格

| 指标 | 数值 |
|------|------|
| Token 消耗 | ~100KB / 次 |
| 执行时间 | 5-15 分钟 |
| 难度等级 | 高级 |
| 兼容版本 | WorkBuddy 1.0.0+ |
| 支持平台 | Windows / macOS / Linux |
| 配置时间 | 首次约 10 分钟 |

---

## 🧪 配置验证

安装并配置完成后，可以运行测试脚本验证：

```bash
cd ~/.workbuddy/skills/trade-background-check-advanced-community
bash test-config.sh
```

输出示例：

```
✅ 主Skill文件存在
✅ 配置模板存在
✅ 行业知识库存在
✅ 配置文件已创建
```

---

## 📝 版本历史

| 版本 | 日期 | 说明 |
|------|------|------|
| v1.0.0 | 2026-06-22 | 社区模板初始版本；完整脱敏处理；配置向导机制 |

详见 [CHANGELOG.md](CHANGELOG.md)

---

## 🛣 路线图

- **v1.1.0** — 更多行业知识库模板；配置向导增强
- **v1.2.0** — 自动化测试；多语言配置支持
- **v2.0.0** — 插件系统；自定义报告模板；数据分析功能

---

## 🤝 贡献指南

欢迎贡献！无论是 Bug 报告、功能建议还是代码贡献：

1. Fork 本项目
2. 创建特性分支：`git checkout -b feature/amazing-feature`
3. 提交更改：`git commit -m 'Add amazing feature'`
4. 推送到分支：`git push origin feature/amazing-feature`
5. 创建 Pull Request

报告问题时请包含：问题描述、复现步骤、环境信息（OS / WorkBuddy 版本）。

---

## 📄 许可证

本项目采用 [MIT License](LICENSE) — 可自由使用、修改、分发，包括商业用途。

---

## 💬 关于本项目

本 Skill 是 **WorkBuddy Skills Marketplace** 上 `trade-background-check-advanced` 的社区共享版本。原始版本由 Barry Chen（Riotouch Technology）基于多年外贸背调实战经验构建。社区版本已获得授权并完成脱敏处理，面向所有外贸从业者开放。

> **核心理念**：AI 负责信息采集与呈现（越详细越好），商业判断（合作 / 付款 / 风险）由人来做 —— 不依赖 AI 结论，AI 是你最好的调研助手。

---

**🌟 如果这个项目对你有帮助，请给个 Star！**
