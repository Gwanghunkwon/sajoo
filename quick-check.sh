#!/bin/bash

# 빠른 서버 상태 확인 스크립트
# SSH 접속 후 이 스크립트를 실행하세요

echo "========================================"
echo "FATE49 API 서버 상태 확인"
echo "========================================"
echo

# 1. PM2 상태
echo "[1/5] PM2 상태 확인..."
pm2 status
echo

# 2. 포트 확인
echo "[2/5] 포트 3000 확인..."
sudo netstat -tlnp | grep 3000 || echo "포트 3000이 열려있지 않습니다"
echo

# 3. 프로젝트 확인
echo "[3/5] 프로젝트 확인..."
if [ -d "/home/ubuntu/sajoo/fate49-api" ]; then
    echo "✅ 프로젝트 폴더 존재"
    cd /home/ubuntu/sajoo/fate49-api
    echo "현재 위치: $(pwd)"
    
    if [ -f ".env" ]; then
        echo "✅ .env 파일 존재"
    else
        echo "❌ .env 파일 없음"
    fi
    
    if [ -d "node_modules" ]; then
        echo "✅ node_modules 존재"
    else
        echo "❌ node_modules 없음"
    fi
else
    echo "❌ 프로젝트 폴더 없음"
fi
echo

# 4. 헬스 체크
echo "[4/5] 헬스 체크..."
curl -f http://localhost:3000/api/v1/health 2>/dev/null && echo "✅ 서버 응답 정상" || echo "❌ 서버 응답 없음"
echo

# 5. PM2 로그 (최근 10줄)
echo "[5/5] PM2 로그 (최근 10줄)..."
pm2 logs fate49-api --lines 10 --nostream
echo

echo "========================================"
echo "확인 완료!"
echo "========================================"
