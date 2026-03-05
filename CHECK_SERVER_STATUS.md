# 서버 상태 확인 가이드

## 현재 상태
- ❌ 포트 3000 연결 실패
- ❌ API 응답 없음

## SSH 접속 후 확인할 명령어

### 1. PM2 상태 확인
```bash
pm2 status
```

**예상 결과:**
```
┌─────┬──────────────┬─────────┬─────────┬──────────┐
│ id  │ name         │ status  │ restart │ uptime   │
├─────┼──────────────┼─────────┼─────────┼──────────┤
│ 0   │ fate49-api   │ online  │ 0       │ 5m       │
└─────┴──────────────┴─────────┴─────────┴──────────┘
```

**문제가 있다면:**
- `status`가 `stopped` 또는 `errored` → 앱이 실행되지 않음
- `fate49-api`가 없음 → 앱이 시작되지 않음

### 2. PM2 로그 확인
```bash
pm2 logs fate49-api --lines 50
```

**확인 사항:**
- 에러 메시지가 있는지 확인
- "FATE49 API Server running on port 3000" 메시지가 있는지 확인
- OpenAI API 키 오류가 있는지 확인

### 3. 포트 확인
```bash
sudo netstat -tlnp | grep 3000
```

**예상 결과:**
```
tcp  0  0  0.0.0.0:3000  0.0.0.0:*  LISTEN  node
```

**문제가 있다면:**
- 아무것도 출력되지 않음 → 앱이 포트를 열지 못함

### 4. 프로젝트 확인
```bash
cd /home/ubuntu/sajoo/fate49-api
ls -la
```

**확인 사항:**
- `.env` 파일이 있는지 확인
- `node_modules` 폴더가 있는지 확인

### 5. 앱 수동 시작 (필요시)
```bash
cd /home/ubuntu/sajoo/fate49-api
pm2 stop fate49-api 2>/dev/null || true
pm2 delete fate49-api 2>/dev/null || true
pm2 start src/app.js --name fate49-api
pm2 save
pm2 logs fate49-api
```

### 6. 헬스 체크 (서버에서)
```bash
curl http://localhost:3000/api/v1/health
```

**예상 결과:**
```json
{"status":"ok","timestamp":"2026-03-03T..."}
```

## 일반적인 문제 해결

### 문제 1: 앱이 시작되지 않음
```bash
# 의존성 재설치
cd /home/ubuntu/sajoo/fate49-api
npm install

# .env 파일 확인
cat .env

# 앱 재시작
pm2 restart fate49-api
```

### 문제 2: 포트가 열리지 않음
```bash
# 방화벽 확인
sudo ufw status

# 방화벽 규칙 추가 (필요시)
sudo ufw allow 3000/tcp
```

### 문제 3: GitHub 클론 실패
```bash
# 프로젝트 재클론
cd /home/ubuntu
rm -rf sajoo
git clone https://github.com/Gwanghunkwon/sajoo.git
cd sajoo/fate49-api
npm install --production
```

### 문제 4: Node.js가 설치되지 않음
```bash
# Node.js 재설치
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt-get install -y nodejs
node --version
npm --version
```

## 완전 재설정 (최후의 수단)

```bash
# 모든 것을 처음부터 다시 설정
cd /home/ubuntu
rm -rf sajoo
git clone https://github.com/Gwanghunkwon/sajoo.git
cd sajoo/fate49-api

# .env 파일 생성
cat > .env << 'EOF'
OPENAI_API_KEY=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
PORT=3000
NODE_ENV=production
EOF

# 의존성 설치
npm install --production

# 앱 시작
pm2 stop fate49-api 2>/dev/null || true
pm2 delete fate49-api 2>/dev/null || true
pm2 start src/app.js --name fate49-api
pm2 save

# 로그 확인
pm2 logs fate49-api --lines 20

# 헬스 체크
sleep 3
curl http://localhost:3000/api/v1/health
```

## 확인 후 알려주세요

SSH 접속 후 위 명령어들을 실행하고 결과를 알려주시면, 문제를 정확히 파악하고 해결할 수 있습니다!
