# 단계별 실행 가이드

## ⚠️ 중요: 순서대로 실행하세요!

## 1단계: GitHub에 코드 푸시 (필수!)

**코드가 GitHub에 있어야 서버에서 클론할 수 있습니다.**

### 방법 1: GitHub Desktop 사용 (가장 쉬움)

1. GitHub Desktop 다운로드: https://desktop.github.com/
2. 설치 후 실행
3. File > Add Local Repository
4. 프로젝트 폴더 선택: `C:\Users\kwon\OneDrive\Desktop\사업비 신청양식\신점`
5. "Publish repository" 클릭
6. 저장소 이름: `sajoo`
7. "Publish repository" 클릭

### 방법 2: 배치 파일 실행

`RUN_ME_FIRST.bat` 파일 더블클릭

---

## 2단계: SSH 접속

### PowerShell 열기
- Windows 키 누르기
- "PowerShell" 입력
- "Windows PowerShell" 실행

### SSH 접속 명령어

**현재 폴더에서 PowerShell을 열었다면:**
```powershell
ssh -i ".\fate49-key.pem" ubuntu@43.201.70.215
```

**또는 전체 경로:**
```powershell
ssh -i "C:\Users\kwon\OneDrive\Desktop\사업비 신청양식\신점\fate49-key.pem" ubuntu@43.201.70.215
```

### 접속 성공 확인

성공하면 다음과 같이 표시됩니다:
```
Welcome to Ubuntu...
ubuntu@ip-xxx-xxx-xxx-xxx:~$
```

**이제 서버에 접속한 상태입니다!**

---

## 3단계: 서버 설정 (서버에서 실행)

**⚠️ 중요: 이 명령어들은 SSH 접속 후 서버에서 실행해야 합니다!**

SSH 접속 성공 후, 다음 명령어를 **한 번에 복사해서 실행**:

```bash
sudo apt-get update -y && curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash - && sudo apt-get install -y nodejs git && sudo npm install -g pm2 && cd /home/ubuntu && git clone https://github.com/Gwanghunkwon/sajoo.git && cd sajoo/fate49-api && npm install --production && cat > .env << 'EOF'
OPENAI_API_KEY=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
PORT=3000
NODE_ENV=production
EOF
pm2 start src/app.js --name fate49-api && pm2 save && pm2 startup && sudo ufw allow 22,80,443,3000/tcp && sudo ufw --force enable && sleep 5 && curl http://localhost:3000/api/v1/health
```

**또는 단계별로 실행:**

```bash
# 1. 시스템 업데이트 및 Node.js 설치
sudo apt-get update -y
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt-get install -y nodejs git
sudo npm install -g pm2

# 2. 프로젝트 클론
cd /home/ubuntu
git clone https://github.com/Gwanghunkwon/sajoo.git
cd sajoo/fate49-api

# 3. 의존성 설치
npm install --production

# 4. .env 파일 생성
cat > .env << 'EOF'
OPENAI_API_KEY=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
PORT=3000
NODE_ENV=production
EOF

# 5. 앱 시작
pm2 start src/app.js --name fate49-api
pm2 save
pm2 startup

# 6. 방화벽 설정
sudo ufw allow 22,80,443,3000/tcp
sudo ufw --force enable

# 7. 헬스 체크
curl http://localhost:3000/api/v1/health
```

---

## 4단계: 테스트

### 서버에서 테스트
```bash
curl http://localhost:3000/api/v1/health
```

### 로컬에서 테스트 (PowerShell)
```powershell
Invoke-WebRequest -Uri "http://43.201.70.215:3000/api/v1/health"
```

---

## 문제 해결

### SSH 접속 실패
- 키 파일 경로 확인
- 키 파일 속성에서 "차단 해제" 확인
- 보안 그룹에서 SSH (22) 포트 확인

### GitHub 클론 실패
- 먼저 GitHub에 코드를 푸시했는지 확인
- `RUN_ME_FIRST.bat` 실행 또는 GitHub Desktop 사용

### 서버 응답 없음
```bash
# PM2 상태 확인
pm2 status

# 로그 확인
pm2 logs fate49-api

# 재시작
pm2 restart fate49-api
```

---

## 완료!

모든 단계가 완료되면 API 서버가 실행됩니다! 🎉
