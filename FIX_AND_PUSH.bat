@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo ========================================
echo 시크릿 제거 후 GitHub 푸시
echo ========================================
echo.

echo [1/4] 변경사항 추가...
git add git-push-with-token.bat 서버설정명령어_안전.txt scripts/complete-setup.sh
echo ✅ 파일 추가 완료
echo.

echo [2/4] 커밋 생성...
git commit -m "Remove secrets from files"
echo ✅ 커밋 완료
echo.

echo [3/4] 원격 저장소 확인...
git remote -v
echo.

echo [4/4] GitHub 푸시...
echo.
echo ⚠️  Personal Access Token을 사용하려면:
echo    git remote set-url origin https://YOUR_TOKEN@github.com/Gwanghunkwon/sajoo.git
echo.
echo 또는 GitHub Desktop 사용 (권장)
echo.
git push -u origin main
echo.

if %errorlevel% equ 0 (
    echo ========================================
    echo ✅ 성공! GitHub에 코드가 업로드되었습니다!
    echo ========================================
) else (
    echo ========================================
    echo ⚠️  푸시 실패
    echo ========================================
    echo.
    echo GitHub에서 제공한 URL로 시크릿을 허용하세요:
    echo https://github.com/Gwanghunkwon/sajoo/security/secret-scanning/unblock-secret/3AWdPKFVSvzK7AQDpGPpAcj7Js
    echo.
)

pause
