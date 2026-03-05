# 🚀 시작하기

## 현재 상태

✅ 프로젝트 코드 작성 완료
✅ Git 저장소 초기화 완료
✅ 커밋 준비 완료
⏳ GitHub 푸시 대기 중 (인증 필요)
⏳ AWS EC2 인스턴스 생성 대기 중

## 다음 단계

### 1. GitHub에 코드 업로드

**방법 1: GitHub Desktop 사용 (가장 쉬움)**
1. GitHub Desktop 설치: https://desktop.github.com/
2. File > Add Local Repository
3. 이 폴더 선택: `C:\Users\kwon\OneDrive\Desktop\사업비 신청양식\신점`
4. "Publish repository" 클릭
5. 저장소 이름: `sajoo`
6. "Publish repository" 클릭

**방법 2: Git 명령어 사용**
```bash
# 이 폴더에서 실행
git push -u origin main
```
**주의**: GitHub 인증이 필요합니다. Personal Access Token을 사용하세요.

### 2. AWS EC2 인스턴스 생성

1. [AWS EC2 콘솔](https://ap-northeast-2.console.aws.amazon.com/ec2/home?region=ap-northeast-2#LaunchInstances:) 접속
2. "인스턴스 시작" 클릭
3. 설정:
   - **이름**: fate49-api-server
   - **AMI**: Ubuntu Server 22.04 LTS
   - **인스턴스 유형**: t2.micro (무료 티어)
   - **키 페어**: 새로 생성
   - **보안 그룹**: SSH(22), HTTP(80), HTTPS(443), Custom TCP(3000) 허용
4. "인스턴스 시작" 클릭

### 3. 서버 자동 설정

SSH 접속 후 다음 명령어 실행:

```bash
# 자동 설정 스크립트 실행
curl -o setup.sh https://raw.githubusercontent.com/Gwanghunkwon/sajoo/main/scripts/complete-setup.sh
chmod +x setup.sh
./setup.sh
```

또는 수동으로:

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

## 완료 확인

```bash
# 서버에서
curl http://localhost:3000/api/v1/health

# 로컬에서 (EC2 IP 사용)
curl http://your-ec2-ip:3000/api/v1/health
```

## 문제 해결

- **Git 푸시 오류**: Personal Access Token 필요
- **SSH 접속 오류**: 키 파일 권한 확인 (`chmod 400 key.pem`)
- **포트 접근 불가**: 보안 그룹 설정 확인

## 참고 문서

- [빠른 시작 가이드](QUICK_START.md)
- [AWS 배포 가이드](AWS_DEPLOYMENT.md)
- [GitHub 설정 가이드](GITHUB_SETUP.md)
