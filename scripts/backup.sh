#!/bin/bash
# 博客数据备份脚本

set -e

PROJECT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
BACKUP_DIR="$PROJECT_DIR/backup"
BLOG_DIR="$PROJECT_DIR/my-blog"
DATE=$(date +%Y%m%d_%H%M%S)
BACKUP_NAME="blog_backup_$DATE"

echo "💾 开始备份博客数据..."

# 创建备份目录
mkdir -p "$BACKUP_DIR"

# 备份文章和配置
echo "📄 备份文章和配置..."
tar -czf "$BACKUP_DIR/${BACKUP_NAME}.tar.gz" \
    -C "$PROJECT_DIR" \
    my-blog/source \
    my-blog/_config.yml \
    my-blog/_config.butterfly.yml \
    my-blog/package.json \
    nginx/conf \
    docker-compose.yml

# 清理旧备份（保留最近 10 个）
echo "🧹 清理旧备份..."
cd "$BACKUP_DIR"
ls -t *.tar.gz 2>/dev/null | tail -n +11 | xargs -r rm -f

echo ""
echo "✅ 备份完成: $BACKUP_DIR/${BACKUP_NAME}.tar.gz"
echo "📦 备份内容:"
echo "   - 文章源文件 (source/_posts/)"
echo "   - 图片资源 (source/img/)"
echo "   - 配置文件 (_config.yml, _config.butterfly.yml)"
echo "   - Nginx 配置 (nginx/conf/)"
echo "   - Docker 配置 (docker-compose.yml)"
