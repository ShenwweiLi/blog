# 部署指南

## 环境要求

- Node.js >= 18
- npm >= 9
- Docker >= 20.10
- Docker Compose >= 2.0

## 首次部署

### 1. 克隆项目

```bash
git clone <your-repo-url> blog-project
cd blog-project
```

### 2. 初始化环境

```bash
./scripts/setup.sh
```

此脚本会：
- 检查基础环境（Node.js、Docker）
- 安装 Hexo CLI
- 安装博客依赖
- 启动 Nginx 容器

### 3. 验证部署

访问 http://124.221.46.44 查看博客

## 日常发布

### 编写文章

```bash
cd my-blog
npx hexo new "文章标题"
```

编辑 `my-blog/source/_posts/文章标题.md`

### 本地预览

```bash
cd my-blog
npx hexo server
```

访问 http://localhost:4000

### 发布到生产环境

```bash
./scripts/deploy.sh
```

## 备份

```bash
./scripts/backup.sh
```

备份文件保存在 `backup/` 目录，保留最近 10 个备份。

## 故障排查

### Nginx 无法启动

```bash
cd ~/blog-project
sudo docker-compose logs nginx
```

### 文章未更新

```bash
cd ~/blog-project/my-blog
npx hexo clean
npx hexo generate
```

### 权限问题

```bash
sudo chown -R $USER:$USER ~/blog-project
chmod -R 755 ~/blog-project/nginx/html
```
