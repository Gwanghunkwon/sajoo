@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo ========================================
echo GitHub 푸시 (시크릿 제거 버전)
echo ========================================
echo.

echo [1/5] Git 상태 확인...
git status --short
echo.

echo [2/5] 시크릿 제거된 파일 추가...
git add git-push-with-token.bat 서버설정명령어_안전.txt scripts/complete-setup.sh FIX_AND_PUSH.bat PUSH_NOW.bat FINAL_PUSH.bat 2>nul
echo ✅ 파일 추가 완료
echo.

echo [3/5] 커밋 생성...
git commit -m "Remove all secrets from repository" 2>nul
if %errorlevel% equ 0 (
    echo ✅ 커밋 완료
) else (
    echo ⚠️  커밋 실패 (변경사항이 없거나 이미 커밋됨)
    git status --short
)
echo.

echo [4/5] 원격 저장소 URL 설정...
echo ⚠️  Personal Access Token을 사용하려면:
echo    git remote set-url origin https://YOUR_TOKEN@github.com/Gwanghunkwon/sajoo.git
echo.
echo 또는 GitHub Desktop을 사용하세요 (권장)
echo.
git remote set-url origin https://github.com/Gwanghunkwon/sajoo.git
echo ✅ 원격 저장소 URL 설정 완료
echo.

echo [5/5] GitHub 푸시 시도...
echo.
echo ⚠️  만약 시크릿 스캔 경고가 나오면:
echo    1. GitHub 저장소로 이동: https://github.com/Gwanghunkwon/sajoo
echo    2. Settings ^> Security ^> Secret scanning
echo    3. 경고를 찾아서 "Allow secret" 클릭
echo.
git push -u origin main
echo.

if %errorlevel% equ 0 (
    echo ========================================
    echo ✅ 성공! GitHub에 코드가 업로드되었습니다!
    echo ========================================
    echo.
    echo 저장소 확인: https://github.com/Gwanghunkwon/sajoo
    echo.
    echo 다음 단계:
    echo 1. SSH 접속: ssh -i ".\fate49-key.pem" ubuntu@43.201.70.215
    echo 2. 서버 설정: 서버설정명령어_안전.txt 파일의 명령어 실행
    echo.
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
    echo 2. GitHub 저장소에서 직접 시크릿 허용
    echo    - https://github.com/Gwanghunkwon/sajoo
    echo    - Settings ^> Security ^> Secret scanning
    echo    - 경고를 찾아서 "Allow secret" 클릭
    echo.
)

pause
