# 🚀 배포 및 테스트 가이드

## 1단계: GitHub에 코드 업로드

### 방법 1: 배치 파일 실행 (권장)

1. `git-push-complete.bat` 파일 더블클릭
2. 자동으로 Git 설정, 커밋, 푸시 시도
3. GitHub 인증이 필요하면 Personal Access Token 사용

### 방법 2: GitHub Desktop 사용

1. GitHub Desktop 설치: https://desktop.github.com/
2. File > Add Local Repository
3. 프로젝트 폴더 선택
4. "Publish repository" 클릭

## 2단계: EC2 서버 설정

### 2-1. 공용 IP 확인

AWS 콘솔에서:
1. EC2 > 인스턴스 메뉴
2. 인스턴스 `i-0a94377b93f73c004` 선택
3. "공용 IPv4 주소" 복사 (예: 3.34.xxx.xxx)

### 2-2. SSH 접속

**Windows PowerShell에서:**
```powershell
# 키 파일 경로 확인 (다운로드한 위치)
ssh -i "C:\Users\kwon\Downloads\fate49-key.pem" ubuntu@공용IP주소
```

또는 `ssh-connect.bat` 파일 실행

### 2-3. 서버 자동 설정

SSH 접속 후 다음 명령어를 **한 번에 복사해서 실행**:

```bash
# 시스템 업데이트 및 Node.js 설치
sudo apt-get update -y
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt-get install -y nodejs git
sudo npm install -g pm2

# 프로젝트 클론
cd /home/ubuntu
git clone https://github.com/Gwanghunkwon/sajoo.git
cd sajoo/fate49-api

# 의존성 설치
npm install --production

# .env 파일 생성
cat > .env << 'EOF'
OPENAI_API_KEY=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
PORT=3000
NODE_ENV=production
EOF

# 앱 시작
pm2 start src/app.js --name fate49-api
pm2 save
pm2 startup

# 방화벽 설정
sudo ufw allow 22,80,443,3000/tcp
sudo ufw --force enable

# 헬스 체크
sleep 5
curl http://localhost:3000/api/v1/health
```

## 3단계: 프론트엔드 API URL 설정

`fate49-app/lib/services/api_service.dart` 파일 수정:

```dart
static const String baseUrl = 'http://공용IP주소:3000/api/v1';
```

예시:
```dart
static const String baseUrl = 'http://3.34.123.456:3000/api/v1';
```

## 4단계: 테스트

### 백엔드 테스트

**서버에서:**
```bash
curl http://localhost:3000/api/v1/health
```

**로컬에서:**
```bash
curl http://공용IP주소:3000/api/v1/health
```

**무료 분석 테스트:**
```bash
curl -X POST http://공용IP주소:3000/api/v1/analyze/free \
  -H "Content-Type: application/json" \
  -d '{
    "name": "홍길동",
    "birthdate": "1990-05-15",
    "birthtime": "14:30",
    "language": "ko"
  }'
```

### 프론트엔드 테스트

```bash
cd fate49-app
flutter pub get
flutter run
```

## 5단계: 문제 해결

### API 연결 안 됨
- EC2 보안 그룹에서 포트 3000 허용 확인
- 방화벽 확인: `sudo ufw status`
- 앱 실행 확인: `pm2 status`

### 앱이 시작되지 않음
```bash
pm2 logs fate49-api
# 로그 확인 후 문제 해결
```

### OpenAI API 오류
- .env 파일의 API 키 확인
- API 사용량 제한 확인

## 완료!

이제 앱이 실행되고 테스트할 수 있습니다!
