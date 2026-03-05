@echo off
chcp 65001 >nul
echo ========================================
echo EC2 서버 자동 설정
echo ========================================
echo.

set EC2_IP=43.201.70.215
set KEY_PATH=C:\Users\kwon\Downloads\fate49-key.pem

echo 공용 IP: %EC2_IP%
echo 키 파일: %KEY_PATH%
echo.

if not exist "%KEY_PATH%" (
    echo ⚠️  키 파일을 찾을 수 없습니다!
    echo 키 파일 경로를 확인하세요: %KEY_PATH%
    echo.
    set /p KEY_PATH="키 파일 경로를 입력하세요: "
)

echo.
echo ========================================
echo SSH 접속 중...
echo ========================================
echo.
echo 접속 후 다음 명령어를 복사해서 실행하세요:
echo.
echo ========================================
echo curl -o setup.sh https://raw.githubusercontent.com/Gwanghunkwon/sajoo/main/EC2_QUICK_SETUP.sh
echo chmod +x setup.sh
echo ./setup.sh
echo ========================================
echo.

ssh -i "%KEY_PATH%" ubuntu@%EC2_IP%

pause
