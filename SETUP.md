# FATE49 AI 프로젝트 설정 가이드

## 초기 설정

### 1. 백엔드 설정

```bash
cd fate49-api
npm install
```

`.env` 파일이 이미 생성되어 있으며 OpenAI API 키가 설정되어 있습니다.

서버 실행:
```bash
npm run dev
```

서버는 `http://localhost:3000`에서 실행됩니다.

### 2. 프론트엔드 설정

```bash
cd fate49-app
flutter pub get
```

앱 실행:
```bash
flutter run
```

### 3. 환경 변수

백엔드 `.env` 파일:
```
OPENAI_API_KEY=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
PORT=3000
NODE_ENV=development
```

### 4. API URL 설정

프론트엔드에서 백엔드 API URL은 `fate49-app/lib/services/api_service.dart`에서 설정됩니다.

개발 환경: `http://localhost:3000/api/v1`
프로덕션 환경: 실제 서버 URL로 변경 필요

### 5. 결제 설정

#### iOS (App Store)
1. App Store Connect에서 인앱 구매 상품 생성
2. 상품 ID를 `fate49-app/lib/services/payment_service.dart`의 `premiumProductId`에 설정

#### Android (Google Play)
1. Google Play Console에서 인앱 구매 상품 생성
2. 상품 ID를 `fate49-app/lib/services/payment_service.dart`의 `premiumProductId`에 설정

## 개발 팁

1. **백엔드 테스트**: Postman 또는 curl로 API 테스트
   ```bash
   curl -X POST http://localhost:3000/api/v1/analyze/free \
     -H "Content-Type: application/json" \
     -d '{"name":"홍길동","birthdate":"1990-05-15","language":"ko"}'
   ```

2. **프론트엔드 디버깅**: Flutter DevTools 사용

3. **로그 확인**: 백엔드 콘솔에서 OpenAI API 호출 로그 확인

## 문제 해결

### 백엔드가 시작되지 않음
- Node.js 버전 확인 (18.x LTS 권장)
- `npm install` 재실행
- 포트 3000이 사용 중인지 확인

### 프론트엔드가 API에 연결되지 않음
- 백엔드 서버가 실행 중인지 확인
- `api_service.dart`의 `baseUrl` 확인
- 네트워크 권한 확인 (Android: AndroidManifest.xml, iOS: Info.plist)

### OpenAI API 오류
- API 키가 올바른지 확인
- API 사용량 제한 확인
- 네트워크 연결 확인
