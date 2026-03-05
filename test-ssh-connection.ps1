# SSH 접속 테스트 스크립트

$keyPath = "C:\Users\kwon\OneDrive\Desktop\사업비 신청양식\신점\fate49-key.pem"
$serverIP = "43.201.70.215"

Write-Host "========================================"
Write-Host "SSH 접속 테스트"
Write-Host "========================================"
Write-Host ""

# 키 파일 확인
Write-Host "[1/3] 키 파일 확인..."
if (Test-Path $keyPath) {
    Write-Host "✅ 키 파일 존재: $keyPath" -ForegroundColor Green
    
    # 파일 속성 확인
    $file = Get-Item $keyPath
    Write-Host "   크기: $($file.Length) bytes"
    Write-Host "   수정일: $($file.LastWriteTime)"
    
    # 차단 해제 확인
    $unblocked = $false
    try {
        Unblock-File -Path $keyPath -ErrorAction SilentlyContinue
        $unblocked = $true
        Write-Host "   차단 해제 완료" -ForegroundColor Green
    } catch {
        Write-Host "   차단 해제 시도 완료"
    }
} else {
    Write-Host "❌ 키 파일을 찾을 수 없습니다: $keyPath" -ForegroundColor Red
    exit 1
}
Write-Host ""

# SSH 접속 테스트
Write-Host "[2/3] SSH 접속 테스트..."
Write-Host "명령어: ssh -i `"$keyPath`" ubuntu@$serverIP"
Write-Host ""
Write-Host "다음 명령어를 실행하세요:" -ForegroundColor Yellow
Write-Host "ssh -i `"$keyPath`" ubuntu@$serverIP" -ForegroundColor Cyan
Write-Host ""

# 포트 확인
Write-Host "[3/3] 포트 22 연결 테스트..."
$tcpTest = Test-NetConnection -ComputerName $serverIP -Port 22 -WarningAction SilentlyContinue

if ($tcpTest.TcpTestSucceeded) {
    Write-Host "✅ 포트 22 연결 가능" -ForegroundColor Green
} else {
    Write-Host "❌ 포트 22 연결 실패" -ForegroundColor Red
    Write-Host "   보안 그룹에서 SSH (22) 포트가 열려있는지 확인하세요" -ForegroundColor Yellow
}
Write-Host ""

Write-Host "========================================"
Write-Host "다음 단계"
Write-Host "========================================"
Write-Host "1. 위의 SSH 명령어를 복사해서 실행하세요"
Write-Host "2. 접속 성공 후 서버 설정 명령어를 실행하세요"
Write-Host ""
