# 🚀 지금 바로 실행하세요!

## 공용 IP: 43.201.70.215

## 1단계: SSH 접속

PowerShell에서 실행:

```powershell
ssh -i "C:\Users\kwon\Downloads\fate49-key.pem" ubuntu@43.201.70.215
```

또는 `connect-and-setup.bat` 파일 실행

## 2단계: 서버 자동 설정

SSH 접속 성공 후, **다음 명령어를 한 번에 복사해서 실행**:

```bash
curl -o setup.sh https://raw.githubusercontent.com/Gwanghunkwon/sajoo/main/EC2_QUICK_SETUP.sh && chmod +x setup.sh && ./setup.sh
```

또는 `setup-commands-complete.sh` 파일의 내용을 복사해서 실행

## 3단계: 테스트

설정 완료 후:

```bash
# 서버에서 테스트
curl http://localhost:3000/api/v1/health

# 로컬에서 테스트
curl http://43.201.70.215:3000/api/v1/health
```

## 4단계: 프론트엔드 설정

`fate49-app/lib/services/api_service.dart` 파일 수정:

```dart
static const String baseUrl = 'http://43.201.70.215:3000/api/v1';
```

## 완료!

이제 앱이 실행됩니다! 🎉
