@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo ========================================
echo FATE49 AI - GitHub 푸시 완전 자동화
echo ========================================
echo.

echo [1/7] 현재 디렉토리 확인...
cd
echo 현재 위치: %CD%
echo.

echo [2/7] Git 설정...
git config --global core.longpaths true
git config --global user.name "Gwanghunkwon"
git config --global user.email "kwon@example.com"
echo ✅ Git 설정 완료
echo.

echo [3/7] Git 저장소 초기화...
if not exist ".git" (
    git init
    echo ✅ Git 저장소 초기화 완료
) else (
    echo ✅ Git 저장소 이미 존재
)
echo.

echo [4/7] 브랜치 설정...
git branch -M main
echo ✅ 브랜치 설정 완료
echo.

echo [5/7] 원격 저장소 설정...
git remote remove origin 2>nul
git remote add origin https://github.com/Gwanghunkwon/sajoo.git
echo ✅ 원격 저장소 설정 완료
echo.

echo [6/7] 파일 추가...
git add fate49-app/ fate49-api/ templates/ scripts/ .github/ *.md *.bat *.txt .gitignore 2>nul
echo ✅ 파일 추가 완료
echo.

echo [7/7] 커밋 생성...
git commit -m "Initial commit: FATE49 AI 통합 운명 분석 플랫폼" 2>nul
if %errorlevel% equ 0 (
    echo ✅ 커밋 완료
) else (
    echo ⚠️  커밋 실패 (변경사항이 없거나 이미 커밋됨)
)
echo.

echo ========================================
echo GitHub 푸시 시도...
echo ========================================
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
    echo 1. GitHub 인증 필요 (Personal Access Token)
    echo 2. 네트워크 연결 문제
    echo.
    echo 해결 방법:
    echo - GitHub Desktop 사용 권장
    echo - 또는 Personal Access Token 생성 후 다시 시도
    echo.
)

pause
