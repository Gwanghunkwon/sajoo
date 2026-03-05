# PLAN

## 프로젝트 개요
- 프로젝트명: [프로젝트 이름]
- 한 줄 목표: [프로젝트의 핵심 목표를 한 줄로]
- 현재 단계: [현재 진행 단계]
- 최종 마감일: [마감일 또는 미정]

## 요구사항 재정의 (확정)
- [요구사항 1]
- [요구사항 2]
- [요구사항 3]
- [요구사항 4]
- [요구사항 5]

## 주요 리스크
- 보안: [보안 관련 리스크 설명]
- 데이터 손실: [데이터 관련 리스크 설명]
- 성능: [성능 관련 리스크 설명]
- 일정: [일정 관련 리스크 설명]

## 단계별 실행 계획
### 1단계: [단계명]
- 입력: [필요한 입력]
- 출력: [예상 출력]
- 완료 기준: [완료 기준]
- 리스크: [해당 단계의 리스크]

### 2단계: [단계명]
- 입력: [필요한 입력]
- 출력: [예상 출력]
- 완료 기준: [완료 기준]
- 리스크: [해당 단계의 리스크]

### 3단계: [단계명]
- 입력: [필요한 입력]
- 출력: [예상 출력]
- 완료 기준: [완료 기준]
- 리스크: [해당 단계의 리스크]

## 완료 기준 (Definition of Done)
- [ ] [완료 기준 1]
- [ ] [완료 기준 2]
- [ ] [완료 기준 3]
- [ ] [완료 기준 4]

## AI 작업 지시 템플릿
- "@PLAN.md 기준으로 지금 단계의 구현 범위와 리스크를 먼저 제시해줘."
- "@CONTEXT.md와 충돌 없이 [단계명]만 구현하고 변경 파일/이유를 함께 보고해줘."
- "@CHECKLIST.md를 업데이트하고 누락 테스트를 치명도 순으로 제시해줘."

## Cursor 멀티-에이전트 적용 계획
- 목표: Agent 원클릭으로 PM -> Architect -> Backend -> Frontend -> Reviewer 루프를 PASS까지 자동 반복
- 산출물 위치:
  - `.cursor/rules/pm.mdc`
  - `.cursor/rules/architect.mdc`
  - `.cursor/rules/backend.mdc`
  - `.cursor/rules/frontend.mdc`
  - `.cursor/rules/frontend_detail.mdc`
  - `.cursor/rules/reviewer.mdc`
  - `ai-pipeline/pipeline.task.md`
  - `ai-pipeline/spec.md`
  - `ai-pipeline/architecture.md`
  - `ai-pipeline/code.ts`
  - `ai-pipeline/ui_spec.md`
  - `ai-pipeline/ui_code.dart`
  - `ai-pipeline/review.md`
- 실행 명령: `ai-pipeline/pipeline.task.md 실행해라.`
