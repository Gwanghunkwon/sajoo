# 🎯 완전 자동화 가이드

## 제가 할 수 없는 것과 할 수 있는 것

### ❌ 제가 직접 할 수 없는 것
1. **GitHub 인증** - Personal Access Token이 필요합니다
2. **AWS 콘솔 접근** - 브라우저에서 직접 접속해야 합니다
3. **SSH 원격 접속** - EC2 서버에 직접 접속할 수 없습니다

### ✅ 제가 준비한 것
1. ✅ 모든 코드 작성 완료
2. ✅ 자동화 스크립트 준비 완료
3. ✅ 단계별 가이드 작성 완료

## 🚀 빠른 시작 (3단계)

### 1단계: GitHub 푸시

**방법 1: 배치 파일 실행 (가장 쉬움)**
```
RUN_ME_FIRST.bat 파일 더블클릭
```

**방법 2: GitHub Desktop (권장)**
1. https://desktop.github.com/ 다운로드
2. File > Add Local Repository
3. 프로젝트 폴더 선택
4. "Publish repository" 클릭

### 2단계: EC2 서버 설정

1. **공용 IP 확인**
   - AWS 콘솔 > EC2 > 인스턴스
   - 인스턴스 선택 > "공용 IPv4 주소" 복사

2. **SSH 접속**
   ```powershell
   ssh -i "C:\Users\kwon\Downloads\fate49-key.pem" ubuntu@공용IP주소
   ```

3. **자동 설정 실행**
   SSH 접속 후:
   ```bash
   curl -o setup.sh https://raw.githubusercontent.com/Gwanghunkwon/sajoo/main/EC2_QUICK_SETUP.sh
   chmod +x setup.sh
   ./setup.sh
   ```
   
   또는 `EC2_QUICK_SETUP.sh` 파일의 내용을 복사해서 실행

### 3단계: 프론트엔드 설정

`fate49-app/lib/services/api_service.dart` 파일 수정:
```dart
static const String baseUrl = 'http://공용IP주소:3000/api/v1';
```

## ✅ 테스트

### 백엔드 테스트
```bash
curl http://공용IP주소:3000/api/v1/health
```

### 프론트엔드 테스트
```bash
cd fate49-app
flutter pub get
flutter run
```

## 📝 참고 파일

- `RUN_ME_FIRST.bat` - GitHub 푸시 자동화
- `EC2_QUICK_SETUP.sh` - EC2 서버 자동 설정
- `DEPLOY_AND_TEST.md` - 상세 가이드
- `setup-commands.txt` - 수동 설정 명령어

## 🆘 문제 해결

### GitHub 푸시 실패
- Personal Access Token 생성 필요
- GitHub Desktop 사용 권장

### SSH 접속 실패
```powershell
# 키 파일 권한 확인
ssh -i "키파일경로\fate49-key.pem" ubuntu@공용IP주소
```

### 서버 응답 없음
```bash
# PM2 상태 확인
pm2 status
pm2 logs fate49-api

# 포트 확인
sudo ufw status
```

## 완료!

이제 앱이 실행되고 테스트할 수 있습니다! 🎉
