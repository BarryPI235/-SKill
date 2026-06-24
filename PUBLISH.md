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

- [ ] 所有文件存在且完整
- [ ] 个人信息已脱敏
- [ ] 占位符格式正确
- [ ] 测试脚本通过
- [ ] 安装脚本正常工作
- [ ] 文档清晰完整
- [ ] 许可证声明正确
- [ ] 版本号正确
- [ ] changelog已更新
- [ ] 打包文件正常

---

**发布成功后，请通知社区用户并收集反馈！**