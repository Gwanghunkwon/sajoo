@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo ========================================
echo 새 토큰으로 GitHub 푸시
echo ========================================
echo.

echo [1/3] 원격 저장소 URL 업데이트...
git remote set-url origin https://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@github.com/Gwanghunkwon/sajoo.git
echo ✅ 원격 저장소 URL 업데이트 완료
echo.

echo [2/3] Git 상태 확인...
git status --short
echo.

echo [3/3] GitHub 푸시...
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
    echo 만약 workflow 권한 오류가 나오면:
    echo 1. GitHub > Settings > Developer settings
    echo 2. Personal access tokens > Tokens (classic)
    echo 3. 새 토큰 생성 시 'workflow' 권한 체크 확인
    echo.
)

pause
