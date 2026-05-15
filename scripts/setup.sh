#!/bin/bash
# 博客项目环境初始化脚本

set -e

PROJECT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
BLOG_DIR="$PROJECT_DIR/my-blog"

echo "🚀 初始化博客项目环境..."
echo ""

# 检查 Node.js
if ! command -v node &> /dev/null; then
    echo "❌ Node.js 未安装，请先安装 Node.js"
    exit 1
fi

# 检查 Docker
if ! command -v docker &> /dev/null; then
    echo "❌ Docker 未安装，请先安装 Docker"
    exit 1
fi

# 检查 Docker Compose
if ! command -v docker-compose &> /dev/null; then
    echo "❌ Docker Compose 未安装，请先安装 Docker Compose"
    exit 1
fi

echo "✅ 基础环境检查通过"
echo ""

# 安装 Hexo CLI（如果未安装）
if ! command -v hexo &> /dev/null; then
    echo "📦 安装 Hexo CLI..."
    npm install -g hexo-cli
fi

# 安装博客依赖
echo "📦 安装博客依赖..."
cd "$BLOG_DIR"
npm install

# 启动 Nginx 容器
echo "🐳 启动 Nginx 容器..."
cd "$PROJECT_DIR"
sudo docker-compose up -d

echo ""
echo "✅ 初始化完成！"
echo "🌐 访问地址: http://124.221.46.44"
echo ""
echo "常用命令:"
echo "  ./scripts/deploy.sh    - 发布博客"
echo "  ./scripts/backup.sh    - 备份数据"
