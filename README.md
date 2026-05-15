# 部署指南

## 快速部署到 Vercel

### 方法一：使用 Vercel CLI

```bash
npm i -g vercel
cd dinosaur-toy-page
vercel
```

### 方法二：GitHub 集成

1. 将此项目推送到 GitHub 仓库
2. 访问 https://vercel.com/new
3. 导入仓库
4. 点击 Deploy

### 方法三：手动部署

1. 打包：`zip -r dinosaur-toy-page.zip index.html`
2. 访问 https://vercel.com/new
3. 上传 zip 文件

## 项目结构

```
dinosaur-toy-page/
├── index.html          # 主页面（完整产品页）
├── README.md          # 部署指南
└── SPEC.md           # 设计规范文档
```

## Vercel 配置

如需自定义域名或其他设置，可添加 `vercel.json`（可选）。
