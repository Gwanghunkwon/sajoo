#!/bin/bash

# 자동 배포 스크립트 (EC2 서버에서 실행)

echo "🚀 FATE49 API 자동 배포 시작..."

# 변수 설정
PROJECT_DIR="/home/ubuntu/fate49-api"
GIT_REPO="https://github.com/Gwanghunkwon/sajoo.git"

# 프로젝트 디렉토리로 이동
cd /home/ubuntu || exit

# Git 저장소 클론 또는 업데이트
if [ -d "fate49-api" ]; then
    echo "📥 Git 저장소 업데이트..."
    cd fate49-api
    git pull origin main
else
    echo "📥 Git 저장소 클론..."
    git clone $GIT_REPO fate49-api
    cd fate49-api
fi

# 백엔드 디렉토리로 이동
cd fate49-api || exit

# 의존성 설치
echo "📦 의존성 설치..."
npm install --production

# .env 파일 확인
if [ ! -f ".env" ]; then
    echo "⚠️  .env 파일이 없습니다. 생성 중..."
    cat > .env << EOF
OPENAI_API_KEY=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
PORT=3000
NODE_ENV=production
EOF
    echo "✅ .env 파일 생성 완료"
fi

# PM2로 앱 시작 또는 재시작
echo "🔄 앱 시작/재시작..."
if pm2 list | grep -q "fate49-api"; then
    pm2 restart fate49-api
else
    pm2 start src/app.js --name fate49-api
    pm2 save
    pm2 startup
fi

# 상태 확인
echo "✅ 배포 완료!"
echo ""
pm2 status
echo ""
echo "🌐 API 테스트:"
echo "curl http://localhost:3000/api/v1/health"
