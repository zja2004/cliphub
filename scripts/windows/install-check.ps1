<#
.SYNOPSIS
    Environment Health Check for Android NAS Setup.
#>

Write-Host "=== Android NAS Environment Check ===" -ForegroundColor Cyan

# 1. Check Rclone
Write-Host "`n[1/5] Checking Rclone..." -NoNewline
if (Get-Command "rclone" -ErrorAction SilentlyContinue) {
    $ver = rclone --version | Select-Object -First 1
    Write-Host " OK ($ver)" -ForegroundColor Green
} else {
    Write-Host " MISSING" -ForegroundColor Red
    Write-Host "  -> Install from https://rclone.org/downloads"
}

# 2. Check WinFsp
Write-Host "[2/5] Checking WinFsp..." -NoNewline
if (Test-Path "${env:ProgramFiles(x86)}\WinFsp" -or (Get-Service "WinFsp.Launcher" -ErrorAction SilentlyContinue)) {
    Write-Host " OK" -ForegroundColor Green
} else {
    Write-Host " MISSING (Likely)" -ForegroundColor Red
    Write-Host "  -> Install from https://github.com/winfsp/winfsp/releases"
}

# 3. Check SSH Keys
Write-Host "[3/5] Checking SSH Keys..." -NoNewline
if (Test-Path "$env:USERPROFILE\.ssh\id_ed25519") {
    Write-Host " OK (Key found)" -ForegroundColor Green
} else {
    Write-Host " MISSING" -ForegroundColor Yellow
    Write-Host "  -> Run 'ssh-keygen -t ed25519' command."
}

# 4. Check Phone Connectivity (Ping)
$PhoneIP = Read-Host "`nEnter Phone IP to test (e.g. 192.168.1.50)"
Write-Host "[4/5] Pinging $PhoneIP..." -NoNewline
if (Test-Connection -ComputerName $PhoneIP -Count 1 -Quiet) {
    Write-Host " OK" -ForegroundColor Green
} else {
    Write-Host " UNREACHABLE" -ForegroundColor Red
    Write-Host "  -> Check Wi-Fi connection or IP address."
}

# 5. Check SSH Port
Write-Host "[5/5] Testing SSH Port 8022..." -NoNewline
try {
    $tcp = New-Object System.Net.Sockets.TcpClient
    $tcp.Connect($PhoneIP, 8022)
    Write-Host " OPEN" -ForegroundColor Green
    $tcp.Close()
} catch {
    Write-Host " CLOSED/BLOCKED" -ForegroundColor Red
    Write-Host "  -> Ensure 'sshd' is running in Termux."
}

Write-Host "`n=== Check Complete ==="
Pause
