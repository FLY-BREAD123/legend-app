@echo off
chcp 65001 >nul
echo ============================================
echo   리얼월드 - 레전드 조직 관리 시스템
echo ============================================
echo.
where node >nul 2>nul
if errorlevel 1 (
  echo [오류] Node.js가 설치되어 있지 않습니다.
  echo https://nodejs.org 에서 LTS 버전을 먼저 설치해주세요.
  echo.
  pause
  exit /b
)
if not exist node_modules (
  echo [설치] 필요한 파일을 설치합니다... 잠시만 기다려주세요.
  call npm install
)
echo.
echo [실행] 서버를 시작합니다.  브라우저에서 http://localhost:3000 접속하세요.
echo (종료하려면 이 창에서 Ctrl + C)
echo.
node server.js
pause
