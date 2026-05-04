@echo off
title 로봇소프트웨어과 홈페이지 서버
echo 서버를 시작하는 중입니다...

:: 1. 백그라운드에서 PowerShell 서버 실행
start /b powershell -ExecutionPolicy Bypass -File "%~dp0run_server.ps1"

:: 2. 서버가 뜰 때까지 잠시 대기 (2초)
timeout /t 2 /nobreak > nul

:: 3. 브라우저로 홈페이지 자동 접속
echo 홈페이지를 연결합니다...
start http://localhost:8081

echo.
echo ======================================================
echo  서버가 정상 작동 중입니다. 이 창을 닫으면 종료됩니다.
echo ======================================================
pause
