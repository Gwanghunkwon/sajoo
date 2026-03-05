# SSH 연결 문제 해결 가이드

## 문제: 브라우저 기반 SSH 연결 실패

브라우저 기반 EC2 Instance Connect가 실패하는 경우, 다음을 확인하세요.

## 해결 방법

### 1. 보안 그룹 확인 (가장 중요!)

AWS 콘솔에서:
1. EC2 > 인스턴스 > 인스턴스 선택
2. "보안" 탭 클릭
3. 보안 그룹 이름 클릭
4. "인바운드 규칙" 탭 확인

**필수 규칙:**
- **SSH (22)** - 소스: `내 IP` 또는 `0.0.0.0/0`
- **HTTP (80)** - 소스: `0.0.0.0/0`
- **HTTPS (443)** - 소스: `0.0.0.0/0`
- **Custom TCP (3000)** - 소스: `0.0.0.0/0`

SSH 규칙이 없으면 "규칙 편집" 클릭하여 추가하세요.

### 2. 인스턴스 상태 확인

1. EC2 > 인스턴스
2. 인스턴스 상태가 "실행 중"인지 확인
3. 상태 확인이 완료될 때까지 1-2분 대기

### 3. 로컬 SSH 클라이언트 사용 (권장)

브라우저 기반 연결 대신 로컬 SSH를 사용하세요.

**Windows PowerShell에서:**

```powershell
# 키 파일 경로 확인 (다운로드한 위치)
# 예: C:\Users\kwon\Downloads\fate49-key.pem

# SSH 접속
ssh -i "C:\Users\kwon\Downloads\fate49-key.pem" ubuntu@공용IP주소
```

**공용 IP 주소 확인:**
- EC2 > 인스턴스 > 인스턴스 선택
- "공용 IPv4 주소" 복사

### 4. SSH 접속 스크립트 사용

`ssh-connect.bat` 파일을 실행하거나:

```powershell
# PowerShell에서
$EC2_IP = "공용IP주소"  # 예: "3.34.123.456"
$KEY_PATH = "C:\Users\kwon\Downloads\fate49-key.pem"
ssh -i $KEY_PATH ubuntu@$EC2_IP
```

### 5. 키 파일 권한 문제 (Windows에서는 보통 문제 없음)

만약 "Permissions too open" 오류가 나면:
```powershell
# PowerShell에서
icacls "C:\Users\kwon\Downloads\fate49-key.pem" /inheritance:r
icacls "C:\Users\kwon\Downloads\fate49-key.pem" /grant:r "%USERNAME%:R"
```

## 연결 성공 후

SSH 접속이 성공하면 다음 명령어를 실행하세요:

```bash
# 자동 설정 스크립트 실행
curl -o setup.sh https://raw.githubusercontent.com/Gwanghunkwon/sajoo/main/EC2_QUICK_SETUP.sh
chmod +x setup.sh
./setup.sh
```

또는 `EC2_QUICK_SETUP.sh` 파일의 내용을 복사해서 실행하세요.

## 문제 해결 체크리스트

- [ ] 보안 그룹에 SSH (22) 규칙이 있는가?
- [ ] 인스턴스 상태가 "실행 중"인가?
- [ ] 공용 IP 주소를 확인했는가?
- [ ] 키 파일 경로가 올바른가?
- [ ] 로컬 SSH 클라이언트를 사용했는가?

## 여전히 안 되면

1. **보안 그룹 재확인** - 가장 흔한 원인입니다
2. **인스턴스 재시작** - EC2 콘솔에서 "인스턴스 재시작"
3. **새 키 페어 생성** - 기존 키가 손상되었을 수 있음
