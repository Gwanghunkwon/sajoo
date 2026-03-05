# GitHub Desktop에서 새 토큰 사용하기

## 새 토큰: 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

## 중요: workflow 권한 확인

이 토큰을 생성할 때 `workflow` 권한을 체크했는지 확인하세요.

### 토큰 권한 확인 방법

1. GitHub > Settings > Developer settings > Personal access tokens > Tokens (classic)
2. 새로 생성한 토큰 확인
3. Scope에 `workflow`가 포함되어 있는지 확인

### workflow 권한이 없으면

다시 토큰을 생성하세요:
1. "Generate new token" 클릭
2. Scopes에서 `workflow` 체크 (필수!)
3. `repo`도 체크
4. 토큰 생성 후 복사

## GitHub Desktop에서 사용하기

### 방법 1: GitHub Desktop 인증 재설정

1. GitHub Desktop > File > Options > Accounts
2. GitHub 계정 제거
3. "Sign in" 클릭
4. 브라우저에서 인증
5. 새 토큰 사용 (또는 브라우저 인증 사용)

### 방법 2: 배치 파일 사용

`USE_NEW_TOKEN.bat` 파일을 실행하세요.

## 푸시 시도

1. GitHub Desktop에서 "Publish branch" 클릭
2. 만약 여전히 workflow 오류가 나오면:
   - 토큰에 `workflow` 권한이 없는 것입니다
   - 새 토큰을 생성할 때 `workflow` 권한을 반드시 체크하세요
