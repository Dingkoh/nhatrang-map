#!/usr/bin/env bash
# 나트랑 동선 지도를 GitHub Pages 저장소에 올린다.
# 사용법: ./deploy.sh              (기본 저장소 Dingkoh/nhatrang-map, 브랜치 main)
#         ./deploy.sh Dingkoh/nhatrang-map
# 저장소는 미리 존재해야 한다(깃허브 앱 토큰에는 저장소 생성 권한이 없다).
set -euo pipefail

REPO="${1:-Dingkoh/nhatrang-map}"
BRANCH="main"
DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$DIR"

if [ ! -d .git ]; then
  git init -q -b "$BRANCH"
  git config user.email "noreply@users.noreply.github.com"
  git config user.name "Dingkoh"
fi

git add -A
if git diff --cached --quiet; then
  echo "변경 없음 — 커밋 생략"
else
  git commit -q -m "Update Nha Trang itinerary map"
fi

git remote remove origin >/dev/null 2>&1 || true
git remote add origin "https://github.com/$REPO.git"

git push -u origin "$BRANCH"

OWNER="${REPO%%/*}"
NAME="${REPO##*/}"
if [ "$NAME" = "$OWNER.github.io" ]; then
  URL="https://$OWNER.github.io/"
else
  URL="https://$OWNER.github.io/$NAME/"
fi
echo "푸시 완료. Pages 주소: $URL"
echo "확인: ./check_url.sh \"$URL\""
