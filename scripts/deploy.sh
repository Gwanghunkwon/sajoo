#!/bin/bash

# FATE49 API 배포 스크립트

echo "🚀 FATE49 API 배포 시작..."

# 프로젝트 디렉토리로 이동
cd /home/ubuntu/fate49-api || exit

# Git 최신 코드 가져오기
echo "📥 Git 최신 코드 가져오기..."
git pull origin main

# 의존성 설치
echo "📦 의존성 설치..."
npm install --production

# PM2로 앱 재시작
echo "🔄 앱 재시작..."
pm2 restart fate49-api || pm2 start src/app.js --name fate49-api

# 상태 확인
echo "✅ 배포 완료!"
pm2 status
