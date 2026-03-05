@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo ========================================
echo FATE49 AI - GitHub 푸시 스크립트
echo ========================================
echo.

echo [1/6] Git 설정 확인...
git config --global core.longpaths true
git config --global --add safe.directory "C:/Users/kwon/OneDrive/Desktop/사업비 신청양식/신점"

echo [2/6] Git 저장소 초기화...
if not exist ".git" (
    git init
    echo ✅ Git 저장소 초기화 완료
) else (
    echo ✅ Git 저장소 이미 존재
)

echo [3/6] 브랜치 설정...
git branch -M main

echo [4/6] 원격 저장소 설정...
git remote remove origin 2>nul
git remote add origin https://github.com/Gwanghunkwon/sajoo.git
echo ✅ 원격 저장소 설정 완료

echo [5/6] 파일 추가...
git add fate49-app/ fate49-api/ templates/ scripts/ .github/ *.md .gitignore
echo ✅ 파일 추가 완료

echo [6/6] 커밋 생성...
git commit -m "Initial commit: FATE49 AI 통합 운명 분석 플랫폼"
echo ✅ 커밋 완료

echo.
echo ========================================
echo 다음 단계:
echo ========================================
echo GitHub에 푸시하려면 다음 명령어를 실행하세요:
echo   git push -u origin main
echo.
echo 또는 GitHub Desktop을 사용하세요:
echo   1. GitHub Desktop 설치
echo   2. File ^> Add Local Repository
echo   3. 이 폴더 선택
echo   4. Publish repository 클릭
echo ========================================
pause
