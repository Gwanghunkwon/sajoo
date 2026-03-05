@echo off
chcp 65001 >nul
echo ========================================
echo FATE49 API 서버 SSH 접속
echo ========================================
echo.

set /p EC2_IP="EC2 공용 IP 주소를 입력하세요: "
set /p KEY_PATH="키 파일 경로를 입력하세요 (예: C:\Users\kwon\Downloads\fate49-key.pem): "

echo.
echo SSH 접속 중...
echo 명령어: ssh -i "%KEY_PATH%" ubuntu@%EC2_IP%
echo.

ssh -i "%KEY_PATH%" ubuntu@%EC2_IP%

pause
