# WSL 本地开发

在 Ubuntu 中进入 /root/homelan/AstroSelf。需要 Node.js 及 npm。脚本通过 npm 执行固定版本 Bun。

首次安装或锁文件更新后运行

```bash
npm exec --yes --package=bun@1.5.0 -- bun install --frozen-lockfile
```

## 开发预览

在 dev 分支修改文件后运行

```bash
bash scripts/local-site.sh dev
```

在 Windows 浏览器打开 http://localhost:4321 。保存文件后 Astro 自动刷新。按 Ctrl+C 停止。

## 构建预览

```bash
bash scripts/local-site.sh preview
```

脚本先构建，再启动预览。单独构建可运行 `bash scripts/local-site.sh build`。

## 发布

确认预览后，将需要发布的修改提交到 dev，再运行

```bash
bash scripts/local-site.sh publish
```

该命令会获取远程 main，确认可以快进更新，执行构建，然后推送当前 dev 提交到远程 main。推送会触发 Netlify 发布。脚本不会自动提交修改或推送远程 dev。若 main 已分叉，脚本会停止，请先手动处理分支差异。构建成功无法保证线上部署成功，请在 Netlify 查看部署结果。

## 本地配置说明

脚本设置 ASTRO_LOCAL=1，使用仓库内的 Satoshi 字体，并关闭 Vercel 适配器。构建输出位于 dist。常规部署构建继续使用原配置。首次运行 npm exec 可能需要联网下载 Bun。

本地构建检查不涵盖 Netlify 的实际构建环境。发布后请查看 Netlify 部署结果。
