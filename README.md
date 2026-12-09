# 昆虫记自然教育 · 换赛道方案站点

静态站点，可直接用 GitHub Pages 发布。

## 内容

- `index.html` — 换赛道方案报告（自包含，无外部依赖）
- `sample-script.md` — 3 分钟儿童科普脚本样例（圣甲虫滚粪球）
- `images/cover.png` — 绘本风插画：夜观萤火虫（封面/宣传用）
- `images/scarab.png` — 绘本风插画：圣甲虫与粪球（内页用）

## 发布到 GitHub Pages

```powershell
cd "C:\Users\汪洪啸\Doubao\chats\2026-12-09\new-chat\site"
git remote add origin https://github.com/<你的用户名>/<仓库名>.git
git push -u origin main
```

推送后在仓库 Settings → Pages 里把 Source 设为 `main` 分支 `/ (root)`，约 1 分钟后可通过
`https://<你的用户名>.github.io/<仓库名>/` 访问。

## 说明

《昆虫记》为公有领域作品。本仓库内容为基于原著自行重写，未使用任何他人译本或插图；
插画由本地部署的 SDXL 模型生成。