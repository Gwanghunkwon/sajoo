#!/bin/bash

# AWS EC2 서버 초기 설정 스크립트

echo "🔧 AWS EC2 서버 초기 설정 시작..."

# 시스템 업데이트
echo "📦 시스템 업데이트..."
sudo apt-get update
sudo apt-get upgrade -y

# Node.js 18.x LTS 설치
echo "📦 Node.js 설치..."
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt-get install -y nodejs

# PM2 설치
echo "📦 PM2 설치..."
sudo npm install -g pm2

# Git 설치
echo "📦 Git 설치..."
sudo apt-get install -y git

# 프로젝트 디렉토리 생성
echo "📁 프로젝트 디렉토리 생성..."
mkdir -p /home/ubuntu/fate49-api
cd /home/ubuntu/fate49-api

# Git 저장소 클론 (처음만)
if [ ! -d ".git" ]; then
    echo "📥 Git 저장소 클론..."
    git clone https://github.com/Gwanghunkwon/sajoo.git .
fi

# 의존성 설치
echo "📦 의존성 설치..."
npm install --production

# .env 파일 생성 (수동으로 설정 필요)
if [ ! -f ".env" ]; then
    echo "📝 .env 파일 생성..."
    cat > .env << EOF
OPENAI_API_KEY=your_openai_api_key_here
PORT=3000
NODE_ENV=production
EOF
    echo "⚠️  .env 파일을 수정하여 OpenAI API 키를 설정하세요!"
fi

# PM2로 앱 시작
echo "🚀 앱 시작..."
pm2 start src/app.js --name fate49-api
pm2 save
pm2 startup

echo "✅ 설정 완료!"
echo "📝 다음 단계:"
echo "1. .env 파일에 OpenAI API 키 설정"
echo "2. pm2 restart fate49-api 실행"
echo "3. 방화벽 설정 확인 (포트 3000)"
