# 빠른 해결 방법

## 현재 문제
브라우저 기반 SSH 연결 실패

## 즉시 해결 방법

### 방법 1: 보안 그룹 확인 (가장 중요!)

1. AWS 콘솔 > EC2 > 인스턴스
2. 인스턴스 선택 (i-0a94377b93f73c004)
3. 아래쪽 "보안" 탭 클릭
4. 보안 그룹 이름 클릭 (예: launch-wizard-3)
5. "인바운드 규칙" 탭 확인

**SSH (22) 규칙이 없으면:**
- "규칙 편집" 클릭
- "규칙 추가" 클릭
- 유형: SSH
- 포트: 22
- 소스: 내 IP (또는 0.0.0.0/0)
- 저장

### 방법 2: 로컬 SSH 사용

브라우저 대신 PowerShell 사용:

```powershell
# 1. 공용 IP 확인 (AWS 콘솔에서)
# 2. 키 파일 경로 확인 (다운로드한 위치)

# 3. SSH 접속
ssh -i "C:\Users\kwon\Downloads\fate49-key.pem" ubuntu@공용IP주소
```

또는 `ssh-connect-simple.bat` 파일 실행

## 연결 성공 후

```bash
# 자동 설정 실행
curl -o setup.sh https://raw.githubusercontent.com/Gwanghunkwon/sajoo/main/EC2_QUICK_SETUP.sh
chmod +x setup.sh
./setup.sh
```

## 여전히 안 되면

1. 인스턴스 재시작 시도
2. 새 키 페어로 재시도
3. 보안 그룹 다시 확인
