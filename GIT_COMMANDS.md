# Git 명령어 가이드

## GitHub에 코드 푸시하기

### 1. Git 초기화 (이미 완료됨)
```bash
cd "C:\Users\kwon\OneDrive\Desktop\사업비 신청양식\신점"
git init
git branch -M main
```

### 2. 원격 저장소 추가 (이미 완료됨)
```bash
git remote add origin https://github.com/Gwanghunkwon/sajoo.git
```

### 3. 파일 추가 및 커밋 (이미 완료됨)
```bash
git add .
git commit -m "Initial commit: FATE49 AI 통합 운명 분석 플랫폼"
```

### 4. GitHub에 푸시
```bash
git push -u origin main
```

**주의**: GitHub 인증이 필요할 수 있습니다. Personal Access Token을 사용하거나 GitHub Desktop을 사용하세요.

## 이후 업데이트

### 코드 변경 후 푸시
```bash
git add .
git commit -m "변경 사항 설명"
git push origin main
```

## GitHub Desktop 사용 (권장)

1. GitHub Desktop 설치: https://desktop.github.com/
2. File > Add Local Repository
3. "C:\Users\kwon\OneDrive\Desktop\사업비 신청양식\신점" 선택
4. Publish repository 클릭

## Personal Access Token 생성

1. GitHub > Settings > Developer settings > Personal access tokens > Tokens (classic)
2. Generate new token
3. 권한 선택: repo (전체)
4. 생성된 토큰 복사
5. 푸시 시 비밀번호 대신 토큰 사용
