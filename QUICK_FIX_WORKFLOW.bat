@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo ========================================
echo Workflow 파일 임시 제거
echo ========================================
echo.

echo [1/2] .github/workflows 폴더 확인...
if exist ".github\workflows\deploy.yml" (
    echo 파일 발견: .github\workflows\deploy.yml
    echo.
    echo 이 파일을 임시로 제거하시겠습니까?
    echo (나중에 workflow 권한 추가 후 다시 추가 가능)
    echo.
    pause
    echo.
    echo [2/2] 파일 제거 중...
    del /q ".github\workflows\deploy.yml" 2>nul
    if exist ".github\workflows\deploy.yml" (
        echo ⚠️  파일 제거 실패
    ) else (
        echo ✅ 파일 제거 완료
        echo.
        echo 이제 GitHub Desktop에서 커밋하고 푸시하세요.
    )
) else (
    echo 파일이 없습니다.
)

echo.
pause
