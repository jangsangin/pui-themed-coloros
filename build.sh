#!/usr/bin/env bash
# KernelSU / Magisk / APatch 설치용 모듈 zip 만들기
# 사용법: ./build.sh  →  dist/PUI-Theme-ColorOS17-<version>.zip
# 주의: GitHub의 "Code > Download ZIP"은 폴더가 한 겹 더 들어가서(…-main/module.prop)
#       KernelSU가 모듈로 인식하지 못합니다. 반드시 이 스크립트나 Actions 결과물을 쓰세요.
set -euo pipefail
cd "$(dirname "$0")"
VER=$(sed -n 's/^version=//p' module.prop | tr -d '\r')
OUT="dist/PUI-Theme-ColorOS17-${VER}.zip"
mkdir -p dist
rm -f "$OUT"
# module.prop 이 zip 최상위에 오도록 저장소 루트에서 압축 (개발용 파일 제외)
zip -r -9 -X "$OUT" . \
  -x '.git/*' '.github/*' 'dist/*' '.gitignore' '.gitattributes' 'build.sh' \
     '*.DS_Store' 'Thumbs.db' '*.log' >/dev/null
LIST=$(unzip -Z1 "$OUT")
grep -qx 'module.prop' <<<"$LIST" || { echo "module.prop 이 zip 최상위에 없습니다" >&2; exit 1; }
echo "$OUT"
