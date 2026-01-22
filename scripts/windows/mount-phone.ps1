<#
.SYNOPSIS
    Mounts Android Phone as NAS Drive X: using Rclone.
.DESCRIPTION
    This script mounts a remote Termux SSH storage to a local drive letter.
    It requires Rclone and WinFsp to be installed.
.PARAMETER PhoneIP
    The IP address of the Android phone (e.g., 192.168.1.50).
.PARAMETER SSHPort
    The SSH port of Termux (default 8022).
.PARAMETER User
    The Termux username (e.g., u0_a293).
.PARAMETER KeyFile
    Path to the private SSH key (default ~/.ssh/id_ed25519).
.PARAMETER DriveLetter
    The Windows drive letter to mount to (default X:).
#>

param(
    [string]$PhoneIP = "192.168.1.50",
    [string]$SSHPort = "8022",
    [string]$User = "u0_a293",
    [string]$KeyFile = "$env:USERPROFILE\.ssh\id_ed25519",
    [string]$DriveLetter = "X:",
    [string]$RemotePath = "/data/data/com.termux/files/home/storage/shared/NAS"
)

Write-Host "Checking prerequisites..." -ForegroundColor Cyan

# Check Rclone
if (-not (Get-Command "rclone" -ErrorAction SilentlyContinue)) {
    Write-Error "Rclone not found! Please install rclone and add to PATH."
    exit 1
}

# Construct Connection String
# We use connection string directly to avoid needing rclone.conf
# Format: :sftp,host=IP,user=USER,port=PORT,key_file='PATH':/remote/path
$ConnectionString = ":sftp,host=$PhoneIP,user=$User,port=$SSHPort,key_file='$KeyFile':$RemotePath"

Write-Host "Mounting $ConnectionString to $DriveLetter ..." -ForegroundColor Green
Write-Host "Log file: $env:USERPROFILE\rclone-nas.log"
Write-Host "Press Ctrl+C to unmount."

# Execute Mount
# --vfs-cache-mode writes: Crucial for Windows Explorer compatibility
# --network-mode: Shows as mapped network drive
rclone mount $ConnectionString $DriveLetter `
    --vfs-cache-mode writes `
    --network-mode `
    --log-file "$env:USERPROFILE\rclone-nas.log" `
    --log-level INFO
