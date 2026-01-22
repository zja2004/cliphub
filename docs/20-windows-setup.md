# 2. Windows Setup

We need two tools on Windows: **Rclone** (access the files) and **WinFsp** (make them look like a drive).

## Step 1: Install WinFsp
WinFsp (Windows File System Proxy) allows tools like Rclone to create virtual drives (like X:).

1.  Download **WinFsp Core** (latest MSI installer): [GitHub Releases](https://github.com/winfsp/winfsp/releases)
2.  Run the installer.
3.  Click "Next" -> "Install" (Default settings are fine).

## Step 2: Install Rclone
Rclone is the tool that talks to our phone.

**Option A: Manual Install (Universal)**
1.  Download Rclone for Windows (Intel/AMD - 64 Bit): [rclone.org/downloads](https://rclone.org/downloads/)
2.  Unzip the folder.
3.  Copy `rclone.exe` to a permanent place, e.g., `C:\rclone\rclone.exe`.
4.  **Add to Path** (Optional but recommended):
    - Search "Env" in Start Menu -> "Edit the system environment variables".
    - Click "Environment Variables".
    - Under "System variables", find `Path` and edit.
    - Add `C:\rclone`.

**Option B: Using Winget (Easier)**
Open PowerShell as Administrator and run:
```powershell
winget install Rclone.Rclone
```

## Step 3: Install Git (Optional)
If you want to easily run the helper scripts provided in this repo, having Git Bash or just Git installed helps, but PowerShell is enough for our scripts.

## ✅ Verification Checklist
Open a **new** PowerShell window and type:

```powershell
# Verify rclone
rclone --version
# Should show v1.xx.x-windows-amd64

# Verify connection to phone (using password for now)
# Replace u0_aXXX with your user and 192.168.x.x with your phone IP
ssh -p 8022 u0_aXXX@192.168.1.50
```
> If ssh asks for a fingerprint "yes/no", type `yes`.
> Then enter the password you set on the phone.
> If you see `$` prompt, **Success!** Type `exit` to return to Windows.

⚠️ **Note**: If `ssh` command is not found, you can install it via `Settings -> Apps -> Optional Features -> Add a feature -> OpenSSH Client`.
