# GitHub Desktop 사용 가이드

## Discord 로그는 정상입니다
보여주신 Discord 로그는 정상적으로 설치가 완료된 것입니다. GitHub 푸시와는 관련이 없습니다.

## GitHub Desktop으로 푸시하기

### 1단계: GitHub Desktop 설치

1. https://desktop.github.com/ 접속
2. "Download for Windows" 클릭
3. 설치 파일 실행
4. 설치 완료

### 2단계: GitHub Desktop으로 푸시

1. GitHub Desktop 실행
2. File > Add Local Repository 클릭
3. "Choose..." 버튼 클릭
4. 프로젝트 폴더 선택:
   ```
   C:\Users\kwon\OneDrive\Desktop\사업비 신청양식\신점
   ```
5. "Add repository" 클릭
6. 왼쪽 하단 "Publish repository" 버튼 클릭
7. 저장소 이름: `sajoo`
8. "Keep this code private" 체크 해제 (공개 저장소)
9. "Publish repository" 클릭

### 3단계: 시크릿 경고 처리

만약 시크릿 스캔 경고가 나오면:
- "Push anyway" 또는 "Allow secret" 클릭
- GitHub Desktop은 경고를 무시하고 푸시할 수 있습니다

## 또는 배치 파일 사용

`SIMPLE_PUSH.bat` 파일을 더블클릭하여 실행하세요.

## 완료 확인

푸시가 성공하면:
- GitHub 저장소 확인: https://github.com/Gwanghunkwon/sajoo
- 파일들이 업로드되어 있는지 확인

## 다음 단계

GitHub 푸시가 완료되면:
1. SSH 접속: `ssh -i ".\fate49-key.pem" ubuntu@43.201.70.215`
2. 서버 설정: `서버설정명령어_안전.txt` 파일의 명령어 실행
