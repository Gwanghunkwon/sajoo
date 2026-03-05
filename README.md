# FATE49 AI – 통합 운명 분석 플랫폼

이름 + 생년월일 + 사진만 입력하면 AI가 사주/점성술/관상/손금/신점을 통합 분석하여 교집합 결과를 제공하는 운명 분석 앱입니다.

[![GitHub](https://img.shields.io/badge/GitHub-sajoo-blue)](https://github.com/Gwanghunkwon/sajoo)
[![License](https://img.shields.io/badge/License-ISC-green)](LICENSE)

## 🌟 주요 기능

- ✅ **비로그인 즉시 사용** - 회원가입 없이 바로 시작
- ✅ **다국어 지원** - 한국어/영어 완전 지원
- ✅ **5가지 분석 체계 통합** - 사주, 점성술, 관상, 손금, 신점
- ✅ **교집합 알고리즘** - 공통 성향만 정제하여 제공
- ✅ **무료/유료 버전** - 무료 기본 분석 + 유료 상세 분석
- ✅ **연령대별 분석** - 10대부터 현재나이+50년까지
- ✅ **PDF 저장** - 유료 분석 결과 PDF 다운로드

## 📁 프로젝트 구조

```
sajoo/
├── fate49-app/          # Flutter 모바일 앱
│   ├── lib/
│   │   ├── screens/     # 화면 컴포넌트
│   │   ├── services/    # API, 결제, PDF 서비스
│   │   ├── models/      # 데이터 모델
│   │   └── utils/       # 유틸리티
│   └── pubspec.yaml
├── fate49-api/          # Node.js 백엔드 API
│   ├── src/
│   │   ├── routes/       # API 라우트
│   │   ├── services/    # 비즈니스 로직
│   │   └── utils/      # 유틸리티
│   └── package.json
├── templates/            # 프로젝트 템플릿
├── scripts/             # 배포 스크립트
└── docs/                # 문서
```

## 🚀 빠른 시작

### 백엔드 설정

```bash
cd fate49-api
npm install
cp .env.example .env
# .env 파일에 OPENAI_API_KEY 설정
npm run dev
```

### 프론트엔드 설정

```bash
cd fate49-app
flutter pub get
flutter run
```

## 📚 문서

- [프로젝트 계획서](PLAN.md)
- [기술 컨텍스트](CONTEXT.md)
- [기획서](기획서.md)
- [구현 계획서](계획서.md)
- [체크리스트](CHECKLIST.md)
- [설정 가이드](SETUP.md)
- [배포 가이드](DEPLOYMENT.md)
- [AWS 배포 가이드](AWS_DEPLOYMENT.md)
- [GitHub 설정 가이드](GITHUB_SETUP.md)

## 🌐 배포

### AWS EC2 배포
자세한 내용은 [AWS_DEPLOYMENT.md](AWS_DEPLOYMENT.md) 참고

### GitHub Actions 자동 배포
`.github/workflows/deploy.yml` 파일로 자동 배포 설정 가능

## 🛠 기술 스택

- **프론트엔드**: Flutter 3.x
- **백엔드**: Node.js 18.x + Express
- **AI**: OpenAI API (GPT-4o Mini, GPT-4 Turbo)
- **결제**: App Store In-App Purchase / Google Play Billing
- **배포**: AWS EC2, PM2, Nginx

## 📝 라이선스

ISC

## 👥 기여

이슈 및 풀 리퀘스트 환영합니다!

## 🔗 링크

- [GitHub 저장소](https://github.com/Gwanghunkwon/sajoo)
- [AWS EC2 콘솔](https://ap-northeast-2.console.aws.amazon.com/ec2/home?region=ap-northeast-2#LaunchInstances:)
