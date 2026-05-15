# 配置说明

## Hexo 主配置 (my-blog/_config.yml)

```yaml
# 网站标题
title: 我的博客
subtitle: ''
description: ''
keywords:
author: 博主
language: zh-CN
timezone: ''

# URL
url: http://124.221.46.44
permalink: :year/:month/:day/:title/
permalink_defaults:
pretty_urls:
  trailing_index: true
  trailing_html: true

# 目录
source_dir: source
public_dir: public
tag_dir: tags
archive_dir: archives
category_dir: categories
code_dir: downloads/code
i18n_dir: :lang
skip_render:

# 写作
new_post_name: :title.md
default_layout: post
titlecase: false
external_link:
  enable: true
  field: site
  exclude: ''
filename_case: 0
render_drafts: false
post_asset_folder: false
relative_link: false
future: true
highlight:
  enable: true
  line_number: true
  auto_detect: false
  tab_replace: ''
  wrap: true
  hljs: false
prismjs:
  enable: false
  preprocess: true
  line_number: true
  tab_replace: ''

# 首页设置
index_generator:
  path: ''
  per_page: 10
  order_by: -date

# 分类和标签
default_category: uncategorized
category_map:
tag_map:

# 元数据元素
date_format: YYYY-MM-DD
time_format: HH:mm:ss
updated_option: mtime

# 分页
per_page: 10
pagination_dir: page

# 包含/排除文件
include:
exclude:
ignore:

# 扩展
theme: butterfly
depploy:
  type: ''
```

## Butterfly 主题配置 (my-blog/_config.butterfly.yml)

### 导航菜单

```yaml
menu:
  首页: / || fas fa-home
  归档: /archives/ || fas fa-archive
  标签: /tags/ || fas fa-tags
  分类: /categories/ || fas fa-folder-open
```

### 社交链接

```yaml
social:
  fab fa-github: https://github.com/yourname || Github
  fas fa-envelope: mailto:your@email.com || Email
```

### 网站图标

```yaml
favicon: /img/favicon.ico
```

### 顶部图片

```yaml
top_img: /img/background.jpg
```

### 底部图片

```yaml
footer_img: /img/background.jpg
```

### 深色模式

```yaml
darkmode:
  enable: true
  button: true
  autoChangeMode: false
```

### 蒙版设置

```yaml
mask:
  header: false
  footer: false
```

### 页脚设置

```yaml
footer:
  nav: false
  owner:
    enable: true
    since: 2025
  copyright:
    enable: true
    version: true
```

## Nginx 配置 (nginx/conf/nginx.conf)

```nginx
server {
    listen 80;
    server_name localhost;
    root /usr/share/nginx/html;
    index index.html;

    location / {
        try_files $uri $uri/ =404;
    }

    error_page 404 /404.html;
}
```

## Docker Compose 配置

```yaml
version: '3'
services:
  nginx:
    image: nginx:alpine
    container_name: blog-nginx
    ports:
      - "80:80"
    volumes:
      - ./nginx/conf/nginx.conf:/etc/nginx/conf.d/default.conf
      - ./nginx/html:/usr/share/nginx/html
    restart: unless-stopped
```

## 配置修改流程

1. 编辑配置文件
2. 本地预览测试
3. 运行 `./scripts/deploy.sh` 发布

## 注意事项

- 修改 `_config.yml` 后需要重启 `hexo server`
- 修改 `_config.butterfly.yml` 后需要重新生成
- Nginx 配置修改后需要重启容器
