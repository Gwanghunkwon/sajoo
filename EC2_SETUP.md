# EC2 서버 설정 가이드

## 인스턴스 정보
- 인스턴스 ID: i-0a94377b93f73c004
- 상태: 실행 중

## 1. 공용 IP 확인

AWS 콘솔에서:
1. EC2 > 인스턴스 메뉴로 이동
2. 인스턴스 `i-0a94377b93f73c004` 선택
3. "공용 IPv4 주소" 복사 (예: 3.34.xxx.xxx)

## 2. SSH 접속

PowerShell에서 실행:
```powershell
# 키 파일 경로 확인 (다운로드한 위치)
ssh -i "C:\Users\kwon\Downloads\fate49-key.pem" ubuntu@공용IP주소
```

## 3. 서버 자동 설정

SSH 접속 후 다음 명령어를 복사해서 실행:

```bash
# 한 번에 모든 설정
curl -o setup.sh https://raw.githubusercontent.com/Gwanghunkwon/sajoo/main/scripts/complete-setup.sh
chmod +x setup.sh
./setup.sh
```

## 4. 수동 설정 (자동 스크립트가 안 될 경우)

```bash
# 시스템 업데이트
sudo apt-get update -y
sudo apt-get upgrade -y

# Node.js 18.x 설치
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

## 5. 테스트

```bash
# 서버에서
curl http://localhost:3000/api/v1/health

# 로컬에서 (공용 IP 사용)
curl http://공용IP주소:3000/api/v1/health
```

## 6. 프론트엔드 API URL 설정

`fate49-app/lib/services/api_service.dart` 파일 수정:
```dart
static const String baseUrl = 'http://공용IP주소:3000/api/v1';
```

## 문제 해결

### SSH 접속 오류
```bash
# 키 파일 권한 설정 (Windows에서는 필요 없지만 확인)
# PowerShell에서
ssh -i "키파일경로\fate49-key.pem" ubuntu@공용IP주소
```

### 포트 접근 불가
- EC2 보안 그룹에서 포트 3000 허용 확인
- 방화벽 확인: `sudo ufw status`

### 앱이 시작되지 않음
```bash
pm2 logs fate49-api
pm2 status
```
