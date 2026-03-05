# 지금 바로 배포하기

## 1단계: GitHub에 코드 업로드

### PowerShell에서 실행:

```powershell
cd "C:\Users\kwon\OneDrive\Desktop\사업비 신청양식\신점"
git config --global core.longpaths true
git init
git branch -M main
git remote add origin https://github.com/Gwanghunkwon/sajoo.git
git add .
git commit -m "Initial commit: FATE49 AI"
git push -u origin main
```

**주의**: GitHub 인증이 필요합니다. Personal Access Token을 사용하세요.

## 2단계: AWS EC2 인스턴스 생성

### 방법 1: AWS 콘솔 사용 (권장)

1. [AWS EC2 콘솔](https://ap-northeast-2.console.aws.amazon.com/ec2/home?region=ap-northeast-2#LaunchInstances:) 접속
2. "인스턴스 시작" 클릭
3. 설정:
   - **이름**: fate49-api-server
   - **AMI**: Ubuntu Server 22.04 LTS
   - **인스턴스 유형**: t2.micro (무료 티어)
   - **키 페어**: 새로 생성 (예: fate49-key)
   - **네트워크 설정**: 
     - 보안 그룹 생성
     - SSH (22), HTTP (80), HTTPS (443), Custom TCP (3000) 허용
   - **스토리지**: 8GB
4. "인스턴스 시작" 클릭
5. 생성된 키 파일(.pem) 다운로드

### 방법 2: AWS CLI 사용

```bash
# AWS CLI 설치 필요
chmod +x scripts/aws-create-instance.sh
./scripts/aws-create-instance.sh
```

## 3단계: 서버 자동 설정

### SSH 접속 후 한 번에 실행:

```bash
# SSH 접속
ssh -i your-key.pem ubuntu@your-ec2-ip

# 자동 설정 스크립트 다운로드 및 실행
curl -o setup.sh https://raw.githubusercontent.com/Gwanghunkwon/sajoo/main/scripts/complete-setup.sh
chmod +x setup.sh
./setup.sh
```

또는 수동으로:

```bash
# SSH 접속
ssh -i your-key.pem ubuntu@your-ec2-ip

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
cat > .env << EOF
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
```

## 4단계: 테스트

```bash
# 서버에서
curl http://localhost:3000/api/v1/health

# 로컬에서 (EC2 IP 주소 사용)
curl http://your-ec2-ip:3000/api/v1/health
```

## 5단계: 프론트엔드 API URL 설정

`fate49-app/lib/services/api_service.dart` 파일 수정:

```dart
static const String baseUrl = 'http://your-ec2-ip:3000/api/v1';
```

## 문제 해결

### SSH 접속 오류
```bash
chmod 400 your-key.pem
ssh -i your-key.pem ubuntu@your-ec2-ip
```

### 포트 접근 불가
- EC2 보안 그룹에서 포트 3000 허용 확인
- 방화벽 설정 확인: `sudo ufw status`

### 앱이 시작되지 않음
```bash
pm2 logs fate49-api
# 로그 확인 후 문제 해결
```

## 완료!

이제 API 서버가 실행 중입니다. 프론트엔드 앱에서 EC2 IP 주소로 연결하면 됩니다.
