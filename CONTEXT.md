# CONTEXT

## 시스템 구성
- **프론트엔드**: `fate49-app/` (Flutter - iOS/Android 동시 지원)
- **백엔드 API**: `fate49-api/` (Node.js + Express 또는 Python + FastAPI)
- **OpenAI API**: GPT-4o Mini (무료), GPT-5.2 (유료)
- **이미지 처리**: OpenAI Vision API 또는 별도 이미지 분석 모듈
- **결제 시스템**: App Store In-App Purchase / Google Play Billing
- **파일 저장**: 임시 파일 저장소 (S3 또는 로컬, 분석 후 즉시 삭제)

## 핵심 아키텍처 흐름
- **사용자 입력 플로우**: `앱(Flutter)` -> `백엔드 API` -> `OpenAI API` (병렬 호출) -> `교집합 필터` -> `결과 생성` -> `앱`
- **분석 엔진 플로우**: `입력 데이터` -> `5개 독립 GPT 호출` (사주/점성술/관상/손금/신점) -> `결과 수집` -> `교집합 알고리즘` -> `최종 결과`
- **결제 플로우**: `앱` -> `스토어 결제 API` -> `결제 검증` -> `백엔드` -> `유료 분석 실행`

## 핵심 의사결정 기록 (ADR)

### 결정 001
- 날짜: 2024-12-19
- 주제: 프론트엔드 프레임워크 선택
- 결정 내용: Flutter 선택
- 이유: 
  - iOS/Android 동시 개발 가능
  - 단일 코드베이스로 유지보수 효율적
  - 네이티브 성능과 UI 품질
  - 결제 시스템 플러그인 풍부
- 대안: React Native (성능 이슈 가능성), 네이티브 개발 (개발 시간 증가)
- 영향 범위: 전체 프론트엔드 개발

### 결정 002
- 날짜: 2024-12-19
- 주제: 백엔드 언어 선택
- 결정 내용: Node.js + Express (또는 Python + FastAPI, 추후 결정)
- 이유:
  - OpenAI API와의 통합 용이성
  - 비동기 처리 효율성
  - 빠른 프로토타이핑 가능
- 대안: Python + FastAPI (AI 라이브러리 활용 용이), Go (성능 우수하나 개발 속도 느림)
- 영향 범위: 백엔드 API 개발

### 결정 003
- 날짜: 2024-12-19
- 주제: 데이터 저장 정책
- 결정 내용: 사용자 데이터 서버 저장 금지, 분석 후 즉시 삭제
- 이유:
  - 개인정보보호법 준수
  - 사용자 신뢰 확보
  - GDPR 준수
  - 서버 저장 비용 절감
- 대안: 암호화 저장 후 일정 기간 후 삭제 (개인정보 리스크 증가)
- 영향 범위: 백엔드 데이터 처리, 프론트엔드 캐싱 정책

### 결정 004
- 날짜: 2024-12-19
- 주제: 교집합 알고리즘 구현 방식
- 결정 내용: GPT가 각 분석 결과를 벡터화하고, 키워드 빈도 분석 후 공통 항목만 추출
- 이유:
  - AI 기반 자연어 처리로 정확도 향상
  - 유연한 패턴 매칭 가능
  - 모순 해석 자동 제거 가능
- 대안: 규칙 기반 키워드 매칭 (유연성 부족), 단순 키워드 빈도 계산 (정확도 낮음)
- 영향 범위: 분석 엔진 핵심 로직

### 결정 005
- 날짜: 2024-12-19
- 주제: 무료/유료 모델 구분
- 결정 내용: GPT 모델 차별화(GPT-4o Mini vs GPT-5.2) + 결과 분량 차이
- 이유:
  - 명확한 품질 차이 제공
  - 비용 최적화 (무료 버전 저비용)
  - 사용자 전환 유도
- 대안: 동일 모델 사용 후 분량만 차별화 (비용 증가), 기능 제한 (복잡도 증가)
- 영향 범위: 분석 엔진, 프롬프트 설계

## 코딩/아키텍처 원칙
- **비로그인 우선**: 회원가입 없이 즉시 사용 가능해야 함
- **데이터 최소화**: 필요한 최소한의 데이터만 수집
- **즉시 삭제**: 분석 완료 후 사용자 데이터 즉시 삭제
- **에러 투명성**: 사용자에게 명확한 에러 메시지 제공
- **성능 우선**: 분석 시간 10초 이내 목표
- **다국어 완전 지원**: 한국어/영어 모든 텍스트 완전 번역

## 리스크 및 제약
- **보안 제약**: HTTPS 통신 필수, 개인정보 암호화 전송, 서버 저장 금지
- **성능 제약**: GPT API 응답 시간 변동성, 네트워크 지연 가능성
- **일정 제약**: GPT-5.2 출시 시점 불확실 (대안: GPT-4 Turbo 사용)
- **운영 제약**: OpenAI API 사용량 제한, 비용 관리 필요
- **법적 제약**: 의료/법률 조언 금지, 개인정보보호법 준수

## 기술 스택 상세
- **Flutter**: 3.x 최신 버전, iOS/Android 크로스 플랫폼
- **Node.js**: 18.x LTS 또는 Python 3.11+, 비동기 처리
- **OpenAI API**: GPT-4o Mini (무료), GPT-5.2 또는 GPT-4 Turbo (유료)
- **이미지 처리**: OpenAI Vision API 또는 TensorFlow Lite (모바일)
- **결제**: `in_app_purchase` (Flutter), App Store Connect / Google Play Console
- **상태 관리**: Provider 또는 Riverpod (Flutter)
- **HTTP 클라이언트**: Dio 또는 http (Flutter), axios (Node.js) 또는 requests (Python)

## 참고 자료
- OpenAI API 문서: https://platform.openai.com/docs
- Flutter 공식 문서: https://flutter.dev/docs
- App Store In-App Purchase 가이드: https://developer.apple.com/in-app-purchase/
- Google Play Billing 가이드: https://developer.android.com/google/play/billing

## AI에게 요청할 때 예시
- "@CONTEXT.md 기준으로 이번 변경이 확정 ADR과 충돌하는지 먼저 검토해줘."
- "교집합 알고리즘의 키워드 추출 로직을 개선해줘. CONTEXT.md의 결정 004를 참고해줘."
- "사용자 데이터 삭제 정책을 확인하고 즉시 삭제 로직을 구현해줘."

## Cursor 자동화 컨텍스트
- 본 저장소는 `.cursorrules`와 `.cursor/rules/*.mdc`를 함께 사용한다.
- 멀티-에이전트 파이프라인은 `ai-pipeline/pipeline.task.md`를 단일 진입점으로 사용한다.
- 실행 순서 고정: PM -> Architect -> Backend -> Frontend -> Reviewer.
- Reviewer가 FAIL이면 아키텍처/코드 재생성 후 최대 5회까지 반복한다.
