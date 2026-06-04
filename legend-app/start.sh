#!/usr/bin/env bash
echo "============================================"
echo "  리얼월드 - 레전드 조직 관리 시스템"
echo "============================================"
echo

if ! command -v node >/dev/null 2>&1; then
  echo "[오류] Node.js가 설치되어 있지 않습니다."
  echo "https://nodejs.org 에서 LTS 버전을 먼저 설치해주세요."
  exit 1
fi

if [ ! -d node_modules ]; then
  echo "[설치] 필요한 파일을 설치합니다... 잠시만 기다려주세요."
  npm install
fi

echo
echo "[실행] 서버를 시작합니다.  브라우저에서 http://localhost:3000 접속하세요."
echo "(종료하려면 Ctrl + C)"
echo
node server.js
