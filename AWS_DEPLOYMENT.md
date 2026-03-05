# AWS EC2 배포 가이드

## 1. AWS EC2 인스턴스 생성

### 1.1 EC2 인스턴스 시작
1. [AWS EC2 콘솔](https://ap-northeast-2.console.aws.amazon.com/ec2/home?region=ap-northeast-2#LaunchInstances:) 접속
2. "인스턴스 시작" 클릭
3. 설정:
   - **이름**: fate49-api-server
   - **AMI**: Ubuntu Server 22.04 LTS (무료 티어 가능)
   - **인스턴스 유형**: t2.micro (무료 티어) 또는 t3.small
   - **키 페어**: 새 키 페어 생성 또는 기존 키 페어 선택
   - **네트워크 설정**: 
     - 보안 그룹 생성
     - SSH (포트 22) 허용
     - HTTP (포트 80) 허용
     - HTTPS (포트 443) 허용
     - 커스텀 TCP (포트 3000) 허용
   - **스토리지**: 8GB (무료 티어)

4. "인스턴스 시작" 클릭

### 1.2 Elastic IP 할당 (선택사항)
1. EC2 콘솔 > Elastic IPs
2. "Elastic IP 주소 할당" 클릭
3. 할당된 IP를 인스턴스에 연결

## 2. 서버 초기 설정

### 2.1 SSH 접속
```bash
ssh -i your-key.pem ubuntu@your-ec2-ip
```

### 2.2 초기 설정 스크립트 실행
```bash
# 스크립트 다운로드 및 실행
curl -o setup-ec2.sh https://raw.githubusercontent.com/Gwanghunkwon/sajoo/main/scripts/setup-ec2.sh
chmod +x setup-ec2.sh
sudo ./setup-ec2.sh
```

또는 수동 설정:
```bash
# 시스템 업데이트
sudo apt-get update
sudo apt-get upgrade -y

# Node.js 18.x 설치
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt-get install -y nodejs

# PM2 설치
sudo npm install -g pm2

# Git 설치
sudo apt-get install -y git

# 프로젝트 클론
cd /home/ubuntu
git clone https://github.com/Gwanghunkwon/sajoo.git fate49-api
cd fate49-api/fate49-api

# 의존성 설치
npm install --production

# .env 파일 생성
nano .env
```

### 2.3 .env 파일 설정
```bash
cd /home/ubuntu/fate49-api/fate49-api
nano .env
```

다음 내용 입력:
```
OPENAI_API_KEY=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
PORT=3000
NODE_ENV=production
```

### 2.4 PM2로 앱 시작
```bash
cd /home/ubuntu/fate49-api/fate49-api
pm2 start src/app.js --name fate49-api
pm2 save
pm2 startup
```

## 3. Nginx 리버스 프록시 설정 (선택사항)

### 3.1 Nginx 설치
```bash
sudo apt-get install -y nginx
```

### 3.2 Nginx 설정
```bash
sudo nano /etc/nginx/sites-available/fate49-api
```

다음 내용 입력:
```nginx
server {
    listen 80;
    server_name your-domain.com;  # 또는 EC2 Elastic IP

    location / {
        proxy_pass http://localhost:3000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_cache_bypass $http_upgrade;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
}
```

### 3.3 Nginx 활성화
```bash
sudo ln -s /etc/nginx/sites-available/fate49-api /etc/nginx/sites-enabled/
sudo nginx -t
sudo systemctl restart nginx
```

## 4. SSL 인증서 설정 (Let's Encrypt)

### 4.1 Certbot 설치
```bash
sudo apt-get install -y certbot python3-certbot-nginx
```

### 4.2 SSL 인증서 발급
```bash
sudo certbot --nginx -d your-domain.com
```

## 5. 방화벽 설정

### 5.1 UFW 설정
```bash
sudo ufw allow 22/tcp
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp
sudo ufw allow 3000/tcp
sudo ufw enable
```

## 6. GitHub Actions 자동 배포 설정

### 6.1 GitHub Secrets 설정
1. GitHub 저장소 > Settings > Secrets and variables > Actions
2. 다음 Secrets 추가:
   - `EC2_HOST`: EC2 인스턴스 IP 주소
   - `EC2_USERNAME`: ubuntu
   - `EC2_SSH_KEY`: SSH 개인 키 내용

### 6.2 자동 배포 활성화
`.github/workflows/deploy.yml` 파일이 있으면 main 브랜치에 푸시할 때마다 자동 배포됩니다.

## 7. 수동 배포

### 7.1 서버에서 직접 배포
```bash
ssh -i your-key.pem ubuntu@your-ec2-ip
cd /home/ubuntu/fate49-api/fate49-api
git pull origin main
npm install --production
pm2 restart fate49-api
```

### 7.2 배포 스크립트 사용
```bash
# 서버에서
cd /home/ubuntu/fate49-api/fate49-api
chmod +x scripts/deploy.sh
./scripts/deploy.sh
```

## 8. 모니터링

### 8.1 PM2 모니터링
```bash
pm2 status
pm2 logs fate49-api
pm2 monit
```

### 8.2 헬스 체크
```bash
curl http://localhost:3000/api/v1/health
```

## 9. 문제 해결

### 9.1 앱이 시작되지 않음
```bash
pm2 logs fate49-api
# 에러 로그 확인
```

### 9.2 포트가 열리지 않음
```bash
sudo netstat -tlnp | grep 3000
# 포트 확인
```

### 9.3 Nginx 오류
```bash
sudo nginx -t
sudo tail -f /var/log/nginx/error.log
```

## 10. 비용 최적화

- t2.micro 인스턴스 사용 (무료 티어)
- Elastic IP는 사용하지 않으면 비용 발생 (선택사항)
- CloudWatch 알람 설정으로 비용 모니터링

## 참고 링크

- [AWS EC2 콘솔](https://ap-northeast-2.console.aws.amazon.com/ec2/home?region=ap-northeast-2#LaunchInstances:)
- [GitHub 저장소](https://github.com/Gwanghunkwon/sajoo)
