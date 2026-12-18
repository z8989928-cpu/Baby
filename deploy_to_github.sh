#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

if [ $# -lt 1 ]; then
  echo "用法: ./deploy_to_github.sh <你的GitHub仓库地址>"
  echo "示例: ./deploy_to_github.sh https://github.com/你的用户名/baby-guide.git"
  exit 1
fi

REPO_URL="$1"

if git remote get-url origin >/dev/null 2>&1; then
  git remote set-url origin "$REPO_URL"
else
  git remote add origin "$REPO_URL"
fi

git add -A
if ! git diff --cached --quiet; then
  git commit -m "chore: update pregnancy guide & state"
fi

git branch -M main
git push -u origin main

# Extract owner and repo for friendly Pages URL preview
CLEAN=$(echo "$REPO_URL" | sed -E 's#^(https://github.com/|git@github.com:)##; s#\.git$##')
OWNER=$(echo "$CLEAN" | cut -d'/' -f1)
REPO=$(echo "$CLEAN" | cut -d'/' -f2)

echo ""
echo "✅ 代码已成功推送到 GitHub ($OWNER/$REPO)！"
echo "👉 最后一步开启在线访问："
echo "   打开 https://github.com/$OWNER/$REPO/settings/pages"
echo "   在 Build and deployment -> Source 下拉选择 【GitHub Actions】（或 Deploy from a branch -> main）"
echo "   等待约 30~60 秒后，即可通过手机/微信/电脑访问："
echo "   🌐 https://$OWNER.github.io/$REPO/"
