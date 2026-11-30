#!/bin/bash
# 给一个已编好的 unsigned IPA 补上 MFi 配件身份（certificate.p7b / leaf.cer / private.x963）。
# 身份文件不随源码分发，只能从一份能用的包（例如本仓库 Release 里的 IPA）里取。
#
# 用法：
#   ./scripts/embed-identity.sh 目标.ipa [身份来源.ipa或目录]
# 输出：
#   目标-mfi.ipa（同一目录下），可直接拿去签名安装。
#
# 身份来源默认从环境变量 IDENTITY_IPA 指定的本地文件读取。
set -euo pipefail

usage() { echo "用法：$0 目标.ipa [身份来源.ipa或目录]" >&2; exit 64; }

TARGET="${1:-}"
SOURCE="${2:-${IDENTITY_IPA:-}}"
[ -n "$TARGET" ] || usage
[ -f "$TARGET" ] || { echo "找不到目标包：$TARGET" >&2; exit 66; }
[ -n "$SOURCE" ] || usage

FILES=(certificate.p7b leaf.cer private.x963)

WORK=$(mktemp -d)
trap 'rm -rf "$WORK"' EXIT

# 1. 取身份文件
mkdir -p "$WORK/id"
if [ -d "$SOURCE" ]; then
  for f in "${FILES[@]}"; do
    [ -f "$SOURCE/$f" ] && cp "$SOURCE/$f" "$WORK/id/" || true
  done
elif [ -f "$SOURCE" ]; then
  mkdir -p "$WORK/donor"
  unzip -q "$SOURCE" -d "$WORK/donor"
  DONOR=$(find "$WORK/donor/Payload" -maxdepth 1 -name "*.app" | head -1)
  for f in "${FILES[@]}"; do
    [ -f "$DONOR/$f" ] && cp "$DONOR/$f" "$WORK/id/" || true
  done
else
  echo "身份来源不存在：$SOURCE" >&2; exit 66
fi

for f in "${FILES[@]}"; do
  [ -f "$WORK/id/$f" ] || { echo "身份来源里缺少 $f，无法补齐。换一份带身份的包再试。" >&2; exit 65; }
done

# 2. 解包目标
mkdir -p "$WORK/target"
unzip -q "$TARGET" -d "$WORK/target"
APP=$(find "$WORK/target/Payload" -maxdepth 1 -name "*.app" | head -1)
[ -n "$APP" ] || { echo "目标包里没有 Payload/*.app" >&2; exit 65; }

# 3. 拷进去，弹掉旧签名（重签时会自动重建）
for f in "${FILES[@]}"; do cp "$WORK/id/$f" "$APP/$f"; done
rm -rf "$APP/_CodeSignature"

OUTDIR="$(cd "$(dirname "$TARGET")" && pwd)"
OUT="$OUTDIR/$(basename "${TARGET%.ipa}")-mfi.ipa"
rm -f "$OUT"
( cd "$WORK/target" && zip -qry "$OUT" Payload )

echo "已生成：$OUT"
unzip -l "$OUT" | grep -E "p7b|x963|leaf\.cer" || true
echo
echo "下一步：用你自己的证书重签这个包（TrollStore / Sideloadly / AltStore 等）后安装。"
echo "装好后启动，日志里应出现「已从内置资源载入 MFi 身份，ECDSA 自检通过」。"
