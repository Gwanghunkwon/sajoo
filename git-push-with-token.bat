@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo ========================================
echo GitHub 푸시 (토큰 사용)
echo ========================================
echo.

echo [1/5] Git 설정 확인...
git config user.name "Gwanghunkwon"
git config user.email "kwon@example.com"
echo ✅ Git 설정 완료
echo.

echo [2/5] 필요한 파일만 추가...
git add fate49-app/ fate49-api/ templates/ scripts/ .github/ *.md *.bat *.txt .gitignore 2>nul
echo ✅ 파일 추가 완료
echo.

echo [3/5] 커밋 생성...
git commit -m "Initial commit: FATE49 AI 통합 운명 분석 플랫폼" 2>nul
if %errorlevel% equ 0 (
    echo ✅ 커밋 완료
) else (
    echo ⚠️  커밋 실패 (변경사항이 없거나 이미 커밋됨)
)
echo.

echo [4/5] 원격 저장소 확인...
git remote -v
echo.
echo ⚠️  중요: GitHub 인증이 필요합니다.
echo    방법 1: Personal Access Token 사용
echo      git remote set-url origin https://YOUR_TOKEN@github.com/Gwanghunkwon/sajoo.git
echo.
echo    방법 2: GitHub Desktop 사용 (권장)
echo      https://desktop.github.com/
echo.

echo [5/5] GitHub 푸시 시도...
echo ⚠️  인증이 필요하면 Personal Access Token을 사용하세요.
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
    echo 가능한 원인:
    echo 1. GitHub 시크릿 스캔 경고
    echo 2. 네트워크 연결 문제
    echo.
    echo 해결 방법:
    echo - GitHub에서 시크릿 허용 URL 방문
    echo - 또는 GitHub Desktop 사용
    echo.
)

pause
