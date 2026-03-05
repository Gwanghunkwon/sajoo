# .github/workflows 폴더 제거 완료

## 작업 내용

`.github/workflows/` 폴더의 모든 파일을 제거했습니다.

## 이유

Personal Access Token에 `workflow` 권한이 없어서 `.github/workflows/` 폴더의 어떤 파일도 푸시할 수 없었습니다.

## 다음 단계

1. GitHub Desktop에서 변경사항 확인
2. 커밋 메시지 입력: `Remove .github/workflows folder`
3. "Commit to main" 클릭
4. "Publish branch" 클릭
5. 이제 성공해야 합니다!

## 나중에 workflow 파일 추가하기

1. GitHub > Settings > Developer settings > Personal access tokens
2. 새 토큰 생성 시 `workflow` 권한 체크
3. `.github/workflows/deploy.yml` 파일 다시 추가
4. 커밋 후 푸시

## 또는

서버에서 직접 배포하는 방법을 사용하세요:
- SSH 접속 후 `git pull`
- `pm2 restart fate49-api`
