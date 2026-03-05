#!/bin/bash

# EC2 서버 완전 자동 설정 스크립트
# 이 스크립트를 EC2 서버에서 실행하세요

echo "🔧 FATE49 API 서버 완전 자동 설정 시작..."

# 시스템 업데이트
echo "📦 시스템 업데이트..."
sudo apt-get update -y
sudo apt-get upgrade -y

# 필수 패키지 설치
echo "📦 필수 패키지 설치..."
sudo apt-get install -y curl wget git build-essential

# Node.js 18.x LTS 설치
echo "📦 Node.js 설치..."
if ! command -v node &> /dev/null; then
    curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
    sudo apt-get install -y nodejs
fi
echo "✅ Node.js 버전: $(node --version)"
echo "✅ npm 버전: $(npm --version)"

# PM2 설치
echo "📦 PM2 설치..."
if ! command -v pm2 &> /dev/null; then
    sudo npm install -g pm2
fi
echo "✅ PM2 설치 완료"

# 프로젝트 디렉토리 생성
echo "📁 프로젝트 디렉토리 설정..."
mkdir -p /home/ubuntu/fate49-api
cd /home/ubuntu

# Git 저장소 클론
if [ ! -d "fate49-api" ] || [ ! -d "fate49-api/.git" ]; then
    echo "📥 Git 저장소 클론..."
    rm -rf fate49-api
    git clone https://github.com/Gwanghunkwon/sajoo.git fate49-api
fi

cd fate49-api/fate49-api || exit

# 의존성 설치
echo "📦 프로젝트 의존성 설치..."
npm install --production

# .env 파일 생성
echo "📝 환경 변수 설정..."
cat > .env << 'EOF'
OPENAI_API_KEY=${OPENAI_API_KEY}
PORT=3000
NODE_ENV=production
EOF

# API 키를 환경 변수에서 읽어서 설정
if [ -z "$OPENAI_API_KEY" ]; then
    echo "⚠️  OPENAI_API_KEY 환경 변수가 설정되지 않았습니다."
    echo "다음 명령어로 설정하세요:"
    echo "export OPENAI_API_KEY='your-api-key-here'"
    echo "또는 .env 파일을 직접 수정하세요."
fi

# PM2로 앱 시작
echo "🚀 앱 시작..."
pm2 start src/app.js --name fate49-api
pm2 save

# PM2 자동 시작 설정
echo "⚙️  PM2 자동 시작 설정..."
sudo env PATH=$PATH:/usr/bin pm2 startup systemd -u ubuntu --hp /home/ubuntu

# 방화벽 설정
echo "🔒 방화벽 설정..."
sudo ufw allow 22/tcp
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp
sudo ufw allow 3000/tcp
sudo ufw --force enable

# 헬스 체크
echo "🏥 헬스 체크..."
sleep 5
curl -f http://localhost:3000/api/v1/health || echo "⚠️  헬스 체크 실패 (앱이 아직 시작 중일 수 있습니다)"

echo ""
echo "✅ 설정 완료!"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "인스턴스 IP: $(curl -s http://169.254.169.254/latest/meta-data/public-ipv4)"
echo ""
echo "PM2 상태 확인:"
pm2 status
echo ""
echo "PM2 로그 확인:"
echo "pm2 logs fate49-api"
echo ""
echo "API 테스트:"
echo "curl http://localhost:3000/api/v1/health"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
