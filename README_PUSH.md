# GitHub 푸시 가이드

## 현재 상황
시크릿 허용 URL이 만료되었거나 404 에러가 발생했습니다.

## 해결 방법

### 방법 1: GitHub Desktop 사용 (가장 쉬움, 권장)

1. GitHub Desktop 설치: https://desktop.github.com/
2. 설치 후 실행
3. File > Add Local Repository
4. 프로젝트 폴더 선택: `C:\Users\kwon\OneDrive\Desktop\사업비 신청양식\신점`
5. "Publish repository" 클릭
6. 저장소 이름: `sajoo`
7. "Publish repository" 클릭
8. 경고가 나오면 "Push anyway" 선택

### 방법 2: 배치 파일 실행

`FINAL_PUSH.bat` 파일을 더블클릭하여 실행하세요.

만약 시크릿 스캔 경고가 나오면:
1. GitHub 저장소로 이동: https://github.com/Gwanghunkwon/sajoo
2. Settings > Security > Secret scanning
3. 경고를 찾아서 "Allow secret" 클릭
4. 다시 푸시 시도

### 방법 3: GitHub 저장소에서 직접 시크릿 허용

1. GitHub 저장소 접속: https://github.com/Gwanghunkwon/sajoo
2. Settings 탭 클릭
3. 왼쪽 사이드바에서 "Security" 클릭
4. "Secret scanning" 섹션 찾기
5. 경고를 찾아서 "Allow secret" 클릭
6. `FINAL_PUSH.bat` 파일 실행

## 추천

**GitHub Desktop 사용을 강력히 권장합니다!**
- 가장 쉬움
- 시크릿 경고를 무시하고 푸시 가능
- 추가 설정 불필요
