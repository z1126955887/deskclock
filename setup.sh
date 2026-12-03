#!/usr/bin/env bash
# 把仓库里的 YOUR_USERNAME 占位符一次性替换成你的 GitHub 用户名
# 用法：在 Git Bash 里执行  bash setup.sh 你的用户名
set -e

if [ -z "$1" ]; then
  echo "用法: bash setup.sh 你的GitHub用户名"
  echo "例:   bash setup.sh zhangsan"
  exit 1
fi

USERNAME="$1"

if [[ ! "$USERNAME" =~ ^[A-Za-z0-9-]+$ ]]; then
  echo "错误: GitHub 用户名只能包含英文字母、数字和连字符"
  exit 1
fi

cd "$(dirname "$0")"

python3 - "$USERNAME" <<'PY'
import sys, pathlib
name = sys.argv[1]
root = pathlib.Path(__file__).resolve().parent if '__file__' in globals() else pathlib.Path('.')
for f in ['version.json', 'index.html']:
    p = root / f
    s = p.read_text(encoding='utf-8')
    s = s.replace('YOUR_USERNAME', name)
    p.write_text(s, encoding='utf-8')
    print('已替换:', f)
PY

echo ""
echo "替换完成。现在检查 version.json："
cat version.json
echo ""
echo "下一步："
echo "  1. 检查无误后 git add -A && git commit -m 'Setup username' && git push"
echo "  2. 到 GitHub 仓库 Settings → Pages → Source 选 main / root，开启 Pages"
echo "  3. 设备升级台填 https://${USERNAME}.github.io/deskclock/version.json"
