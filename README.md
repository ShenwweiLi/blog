# 个人博客项目

基于 Hexo + Butterfly 主题的个人博客。

## 项目结构

```
blog-project/
├── my-blog/              # Hexo 博客源码
│   ├── source/           # 文章、图片等源文件
│   ├── themes/           # 主题文件
│   ├── _config.yml       # Hexo 主配置
│   └── _config.butterfly.yml  # Butterfly 主题配置
├── nginx/                # Nginx 配置和静态文件
│   ├── conf/             # Nginx 配置文件
│   └── html/             # 生成的静态网站
├── scripts/              # 项目脚本
│   ├── deploy.sh         # 一键发布脚本
│   ├── setup.sh          # 环境初始化脚本
│   └── backup.sh         # 备份脚本
├── docs/                 # 项目文档
│   ├── deploy.md         # 部署指南
│   └── config.md         # 配置说明
├── assets/               # 项目资源（设计稿、参考等）
├── backup/               # 备份文件
└── docker-compose.yml    # Docker 编排配置
```

## 快速开始

### 1. 环境初始化（首次）

```bash
./scripts/setup.sh
```

### 2. 编写文章

```bash
cd my-blog
npx hexo new "文章标题"
```

### 3. 本地预览

```bash
cd my-blog
npx hexo server
```

### 4. 发布到服务器

```bash
./scripts/deploy.sh
```

## 访问地址

- 博客首页: http://124.221.46.44

## 技术栈

- [Hexo](https://hexo.io/) - 静态网站生成器
- [Butterfly](https://butterfly.js.org/) - Hexo 主题
- [Nginx](https://nginx.org/) - Web 服务器
- [Docker](https://www.docker.com/) - 容器化部署

## 配置文件

| 文件 | 说明 |
|------|------|
| `my-blog/_config.yml` | Hexo 主配置 |
| `my-blog/_config.butterfly.yml` | Butterfly 主题配置 |
| `nginx/conf/nginx.conf` | Nginx 服务器配置 |
| `docker-compose.yml` | Docker 容器编排 |

## 脚本说明

| 脚本 | 功能 |
|------|------|
| `scripts/deploy.sh` | 生成静态文件并部署到 Nginx |
| `scripts/setup.sh` | 初始化项目环境 |
| `scripts/backup.sh` | 备份博客数据 |

## 维护

- 定期运行 `./scripts/backup.sh` 备份数据
- 文章源文件在 `my-blog/source/_posts/` 目录
- 图片资源放在 `my-blog/source/img/` 目录
