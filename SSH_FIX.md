# SSH 접속 문제 해결

## 현재 문제
1. SSH 접속 실패 (Permission denied)
2. GitHub에 코드가 없어서 스크립트 다운로드 불가

## 해결 순서

### 1단계: GitHub에 코드 푸시 (먼저 필요!)

코드가 GitHub에 있어야 서버에서 클론할 수 있습니다.

**방법 1: 배치 파일 실행**
- `RUN_ME_FIRST.bat` 파일 더블클릭

**방법 2: GitHub Desktop 사용 (권장)**
1. GitHub Desktop 설치: https://desktop.github.com/
2. File > Add Local Repository
3. 프로젝트 폴더 선택
4. "Publish repository" 클릭

### 2단계: SSH 접속

PowerShell에서:

```powershell
ssh -i "C:\Users\kwon\OneDrive\Desktop\사업비 신청양식\신점\fate49-key.pem" ubuntu@43.201.70.215
```

**여전히 실패하면:**
- 키 파일 속성에서 "차단 해제" 확인
- 보안 그룹에서 SSH (22) 포트 확인

### 3단계: 서버 설정 (SSH 접속 성공 후)

**서버에서 실행:**

```bash
# 시스템 업데이트 및 Node.js 설치
sudo apt-get update -y
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt-get install -y nodejs git
sudo npm install -g pm2

# 프로젝트 클론 (GitHub 푸시 후)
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
curl http://localhost:3000/api/v1/health
```

## 중요!

- PowerShell에서 `chmod`, `./setup.sh` 실행 불가 (Linux 명령어)
- 이 명령어들은 SSH 접속 후 서버에서 실행해야 함
- 먼저 GitHub에 코드를 푸시해야 함
