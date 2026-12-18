# 准妈妈全孕期营养·禁忌·产检管家（2026–2027）

专为 **28岁准妈妈（末次月经 2026-11-09 · 预产期 2027-08-16 · 初始体重 58.4kg）** 定制的零依赖单页 Web 应用 + GitHub 云端同步后端。

## 目录结构
- `index.html`：全合一前端页面（无任何第三方外链依赖，国内微信/手机浏览器秒开，包含实时孕周、孕妇饮食禁忌检索百科、天维美 Nature Made 孕妇复维+DHA 精准拆解与29项营养素缺口表、13次产检日历与 `.ics` 导出、58.4kg 体重增长走廊曲线、GitHub 云同步面板）。
- `data/state.json`：GitHub 云端持久化状态库（存储产检打卡、产检备注、身高/体重记录与日常习惯打卡）。
- `.github/workflows/deploy.yml`：GitHub Actions 自动发布到 GitHub Pages 工作流。
- `deploy_to_github.sh`：一键推送部署脚本。
- `孕期精准营养指南.md` / `孕检日历_2026-2027.md` / `孕检日历_2026-2027.ics`：配套详细文档与离线日历。

---

## 3 步部署到你的 GitHub 实现手机在线访问

### 第 1 步：在 GitHub 新建一个仓库
登录 GitHub → 右上角 `+` → **New repository**：
- Repository name 填例如 `baby-guide`
- 若使用免费版 GitHub Pages，选择 **Public**（若你有 GitHub Pro，也可设为 Private 开启 Pages；注意不要把任何个人证件号写进备注）
- **不要**勾选 Add a README，直接点 **Create repository**，复制仓库地址（如 `https://github.com/你的用户名/baby-guide.git`）。

### 第 2 步：一键推送
在终端运行（或者直接把你的仓库地址发给 AI 助手帮你执行）：
```bash
cd /Users/leo/Documents/Antigravity/Baby
./deploy_to_github.sh https://github.com/你的用户名/baby-guide.git
```

### 第 3 步：开启 GitHub Pages（仅首次点一次）
1. 打开 `https://github.com/你的用户名/baby-guide/settings/pages`
2. 在 **Build and deployment → Source** 中选择 **GitHub Actions**
3. 等待约 30～60 秒，你们夫妻俩即可在微信、iPhone Safari（可点“添加到主屏幕”变成桌面 App！）或电脑随时访问：
   `https://你的用户名.github.io/baby-guide/`

---

## 开启夫妻双手机云端数据同步（GitHub Serverless 后端）
本应用无需租用任何云服务器，直接将你自己的 GitHub 仓库 `data/state.json` 作为后端数据库：
1. 在 GitHub 生成一个仅授权该仓库 `Contents: Read and write` 的 **Fine-grained Personal Access Token**（网页内“☁️ GitHub 云同步”标签页附详细图文指引）。
2. 在网页的 **☁️ GitHub 云同步** 页面填入 Token 并点保存（Token 仅保存在你自己的手机/电脑本地 `localStorage`，绝不会写入代码或泄露）。
3. 此后任意一方勾选产检完成、填写 B 超备注或记录每周体重，都会自动同步回 GitHub 的 `data/state.json`，另一台手机打开链接即可看到最新进度！
