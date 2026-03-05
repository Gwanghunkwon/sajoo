#!/bin/bash

# Git 저장소 초기화 및 GitHub 푸시 스크립트

echo "🔧 Git 저장소 초기화..."

# Git 초기화
git init
git branch -M main

# 원격 저장소 추가
git remote add origin https://github.com/Gwanghunkwon/sajoo.git || git remote set-url origin https://github.com/Gwanghunkwon/sajoo.git

# 파일 추가
git add .

# 커밋
git commit -m "Initial commit: FATE49 AI 통합 운명 분석 플랫폼

- Flutter 모바일 앱 구현
- Node.js 백엔드 API 구현
- OpenAI API 연동
- 교집합 알고리즘 구현
- 결제 시스템 연동 준비
- PDF 저장 기능
- 연령대별 분석 기능
- 다국어 지원 (한국어/영어)
- AWS EC2 배포 설정
- GitHub Actions 자동 배포 설정"

# GitHub에 푸시
echo "📤 GitHub에 푸시 중..."
git push -u origin main

echo "✅ 완료!"
