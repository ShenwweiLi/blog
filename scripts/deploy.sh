#!/bin/bash
# 博客一键发布脚本

set -e

PROJECT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
BLOG_DIR="$PROJECT_DIR/my-blog"
NGINX_HTML="$PROJECT_DIR/nginx/html"

echo "🚀 开始发布 Hexo 博客..."
echo ""

# 进入博客目录
cd "$BLOG_DIR"

# 1. 清理旧文件
echo "🧹 清理旧文件..."
npx hexo clean

# 2. 生成静态文件
echo "📝 生成静态文件..."
npx hexo generate

# 3. 复制到 Nginx 目录
echo "📦 复制文件到 Nginx..."
rm -rf "$NGINX_HTML"/*
cp -r "$BLOG_DIR"/public/* "$NGINX_HTML/"

# 4. 确保权限正确（Nginx 容器能读取）
echo "🔐 设置文件权限..."
chmod -R 755 "$NGINX_HTML"

# 5. 重启 Nginx 容器
echo "🔄 重启 Nginx..."
cd "$PROJECT_DIR"

# 检查容器是否存在
if sudo docker ps -a --format '{{.Names}}' | grep -q "^blog-nginx$"; then
    # 容器存在，重启它
    sudo docker restart blog-nginx
else
    # 容器不存在，创建并启动
    sudo docker-compose up -d
fi

echo ""
echo "✅ 发布完成！"
echo "🌐 访问地址: http://124.221.46.44"
