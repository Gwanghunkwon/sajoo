# 배포 가이드

## 프로덕션 환경 설정

### 백엔드 배포

1. **서버 준비**
   - Node.js 18.x LTS 설치
   - PM2 또는 다른 프로세스 매니저 설치

2. **환경 변수 설정**
   ```bash
   NODE_ENV=production
   OPENAI_API_KEY=your_production_api_key
   PORT=3000
   ```

3. **의존성 설치 및 실행**
   ```bash
   npm install --production
   npm start
   ```

   또는 PM2 사용:
   ```bash
   pm2 start src/app.js --name fate49-api
   ```

4. **HTTPS 설정**
   - Nginx 또는 Apache 리버스 프록시 설정
   - SSL 인증서 설치 (Let's Encrypt 권장)

### 프론트엔드 배포

#### iOS 배포
1. **Xcode 설정**
   - 프로젝트 열기: `fate49-app/ios/Runner.xcworkspace`
   - Bundle Identifier 설정
   - Signing & Capabilities 설정

2. **인앱 구매 설정**
   - App Store Connect에서 상품 생성
   - 상품 ID를 `payment_service.dart`에 설정

3. **빌드 및 업로드**
   ```bash
   flutter build ios --release
   # Xcode에서 Archive 및 Upload
   ```

#### Android 배포
1. **키스토어 생성**
   ```bash
   keytool -genkey -v -keystore ~/fate49-key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias fate49
   ```

2. **키스토어 설정**
   - `fate49-app/android/key.properties` 파일 생성
   - 키스토어 정보 입력

3. **인앱 구매 설정**
   - Google Play Console에서 상품 생성
   - 상품 ID를 `payment_service.dart`에 설정

4. **빌드 및 업로드**
   ```bash
   flutter build appbundle --release
   # Google Play Console에서 업로드
   ```

## 모니터링

### 백엔드 모니터링
- PM2 모니터링: `pm2 monit`
- 로그 확인: `pm2 logs fate49-api`
- 헬스 체크: `GET /api/v1/health`

### 프론트엔드 모니터링
- Firebase Crashlytics 연동 권장
- 사용자 분석 도구 연동 (Firebase Analytics 등)

## 보안 체크리스트

- [ ] HTTPS 통신 필수
- [ ] API 키 환경 변수로 관리
- [ ] 사용자 데이터 서버 저장 금지 확인
- [ ] 이미지 크기 제한 (5MB)
- [ ] 입력 검증 완료
- [ ] 에러 메시지에 민감 정보 포함 금지
- [ ] CORS 설정 확인

## 성능 최적화

- [ ] 이미지 압축 적용
- [ ] API 응답 캐싱 (선택적)
- [ ] 데이터베이스 쿼리 최적화 (필요시)
- [ ] CDN 사용 (정적 파일)
