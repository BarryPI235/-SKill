#!/bin/bash

# 外贸商业背调高级版（社区模板）安装脚本
# 版本：1.0.0
# 许可证：MIT License

echo "=== 外贸商业背调高级版（社区模板）安装脚本 ==="
echo ""

# 检查是否在正确的目录
if [ ! -f "SKILL.md" ]; then
    echo "❌ 错误：请在skill目录中运行此脚本"
    echo "当前目录：$(pwd)"
    echo "请切换到 trade-background-check-advanced-community 目录"
    exit 1
fi

echo "✅ 检测到skill目录"

# 检查配置文件
if [ -f "user-config.md" ]; then
    echo "✅ 配置文件已存在"
else
    echo "⚠️  配置文件不存在"
    echo ""
    echo "是否现在创建配置文件？(y/n)"
    read -r create_config
    
    if [ "$create_config" = "y" ] || [ "$create_config" = "Y" ]; then
        echo ""
        echo "请选择配置方式："
        echo "1. 使用示例配置（推荐新手）"
        echo "2. 从模板创建（自定义配置）"
        echo "3. 跳过配置（稍后手动配置）"
        echo ""
        echo "请输入选项 (1/2/3):"
        read -r config_option
        
        case $config_option in
            1)
                echo ""
                echo "正在复制示例配置..."
                cp user-config-example.md user-config.md
                echo "✅ 示例配置已创建：user-config.md"
                echo ""
                echo "请编辑 user-config.md 文件，修改为您的实际产品信息"
                echo "示例配置中包含了所有配置项的示例值"
                ;;
            2)
                echo ""
                echo "正在复制配置模板..."
                cp user-config-template.md user-config.md
                echo "✅ 配置模板已创建：user-config.md"
                echo ""
                echo "请编辑 user-config.md 文件，填入您的产品信息"
                echo "配置模板中包含了所有配置项的说明"
                ;;
            3)
                echo ""
                echo "跳过配置，稍后请手动创建配置文件"
                echo "配置文件：user-config.md"
                echo "配置模板：user-config-template.md"
                ;;
            *)
                echo ""
                echo "无效选项，跳过配置"
                ;;
        esac
    else
        echo ""
        echo "跳过配置，稍后请手动创建配置文件"
        echo "配置文件：user-config.md"
        echo "配置模板：user-config-template.md"
    fi
fi

echo ""
echo "=== 安装完成 ==="
echo ""
echo "📁 文件结构："
echo "  SKILL.md                    # 主skill文件"
echo "  user-config-template.md     # 配置模板（包含网站/域名/型号/社媒等完整配置项）"
echo "  user-config-example.md      # 配置示例（展示所有配置项的使用方式）"
echo "  user-config.md              # 您的配置文件（需创建）"
echo "  README.md                   # 使用说明"
echo "  skill.json                  # 元数据文件"
echo "  skill-card.md               # 展示文件"
echo "  references/                 # 行业知识库"
echo ""
echo "📖 使用说明："
echo "  1. 配置产品信息（如果尚未配置）"
echo "     - 包含品牌、网站、域名、产品型号、社媒账号等完整配置"
echo "     - 使用示例配置或模板创建配置文件"
echo "  2. 在WorkBuddy中输入：高级背调 [公司名] [国家]"
echo "  3. 首次使用时会自动引导配置"
echo ""
echo "📚 更多信息："
echo "  - 查看 README.md 了解详细使用说明"
echo "  - 查看 user-config-template.md 了解所有配置项"
echo "  - 查看 user-config-example.md 了解配置示例"
echo ""
echo "🚀 开始使用："
echo "  在WorkBuddy对话中输入：高级背调 [公司名] [国家]"
echo ""
echo "=== 感谢使用外贸商业背调高级版（社区模板）！ ==="