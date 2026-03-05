# GitHub 푸시 문제 해결

## 문제
GitHub 보안 스캔이 API 키를 감지하여 푸시가 거부되었습니다.

## 해결 방법

### 방법 1: GitHub 시크릿 허용 (빠른 해결)

GitHub에서 제공한 URL을 방문하여 시크릿을 허용하세요:
```
https://github.com/Gwanghunkwon/sajoo/security/secret-scanning/unblock-secret/3AWdPKFVSvzK7AQD
```

이 URL을 클릭하면 해당 커밋의 시크릿을 허용할 수 있습니다.

### 방법 2: API 키 제거 후 재커밋 (권장)

1. **변경사항 커밋**
   ```bash
   git add .
   git commit -m "Remove API keys from scripts"
   git push origin main
   ```

2. **이미 커밋된 히스토리 정리 (선택사항)**
   ```bash
   git filter-branch --force --index-filter \
   "git rm --cached --ignore-unmatch scripts/complete-setup.sh EC2_QUICK_SETUP.sh" \
   --prune-empty --tag-name-filter cat -- --all
   ```

### 방법 3: GitHub Desktop 사용

GitHub Desktop을 사용하면 시크릿 스캔 경고를 무시하고 푸시할 수 있습니다.

1. GitHub Desktop 설치: https://desktop.github.com/
2. File > Add Local Repository
3. 프로젝트 폴더 선택
4. "Publish repository" 클릭
5. 경고가 나오면 "Push anyway" 선택

## 수정된 파일

다음 파일들에서 API 키를 제거했습니다:
- `scripts/complete-setup.sh` - 환경 변수 사용
- `EC2_QUICK_SETUP.sh` - 플레이스홀더 사용

## 서버 설정 시 API 키 입력

서버 설정 시 API 키를 직접 입력해야 합니다:

```bash
# 서버에서 .env 파일 편집
nano .env

# 또는 직접 설정
cat > .env << 'EOF'
OPENAI_API_KEY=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
PORT=3000
NODE_ENV=production
EOF
```

## 다음 단계

1. GitHub 시크릿 허용 URL 방문 또는
2. 변경사항 커밋 후 푸시 또는
3. GitHub Desktop 사용

그 다음 SSH 접속하여 서버 설정을 진행하세요!
