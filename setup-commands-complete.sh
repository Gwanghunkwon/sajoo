#!/bin/bash

# FATE49 API 서버 완전 자동 설정 스크립트
# EC2에 SSH 접속 후 이 스크립트를 실행하세요

set -e

echo "========================================"
echo "FATE49 API 서버 자동 설정 시작"
echo "========================================"
echo

# 1. 시스템 업데이트
echo "[1/8] 시스템 업데이트..."
sudo apt-get update -y
sudo apt-get upgrade -y
echo "✅ 시스템 업데이트 완료"
echo

# 2. Node.js 설치
echo "[2/8] Node.js 18.x 설치..."
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt-get install -y nodejs git
sudo npm install -g pm2
echo "✅ Node.js 설치 완료"
node --version
npm --version
echo

# 3. 프로젝트 클론
echo "[3/8] 프로젝트 클론..."
cd /home/ubuntu
if [ -d "sajoo" ]; then
    echo "기존 프로젝트 폴더 삭제 중..."
    rm -rf sajoo
fi
git clone https://github.com/Gwanghunkwon/sajoo.git
cd sajoo/fate49-api
echo "✅ 프로젝트 클론 완료"
echo

# 4. 의존성 설치
echo "[4/8] 의존성 설치..."
npm install --production
echo "✅ 의존성 설치 완료"
echo

# 5. .env 파일 생성
echo "[5/8] 환경 변수 설정..."
cat > .env << 'EOF'
OPENAI_API_KEY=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
PORT=3000
NODE_ENV=production
EOF
echo "✅ 환경 변수 설정 완료"
echo

# 6. 앱 시작
echo "[6/8] 앱 시작..."
pm2 stop fate49-api 2>/dev/null || true
pm2 delete fate49-api 2>/dev/null || true
pm2 start src/app.js --name fate49-api
pm2 save
pm2 startup
echo "✅ 앱 시작 완료"
echo

# 7. 방화벽 설정
echo "[7/8] 방화벽 설정..."
sudo ufw allow 22,80,443,3000/tcp
sudo ufw --force enable
echo "✅ 방화벽 설정 완료"
echo

# 8. 헬스 체크
echo "[8/8] 헬스 체크..."
sleep 5
if curl -f http://localhost:3000/api/v1/health > /dev/null 2>&1; then
    echo "✅ 서버가 정상적으로 실행 중입니다!"
    echo
    echo "========================================"
    echo "설정 완료!"
    echo "========================================"
    echo
    echo "서버 정보:"
    echo "  공용 IP: 43.201.70.215"
    echo "  API URL: http://43.201.70.215:3000/api/v1"
    echo
    echo "테스트 명령어:"
    echo "  curl http://43.201.70.215:3000/api/v1/health"
    echo
    curl http://localhost:3000/api/v1/health
    echo
else
    echo "⚠️  서버 응답 확인 중 문제가 발생했습니다."
    echo "PM2 로그 확인: pm2 logs fate49-api"
    pm2 logs fate49-api --lines 20
fi
echo

echo "다음 명령어로 서버 상태 확인:"
echo "  pm2 status"
echo "  pm2 logs fate49-api"
echo
