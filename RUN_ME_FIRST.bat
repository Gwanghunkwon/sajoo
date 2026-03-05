@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo ========================================
echo FATE49 AI - GitHub 푸시 자동화
echo ========================================
echo.

echo [1/8] 현재 위치 확인...
cd
echo 현재 위치: %CD%
echo.

echo [2/8] Git 설정...
git config --global core.longpaths true
git config --global user.name "Gwanghunkwon"
git config --global user.email "kwon@example.com"
echo ✅ Git 설정 완료
echo.

echo [3/8] Git 저장소 초기화...
if exist ".git" (
    echo .git 폴더가 이미 존재합니다. 삭제하고 다시 시작합니다...
    rmdir /s /q .git
)
git init
echo ✅ Git 저장소 초기화 완료
echo.

echo [4/8] 브랜치 설정...
git branch -M main
echo ✅ 브랜치 설정 완료
echo.

echo [5/8] 원격 저장소 설정...
git remote remove origin 2>nul
git remote add origin https://github.com/Gwanghunkwon/sajoo.git
echo ✅ 원격 저장소 설정 완료
echo.

echo [6/8] 파일 추가...
git add .
echo ✅ 파일 추가 완료
echo.

echo [7/8] 커밋 생성...
git commit -m "Initial commit: FATE49 AI 통합 운명 분석 플랫폼"
if %errorlevel% equ 0 (
    echo ✅ 커밋 완료
) else (
    echo ⚠️  커밋 실패 (변경사항이 없거나 이미 커밋됨)
)
echo.

echo [8/8] GitHub 푸시 시도...
echo.
echo ⚠️  중요: GitHub 인증이 필요할 수 있습니다.
echo    - Personal Access Token이 필요합니다
echo    - 또는 GitHub Desktop 사용을 권장합니다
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
    echo 해결 방법:
    echo 1. GitHub Desktop 사용 (권장)
    echo    - https://desktop.github.com/ 다운로드
    echo    - File ^> Add Local Repository
    echo    - 이 폴더 선택
    echo    - Publish repository 클릭
    echo.
    echo 2. Personal Access Token 사용
    echo    - GitHub ^> Settings ^> Developer settings
    echo    - Personal access tokens ^> Tokens (classic)
    echo    - Generate new token
    echo    - repo 권한 체크
    echo    - 생성된 토큰으로 다시 시도
    echo.
)

pause
