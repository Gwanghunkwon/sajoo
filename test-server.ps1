# FATE49 API 서버 테스트 스크립트

$serverIP = "43.201.70.215"
$port = 3000

Write-Host "========================================"
Write-Host "FATE49 API 서버 테스트"
Write-Host "========================================"
Write-Host ""

# 1. 포트 연결 테스트
Write-Host "[1/3] 포트 연결 테스트..."
$tcpTest = Test-NetConnection -ComputerName $serverIP -Port $port -WarningAction SilentlyContinue

if ($tcpTest.TcpTestSucceeded) {
    Write-Host "✅ 포트 $port 연결 성공" -ForegroundColor Green
} else {
    Write-Host "❌ 포트 $port 연결 실패" -ForegroundColor Red
    Write-Host "   가능한 원인:" -ForegroundColor Yellow
    Write-Host "   - 서버가 아직 시작되지 않음"
    Write-Host "   - 방화벽 설정 문제"
    Write-Host "   - 앱이 실행되지 않음"
    Write-Host ""
    Write-Host "   해결 방법:" -ForegroundColor Yellow
    Write-Host "   - SSH 접속 후 'pm2 status' 확인"
    Write-Host "   - SSH 접속 후 'pm2 logs fate49-api' 확인"
    exit 1
}
Write-Host ""

# 2. 헬스 체크
Write-Host "[2/3] 헬스 체크..."
try {
    $response = Invoke-WebRequest -Uri "http://${serverIP}:${port}/api/v1/health" -Method GET -TimeoutSec 10
    Write-Host "✅ 헬스 체크 성공" -ForegroundColor Green
    Write-Host "응답: $($response.Content)"
} catch {
    Write-Host "❌ 헬스 체크 실패" -ForegroundColor Red
    Write-Host "오류: $($_.Exception.Message)"
    exit 1
}
Write-Host ""

# 3. 무료 분석 테스트
Write-Host "[3/3] 무료 분석 API 테스트..."
try {
    $body = @{
        name = "테스트"
        birthdate = "1990-05-15"
        birthtime = "14:30"
        language = "ko"
    } | ConvertTo-Json

    $response = Invoke-WebRequest -Uri "http://${serverIP}:${port}/api/v1/analyze/free" -Method POST -Body $body -ContentType "application/json" -TimeoutSec 30
    Write-Host "✅ 분석 API 테스트 성공" -ForegroundColor Green
    Write-Host "응답 길이: $($response.Content.Length) bytes"
} catch {
    Write-Host "❌ 분석 API 테스트 실패" -ForegroundColor Red
    Write-Host "오류: $($_.Exception.Message)"
    if ($_.Exception.Response) {
        $reader = New-Object System.IO.StreamReader($_.Exception.Response.GetResponseStream())
        $responseBody = $reader.ReadToEnd()
        Write-Host "응답: $responseBody"
    }
}
Write-Host ""

Write-Host "========================================"
Write-Host "테스트 완료!"
Write-Host "========================================"
