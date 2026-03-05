@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo ========================================
echo GitHub 푸시 실행
echo ========================================
echo.

echo [1/4] 변경사항 추가...
git add git-push-with-token.bat 서버설정명령어_안전.txt scripts/complete-setup.sh 2>nul
echo ✅ 파일 추가 완료
echo.

echo [2/4] 커밋 생성...
git commit -m "Remove secrets from files" 2>nul
if %errorlevel% equ 0 (
    echo ✅ 커밋 완료
) else (
    echo ⚠️  커밋 실패 (변경사항이 없거나 이미 커밋됨)
)
echo.

echo [3/4] 원격 저장소 URL 설정...
echo ⚠️  Personal Access Token을 사용하려면:
echo    git remote set-url origin https://YOUR_TOKEN@github.com/Gwanghunkwon/sajoo.git
echo.
git remote set-url origin https://github.com/Gwanghunkwon/sajoo.git
echo ✅ 원격 저장소 URL 설정 완료
echo.

echo [4/4] GitHub 푸시...
git push -u origin main
echo.

if %errorlevel% equ 0 (
    echo ========================================
    echo ✅ 성공! GitHub에 코드가 업로드되었습니다!
    echo ========================================
    echo.
    echo 저장소 확인: https://github.com/Gwanghunkwon/sajoo
) else (
    echo ========================================
    echo ⚠️  푸시 실패
    echo ========================================
    echo.
    echo GitHub에서 시크릿을 허용했는지 확인하세요:
    echo https://github.com/Gwanghunkwon/sajoo/security/secret-scanning/unblock-secret/3AWovoIA7UZeCSNsJyblWVxptd
    echo https://github.com/Gwanghunkwon/sajoo/security/secret-scanning/unblock-secret/3AWdPKFVSvzK7AQDpGPpAcj7Js
    echo.
)

pause
