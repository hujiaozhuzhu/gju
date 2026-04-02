#!/bin/bash
# CVE-2025-55182 RCE Tool - Quick Setup

echo "╔════════════════════════════════════════════════════════╗"
echo "║                                                            ║"
echo "║   CVE-2025-55182 React Server Components RCE       ║"
echo "║                                                            ║"
echo "╚════════════════════════════════════════════════════════╝"
echo ""

# Check if running in correct directory
if [ ! -f "README.md" ]; then
    echo "❌ Error: 请从项目根目录运行此脚本"
    exit 1
fi

echo "✅ 项目结构验证完成"
echo ""

# Check Python
echo "📦 检查Python安装..."
if command -v python3 &> /dev/null; then
    PYTHON_VERSION=$(python3 --version)
    echo "✅ Python已安装: $PYTHON_VERSION"
else
    echo "❌ Python 3未找到。请安装Python 3.8+"
    exit 1
fi

# Check pip
echo ""
echo "📦 检查pip..."
if command -v pip3 &> /dev/null; then
    echo "✅ pip已安装"
else
    echo "❌ pip未找到"
    exit 1
fi

# Install dependencies
echo ""
echo "📦 安装Python依赖..."
pip3 install -q -r requirements.txt 2>&1 | grep -i "error" && echo "❌ 依赖安装失败" || echo "✅ 依赖安装成功"

# Check Docker
echo ""
echo "🐳 检查Docker安装..."
if command -v docker &> /dev/null; then
    DOCKER_VERSION=$(docker --version | cut -d' ' -f3 | cut -d',' -f1)
    echo "✅ Docker已安装: $DOCKER_VERSION"
    HAS_DOCKER=true
else
    echo "⚠️  Docker未找到 (靶场环境可选)"
    HAS_DOCKER=false
fi

# Check Docker Compose
echo ""
echo "🐳 检查Docker Compose..."
if command -v docker-compose &> /dev/null; then
    echo "✅ Docker Compose已安装"
    HAS_COMPOSE=true
else
    echo "⚠️  Docker Compose未找到 (靶场环境可选)"
    HAS_COMPOSE=false
fi

# Set permissions on exploit scripts
echo ""
echo "🔐 设置EXP脚本权限..."
chmod +x exploit/*.py
echo "✅ 权限设置完成"

# Summary
echo ""
echo "╔════════════════════════════════════════════════════════╗"
echo "║                     设置摘要                                   ║"
echo "╠════════════════════════════════════════════════════════╣"
echo "║ ✅ Python: $PYTHON_VERSION                                    ║"
echo "║ ✅ 依赖: 已安装                                          ║"
echo "║ ✅ EXP脚本: 可执行                                         ║"
if [ "$HAS_DOCKER" = "true" ]; then
    echo "║ ✅ Docker: $DOCKER_VERSION                                     ║"
else
    echo "║ ⚠️  Docker: 未安装 (靶场环境可选)                   ║"
fi
if [ "$HAS_COMPOSE" = "true" ]; then
    echo "║ ✅ Docker Compose: 已安装                                    ║"
else
    echo "║ ⚠️  Docker Compose: 未安装 (靶场环境可选)             ║"
fi
echo "╚════════════════════════════════════════════════════════╝"
echo ""

# Next steps
echo "📚 下一步操作:"
echo ""
echo "1. 部署靶场环境 (可选):"
if [ "$HAS_DOCKER" = "true" ] && [ "$HAS_COMPOSE" = "true" ]; then
    echo "   cd target && docker-compose up -d"
    echo "   然后访问 http://localhost:3000"
else
    echo "   cd target"
    echo "   npm install"
    echo "   npm run dev"
    echo "   然后访问 http://localhost:3000"
fi
echo ""
echo "2. 测试漏洞:"
echo "   python exploit/cve_2025_55182.py -u http://localhost:3000 -c 'whoami'"
echo ""
echo "3. 交互式Shell:"
echo "   python exploit/cve_2025_55182.py -u http://localhost:3000 --shell"
echo ""
echo "4. 批量扫描:"
echo "   python exploit/batch_scanner.py -f targets.txt"
echo ""
echo "5. 阅读文档:"
echo "   - 项目概览: README.md"
echo "   - 漏洞分析: docs/vuln_analysis.md"
echo "   - 使用指南: docs/usage_guide.md"
echo ""
echo "⚠️  法律声明:"
echo "   此工具仅用于授权的安全测试和教育目的。"
echo "   仅在您拥有或获得明确许可的系统上使用。"
echo "   未经授权访问是非法且不道德的。"
echo ""
