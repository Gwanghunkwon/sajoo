@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo ========================================
echo 간단한 GitHub 푸시
echo ========================================
echo.

echo 현재 위치 확인...
cd
echo.

echo Git 상태 확인...
git status --short
echo.

echo 원격 저장소 확인...
git remote -v
echo.

echo ========================================
echo 푸시 시도...
echo ========================================
echo.
echo Personal Access Token을 사용하여 푸시합니다.
echo.

echo ⚠️  Personal Access Token을 사용하려면:
echo    git remote set-url origin https://YOUR_TOKEN@github.com/Gwanghunkwon/sajoo.git
echo.
git remote set-url origin https://github.com/Gwanghunkwon/sajoo.git

git push -u origin main 2>&1

echo.
echo ========================================
echo 완료!
echo ========================================
echo.

pause
