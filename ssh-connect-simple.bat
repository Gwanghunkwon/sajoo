@echo off
chcp 65001 >nul
echo ========================================
echo EC2 SSH 접속 도우미
echo ========================================
echo.

echo 1. AWS 콘솔에서 공용 IP 주소를 확인하세요
echo    EC2 ^> 인스턴스 ^> 인스턴스 선택 ^> 공용 IPv4 주소
echo.
set /p EC2_IP="공용 IP 주소를 입력하세요: "

echo.
echo 2. 키 파일 경로를 입력하세요
echo    예: C:\Users\kwon\Downloads\fate49-key.pem
echo.
set /p KEY_PATH="키 파일 경로를 입력하세요: "

echo.
echo ========================================
echo SSH 접속 시도 중...
echo ========================================
echo.

ssh -i "%KEY_PATH%" ubuntu@%EC2_IP%

if %errorlevel% neq 0 (
    echo.
    echo ========================================
    echo 접속 실패
    echo ========================================
    echo.
    echo 가능한 원인:
    echo 1. 보안 그룹에 SSH (22) 규칙이 없음
    echo 2. 인스턴스가 아직 시작되지 않음
    echo 3. 키 파일 경로가 잘못됨
    echo 4. 공용 IP 주소가 잘못됨
    echo.
    echo 해결 방법:
    echo - AWS 콘솔에서 보안 그룹 확인
    echo - 인스턴스 상태 확인 (실행 중이어야 함)
    echo - SSH_CONNECTION_FIX.md 파일 참고
    echo.
)

pause
