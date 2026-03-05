# 빠른 시작 가이드

## 1. GitHub에 코드 업로드

### 방법 1: Git 명령어 사용
```bash
cd "C:\Users\kwon\OneDrive\Desktop\사업비 신청양식\신점"
git push -u origin main
```

### 방법 2: GitHub Desktop 사용 (권장)
1. GitHub Desktop 설치: https://desktop.github.com/
2. File > Add Local Repository
3. 프로젝트 폴더 선택
4. Publish repository 클릭

## 2. AWS EC2 서버 설정

### 2.1 EC2 인스턴스 생성
1. [AWS EC2 콘솔](https://ap-northeast-2.console.aws.amazon.com/ec2/home?region=ap-northeast-2#LaunchInstances:) 접속
2. 인스턴스 시작
3. Ubuntu 22.04 LTS 선택
4. t2.micro (무료 티어) 선택
5. 보안 그룹 설정:
   - SSH (22)
   - HTTP (80)
   - HTTPS (443)
   - Custom TCP (3000)

### 2.2 서버 접속 및 설정
```bash
# SSH 접속
ssh -i your-key.pem ubuntu@your-ec2-ip

# 초기 설정
sudo apt-get update
sudo apt-get upgrade -y
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt-get install -y nodejs
sudo npm install -g pm2
sudo apt-get install -y git

# 프로젝트 클론
cd /home/ubuntu
git clone https://github.com/Gwanghunkwon/sajoo.git
cd sajoo/fate49-api

# 의존성 설치
npm install --production

# .env 파일 생성
nano .env
# 다음 내용 입력:
# OPENAI_API_KEY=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
# PORT=3000
# NODE_ENV=production

# PM2로 앱 시작
pm2 start src/app.js --name fate49-api
pm2 save
pm2 startup
```

### 2.3 Nginx 설정 (선택사항)
```bash
sudo apt-get install -y nginx
sudo nano /etc/nginx/sites-available/fate49-api
```

다음 내용 입력:
```nginx
server {
    listen 80;
    server_name your-ec2-ip;

    location / {
        proxy_pass http://localhost:3000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_cache_bypass $http_upgrade;
    }
}
```

```bash
sudo ln -s /etc/nginx/sites-available/fate49-api /etc/nginx/sites-enabled/
sudo nginx -t
sudo systemctl restart nginx
```

## 3. 프론트엔드 API URL 설정

`fate49-app/lib/services/api_service.dart` 파일 수정:
```dart
static const String baseUrl = 'http://your-ec2-ip:3000/api/v1';
// 또는 Nginx 사용 시
static const String baseUrl = 'http://your-ec2-ip/api/v1';
```

## 4. 테스트

### 백엔드 테스트
```bash
curl http://your-ec2-ip:3000/api/v1/health
```

### 프론트엔드 테스트
```bash
cd fate49-app
flutter run
```

## 5. 자동 배포 설정

### GitHub Actions 설정
1. GitHub 저장소 > Settings > Secrets and variables > Actions
2. Secrets 추가:
   - `EC2_HOST`: EC2 IP 주소
   - `EC2_USERNAME`: ubuntu
   - `EC2_SSH_KEY`: SSH 개인 키 내용

이제 main 브랜치에 푸시하면 자동으로 배포됩니다!

## 문제 해결

### Git 푸시 오류
- Personal Access Token 생성 필요
- GitHub Desktop 사용 권장

### EC2 접속 오류
- 보안 그룹에서 SSH 허용 확인
- 키 파일 권한 확인: `chmod 400 your-key.pem`

### 앱이 시작되지 않음
```bash
pm2 logs fate49-api
# 로그 확인
```

## 참고 문서

- [AWS 배포 가이드](AWS_DEPLOYMENT.md)
- [GitHub 설정 가이드](GITHUB_SETUP.md)
- [설정 가이드](SETUP.md)
