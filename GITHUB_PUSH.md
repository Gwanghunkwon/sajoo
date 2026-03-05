# GitHub 푸시 가이드

## 문제 해결

Git에서 파일명이 너무 긴 오류가 발생했습니다. 다음 방법으로 해결하세요:

### 방법 1: Git 설정 변경 (권장)

```bash
git config --global core.longpaths true
```

그 후 다시 시도:
```bash
git add .
git commit -m "Initial commit: FATE49 AI 통합 운명 분석 플랫폼"
git push -u origin main
```

### 방법 2: .gradle 폴더 제외

`.gradle` 폴더는 이미 `.gitignore`에 추가되어 있습니다. 
다시 시도하기 전에 Git 캐시를 정리하세요:

```bash
git rm -r --cached .gradle
git add .
git commit -m "Initial commit: FATE49 AI 통합 운명 분석 플랫폼"
git push -u origin main
```

### 방법 3: GitHub Desktop 사용 (가장 쉬움)

1. GitHub Desktop 설치: https://desktop.github.com/
2. File > Add Local Repository
3. 프로젝트 폴더 선택: `C:\Users\kwon\OneDrive\Desktop\사업비 신청양식\신점`
4. "Publish repository" 클릭
5. 저장소 이름: `sajoo`
6. "Publish repository" 클릭

GitHub Desktop이 자동으로 필요한 파일만 추가하고 푸시합니다.

## 수동 푸시 (Git 명령어)

```bash
# Git 설정
git config --global core.longpaths true

# 프로젝트 폴더로 이동
cd "C:\Users\kwon\OneDrive\Desktop\사업비 신청양식\신점"

# Git 초기화 (이미 되어있으면 생략)
git init
git branch -M main

# 원격 저장소 추가
git remote add origin https://github.com/Gwanghunkwon/sajoo.git

# 파일 추가 (빌드 파일 제외)
git add .

# 커밋
git commit -m "Initial commit: FATE49 AI 통합 운명 분석 플랫폼"

# 푸시
git push -u origin main
```

**주의**: GitHub 인증이 필요할 수 있습니다. Personal Access Token을 사용하세요.

## Personal Access Token 생성

1. GitHub > Settings > Developer settings > Personal access tokens > Tokens (classic)
2. "Generate new token" 클릭
3. Note: "FATE49 Project"
4. 권한 선택: `repo` (전체)
5. "Generate token" 클릭
6. 생성된 토큰 복사 (한 번만 보입니다!)
7. 푸시 시 비밀번호 대신 토큰 사용
