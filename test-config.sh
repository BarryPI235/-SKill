#!/bin/bash

# 测试配置文件检查机制
echo "=== 测试配置文件检查机制 ==="

# 检查配置文件是否存在
if [ -f "user-config.md" ]; then
    echo "✅ 配置文件存在"
    
    # 检查关键配置项
    if grep -q "YOUR_BRAND" user-config.md; then
        echo "✅ 品牌信息已配置"
    else
        echo "❌ 品牌信息未配置"
    fi
    
    if grep -q "YOUR_BRAND_ALIASES" user-config.md; then
        echo "✅ 品牌别名已配置"
    else
        echo "⚠️ 品牌别名未配置（可选）"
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
    
    if grep -q "YOUR_OS_NAME" user-config.md; then
        echo "✅ 操作系统信息已配置"
    else
        echo "❌ 操作系统信息未配置"
    fi
    
    if grep -q "COMPETITOR_T1_1" user-config.md; then
        echo "✅ 竞品信息已配置"
    else
        echo "❌ 竞品信息未配置"
    fi
    
else
    echo "❌ 配置文件不存在"
    echo ""
    echo "请按以下步骤配置："
    echo "1. 复制模板文件：cp user-config-template.md user-config.md"
    echo "2. 编辑配置文件：填入您的产品信息"
    echo "3. 重新运行此脚本验证配置"
fi

echo ""
echo "=== 配置文件模板位置 ==="
if [ -f "user-config-template.md" ]; then
    echo "✅ 配置模板存在：user-config-template.md"
else
    echo "❌ 配置模板不存在"
fi

echo ""
echo "=== 文件结构检查 ==="
echo "SKILL.md: $(if [ -f "SKILL.md" ]; then echo "✅"; else echo "❌"; fi)"
echo "user-config-template.md: $(if [ -f "user-config-template.md" ]; then echo "✅"; else echo "❌"; fi)"
echo "README.md: $(if [ -f "README.md" ]; then echo "✅"; else echo "❌"; fi)"
echo "skill.json: $(if [ -f "skill.json" ]; then echo "✅"; else echo "❌"; fi)"
echo "skill-card.md: $(if [ -f "skill-card.md" ]; then echo "✅"; else echo "❌"; fi)"
echo "references/industry-knowledge-base.md: $(if [ -f "references/industry-knowledge-base.md" ]; then echo "✅"; else echo "❌"; fi)"

echo ""
echo "=== 测试完成 ==="