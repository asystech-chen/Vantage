#!/usr/bin/env bash
# sync-test-tree.sh —— 把 Vantage 源码改动同步进【已打补丁的源码树】，
# 以便用「增量构建」快速验证，而不用重跑 make dir（那会 rm -rf 重建整棵树）。
#
# 背景：make dir 的依赖列表里没有 patches/、l10n/、settings/、themes/，
#       所以改了这些文件后 make dir 是空操作、mach build 也不会带上改动。
#
# 用法：
#   ./scripts/sync-test-tree.sh                  # 默认 librewolf-<version>-<release>
#   ./scripts/sync-test-tree.sh librewolf-153.3.0-1
#
# 同步内容：
#   - patches/pref-pane/{librewolf.inc.xhtml,librewolf.js,librewolf.css,category-librewolf.svg}
#   - themes/browser/                                  → 树内 browser/
#   - settings/librewolf.cfg + settings/vantage.cfg    → 树内 lw/（cfg-merge.py 拼合）
#   - l10n/{en-US,en-CA,en-GB,zh-CN,zh-TW,zh-MS} 文案  → 按 message ID 替换/追加（可重复执行）
set -euo pipefail
cd "$(dirname "$0")/.."

TREE="${1:-librewolf-$(cat version)-$(cat release)}"
[ -d "$TREE" ] || { echo "❌ 找不到源码树: $TREE"; exit 1; }
echo ">>> 同步到 $TREE"

cp -v patches/pref-pane/librewolf.inc.xhtml "$TREE/browser/components/preferences/librewolf.inc.xhtml"
cp -v patches/pref-pane/librewolf.js        "$TREE/browser/components/preferences/librewolf.js"
cp -v patches/pref-pane/librewolf.css       "$TREE/browser/themes/shared/preferences/librewolf.css"
[ -f patches/pref-pane/category-librewolf.svg ] && \
  cp -v patches/pref-pane/category-librewolf.svg "$TREE/browser/themes/shared/preferences/category-librewolf.svg"

# Vantage 主题覆盖（与 librewolf-patches.py 的 cp -r ../themes/browser . 一致）
if [ -d themes/browser ]; then
  cp -r themes/browser/. "$TREE/browser/"
fi

python3 scripts/cfg-merge.py --merge --output "$TREE/lw/librewolf.cfg"

python3 - "$TREE" <<'PY'
import sys, pathlib

sys.path.insert(0, str(pathlib.Path("scripts").resolve()))
from l10n_merge import merge_overlay_file

tree = pathlib.Path(sys.argv[1])

def overlay(lang):
    for name in ("preferences.inc.ftl", "preferences.ftl"):
        p = pathlib.Path("l10n") / lang / "browser/browser/preferences" / name
        if p.exists():
            return p
    raise SystemExit(f"no l10n overlay for {lang}")

targets = {
    "en-US": tree / "browser/locales/en-US/browser/preferences/preferences.ftl",
    "en-CA": tree / "lw/l10n/en-CA/browser/browser/preferences/preferences.ftl",
    "en-GB": tree / "lw/l10n/en-GB/browser/browser/preferences/preferences.ftl",
    "zh-CN": tree / "lw/l10n/zh-CN/browser/browser/preferences/preferences.ftl",
    "zh-TW": tree / "lw/l10n/zh-TW/browser/browser/preferences/preferences.ftl",
    "zh-MS": tree / "lw/l10n/zh-MS/browser/browser/preferences/preferences.ftl",
}

for lang, dst in targets.items():
    if not dst.exists():
        print(f"⚠️  目标不存在，跳过: {dst}")
        continue
    replaced, appended, ids = merge_overlay_file(dst, overlay(lang))
    print(f"=  {lang}: replaced {replaced}, appended {appended}")
PY

echo
echo "✅ 同步完成。接下来（示例，DEV 目标）:"
echo "   推荐: ./build.sh linux-x64-dev"
echo "   手动: MOZCONFIG=\"$PWD/assets/mozconfig.linux-x64-dev\" make dev"
