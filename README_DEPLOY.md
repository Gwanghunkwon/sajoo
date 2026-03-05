# 🚀 배포 완료 가이드

## ✅ 완료된 작업

1. ✅ 프로젝트 코드 작성 완료
2. ✅ Git 저장소 준비 완료
3. ✅ AWS 배포 스크립트 작성 완료
4. ✅ 자동 설정 스크립트 작성 완료

## 📋 남은 작업 (수동)

### 1. GitHub에 코드 업로드

**가장 쉬운 방법: GitHub Desktop 사용**

1. GitHub Desktop 다운로드: https://desktop.github.com/
2. 설치 후 실행
3. File > Add Local Repository
4. 이 폴더 선택: `C:\Users\kwon\OneDrive\Desktop\사업비 신청양식\신점`
5. "Publish repository" 클릭
6. 저장소 이름: `sajoo`
7. "Publish repository" 클릭

**또는 배치 파일 실행:**

1. `git-push.bat` 파일 더블클릭
2. 마지막에 나오는 안내에 따라 `git push -u origin main` 실행

### 2. AWS EC2 인스턴스 생성

1. [AWS EC2 콘솔](https://ap-northeast-2.console.aws.amazon.com/ec2/home?region=ap-northeast-2#LaunchInstances:) 접속
2. "인스턴스 시작" 클릭
3. 설정:
   - **이름**: `fate49-api-server`
   - **AMI**: Ubuntu Server 22.04 LTS (무료 티어 가능)
   - **인스턴스 유형**: `t2.micro`
   - **키 페어**: 새로 생성 (예: `fate49-key`)
   - **네트워크 설정**:
     - 보안 그룹 생성
     - SSH (22), HTTP (80), HTTPS (443), Custom TCP (3000) 허용
   - **스토리지**: 8GB
4. "인스턴스 시작" 클릭
5. 생성된 키 파일(.pem) 다운로드

### 3. 서버 자동 설정

**SSH 접속:**
```bash
ssh -i fate49-key.pem ubuntu@your-ec2-ip
```

**자동 설정 실행:**
```bash
# 한 번에 모든 설정
curl -o setup.sh https://raw.githubusercontent.com/Gwanghunkwon/sajoo/main/scripts/complete-setup.sh
chmod +x setup.sh
./setup.sh
```

또는 수동 설정:
```bash
# 시스템 업데이트
sudo apt-get update -y
sudo apt-get upgrade -y

# Node.js 설치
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
```

### 4. 테스트

```bash
# 서버에서
curl http://localhost:3000/api/v1/health

# 로컬에서 (EC2 IP 주소 사용)
curl http://your-ec2-ip:3000/api/v1/health
```

### 5. 프론트엔드 API URL 설정

`fate49-app/lib/services/api_service.dart` 파일 수정:
```dart
static const String baseUrl = 'http://your-ec2-ip:3000/api/v1';
```

## 📝 참고 문서

- [빠른 시작](QUICK_START.md)
- [AWS 배포 가이드](AWS_DEPLOYMENT.md)
- [GitHub 설정](GITHUB_SETUP.md)
- [지금 바로 배포](DEPLOY_NOW.md)

## ⚠️ 문제 해결

### GitHub 푸시 오류
- Personal Access Token 생성 필요
- GitHub Desktop 사용 권장

### SSH 접속 오류
```bash
chmod 400 fate49-key.pem
ssh -i fate49-key.pem ubuntu@your-ec2-ip
```

### 포트 접근 불가
- EC2 보안 그룹에서 포트 3000 허용 확인
- 방화벽 확인: `sudo ufw status`

### 앱이 시작되지 않음
```bash
pm2 logs fate49-api
# 로그 확인 후 문제 해결
```

## 🎉 완료!

모든 설정이 완료되면 API 서버가 실행됩니다!
