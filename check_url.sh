#!/usr/bin/env bash
# 배포된 Pages 주소가 실제로 200으로 열리는지 확인한다.
# 사용법: ./check_url.sh [url]   (기본 https://dingkoh.github.io/nhatrang-map/)
set -uo pipefail

URL="${1:-https://dingkoh.github.io/nhatrang-map/}"
for i in $(seq 1 40); do
  CODE="$(curl -s -o /tmp/nhatrang_page.html -w '%{http_code}' -L --max-time 20 "$URL" || true)"
  TITLE="$(grep -o '<title>[^<]*</title>' /tmp/nhatrang_page.html 2>/dev/null | head -1)"
  echo "[$i] $CODE $TITLE"
  if [ "$CODE" = "200" ] && grep -q 'PLACES' /tmp/nhatrang_page.html 2>/dev/null; then
    echo "OK: $URL (지도 스크립트 포함 확인)"
    exit 0
  fi
  sleep 10
done
echo "FAIL: 아직 200이 아니거나 지도 내용이 없습니다 — $URL"
exit 1
