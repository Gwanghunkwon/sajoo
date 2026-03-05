# GitHub 저장소 설정 가이드

## 1. 로컬 Git 저장소 초기화

### 1.1 Git 초기화
```bash
cd "C:\Users\kwon\OneDrive\Desktop\사업비 신청양식\신점"
git init
git branch -M main
```

### 1.2 원격 저장소 추가
```bash
git remote add origin https://github.com/Gwanghunkwon/sajoo.git
```

### 1.3 파일 추가 및 커밋
```bash
git add .
git commit -m "Initial commit: FATE49 AI 통합 운명 분석 플랫폼"
```

### 1.4 GitHub에 푸시
```bash
git push -u origin main
```

## 2. GitHub 저장소 구조

```
sajoo/
├── fate49-app/          # Flutter 앱
├── fate49-api/           # Node.js 백엔드
├── templates/            # 프로젝트 템플릿
├── scripts/             # 배포 스크립트
├── .github/             # GitHub Actions
├── PLAN.md
├── CONTEXT.md
├── 기획서.md
├── 계획서.md
├── CHECKLIST.md
├── SETUP.md
├── DEPLOYMENT.md
├── AWS_DEPLOYMENT.md
└── README.md
```

## 3. GitHub Actions 자동 배포 설정

### 3.1 Secrets 설정
1. GitHub 저장소 접속: https://github.com/Gwanghunkwon/sajoo
2. Settings > Secrets and variables > Actions
3. New repository secret 추가:
   - `EC2_HOST`: EC2 인스턴스 IP 주소
   - `EC2_USERNAME`: ubuntu
   - `EC2_SSH_KEY`: SSH 개인 키 전체 내용

### 3.2 SSH 키 생성 (로컬에서)
```bash
ssh-keygen -t rsa -b 4096 -C "your-email@example.com"
# 생성된 키를 EC2에 추가
```

### 3.3 EC2에 SSH 키 추가
```bash
# EC2 서버에서
mkdir -p ~/.ssh
nano ~/.ssh/authorized_keys
# 공개 키 내용 추가
```

## 4. 자동 배포 워크플로우

`.github/workflows/deploy.yml` 파일이 있으면:
- main 브랜치에 푸시할 때마다 자동으로 EC2에 배포됩니다.

## 5. 수동 배포

### 5.1 코드 변경 후 푸시
```bash
git add .
git commit -m "변경 사항 설명"
git push origin main
```

### 5.2 서버에서 수동 배포
```bash
ssh ubuntu@your-ec2-ip
cd /home/ubuntu/fate49-api/fate49-api
git pull origin main
npm install --production
pm2 restart fate49-api
```

## 6. 브랜치 전략

- `main`: 프로덕션 배포용
- `develop`: 개발용
- `feature/*`: 기능 개발용

## 7. 이슈 및 프로젝트 관리

GitHub Issues를 사용하여:
- 버그 리포트
- 기능 요청
- 작업 추적

## 참고

- [GitHub 저장소](https://github.com/Gwanghunkwon/sajoo)
- [GitHub Actions 문서](https://docs.github.com/en/actions)
