# FATE49 AI - Backend API

FATE49 AI 통합 운명 분석 플랫폼의 백엔드 API 서버입니다.

## 기능
- 무료/유료 분석 API
- OpenAI API 연동
- 교집합 필터 엔진
- 결제 검증
- 이미지 처리

## 개발 환경 설정

1. Node.js 18.x LTS 설치
2. 의존성 설치:
```bash
npm install
```

3. 환경 변수 설정 (.env 파일 생성):
```
OPENAI_API_KEY=your_openai_api_key
PORT=3000
NODE_ENV=development
```

4. 실행:
```bash
npm run dev
```

## API 엔드포인트
- `POST /api/v1/analyze/free` - 무료 분석
- `POST /api/v1/analyze/premium` - 유료 분석
- `POST /api/v1/verify-payment` - 결제 검증
- `GET /api/v1/health` - 헬스 체크
