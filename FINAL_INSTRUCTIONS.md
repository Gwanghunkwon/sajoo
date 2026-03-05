# ✅ 최종 실행 가이드

## 공용 IP: 43.201.70.215

## ✅ 완료된 작업

1. ✅ 보안 그룹 설정 완료 (모든 포트 공개 접근 가능)
2. ✅ 프론트엔드 API URL 업데이트 완료 (`43.201.70.215:3000`)
3. ✅ 서버 설정 스크립트 준비 완료

## 🚀 지금 해야 할 일

### 1단계: SSH 접속

**PowerShell에서 실행:**

```powershell
ssh -i "C:\Users\kwon\Downloads\fate49-key.pem" ubuntu@43.201.70.215
```

또는 `connect-and-setup.bat` 파일 더블클릭

### 2단계: 서버 자동 설정

SSH 접속 성공 후, **다음 명령어를 복사해서 실행:**

```bash
curl -o setup.sh https://raw.githubusercontent.com/Gwanghunkwon/sajoo/main/EC2_QUICK_SETUP.sh && chmod +x setup.sh && ./setup.sh
```

이 명령어가 실행되면:
- ✅ 시스템 업데이트
- ✅ Node.js 설치
- ✅ 프로젝트 클론
- ✅ 의존성 설치
- ✅ 환경 변수 설정
- ✅ 앱 시작
- ✅ 방화벽 설정
- ✅ 헬스 체크

**약 5-10분 소요됩니다.**

### 3단계: 테스트

설정 완료 후:

**서버에서:**
```bash
curl http://localhost:3000/api/v1/health
```

**로컬에서 (PowerShell):**
```powershell
curl http://43.201.70.215:3000/api/v1/health
```

**예상 응답:**
```json
{"status":"ok","timestamp":"2026-03-03T..."}
```

## 📱 프론트엔드 테스트

```bash
cd fate49-app
flutter pub get
flutter run
```

## 🆘 문제 해결

### SSH 접속 실패
- 키 파일 경로 확인: `C:\Users\kwon\Downloads\fate49-key.pem`
- 보안 그룹 확인: SSH (22) 포트가 열려있는지 확인

### 서버 응답 없음
```bash
# PM2 상태 확인
pm2 status

# 로그 확인
pm2 logs fate49-api

# 재시작
pm2 restart fate49-api
```

### GitHub 클론 실패
- GitHub에 코드가 푸시되어 있는지 확인
- `RUN_ME_FIRST.bat` 실행하여 GitHub 푸시

## 완료!

서버 설정이 완료되면 API가 실행됩니다! 🎉
