# Workflow 권한 오류 해결

## 문제
Personal Access Token에 `workflow` 권한이 없어서 `.github/workflows/deploy.yml` 파일을 푸시할 수 없습니다.

## 해결 방법

### 방법 1: Personal Access Token에 workflow 권한 추가 (권장)

1. GitHub > Settings > Developer settings > Personal access tokens > Tokens (classic)
2. 기존 토큰 찾기 (또는 새로 생성)
3. "Edit" 클릭
4. Scopes에서 `workflow` 체크
5. "Update token" 클릭
6. GitHub Desktop에서 다시 푸시 시도

### 방법 2: .github/workflows 폴더 임시 제거

`.github/workflows/deploy.yml` 파일을 임시로 제거하고 푸시:

1. GitHub Desktop에서 `.github/workflows/deploy.yml` 파일 선택
2. 파일 삭제 또는 `.gitignore`에 추가
3. 커밋 후 푸시
4. 나중에 workflow 권한 추가 후 다시 추가

### 방법 3: GitHub Desktop 인증 재설정

1. GitHub Desktop > File > Options > Accounts
2. GitHub 계정 제거 후 다시 추가
3. 브라우저에서 인증 (workflow 권한 포함)

## 추천

**방법 1을 권장합니다.** Personal Access Token에 `workflow` 권한을 추가하면 모든 파일을 푸시할 수 있습니다.
