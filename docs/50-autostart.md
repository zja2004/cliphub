# 5. Auto-Start on Login

We want the drive to connect silently when you log in, without popping up a black window.

## Method 1: The "Startup Folder" + VBS Script

We use a VBS script (Visual Basic Script) because it can launch programs completely hidden.

1.  **Create the Script**:
    Create a file named `mount_hidden.vbs` anywhere (e.g., inside `C:\rclone\` or this repo folder).
    
    Paste this content (Adjust path to `rclone.exe` and your Config):

```vbscript
Dim WshShell
Set WshShell = CreateObject("WScript.Shell")
' CHANGE THE COMMAND BELOW TO MATCH YOUR PATHS
' Note: Only change the file paths. Keep the quotes carefully.
WshShell.Run "rclone mount android_nas:/storage/shared/NAS X: --vfs-cache-mode writes --no-console --log-file %USERPROFILE%\rclone-nas.log --log-level INFO", 0
Set WshShell = Nothing
```
> **Explanation**: 
> - `X:` is the drive letter.
> - `0` at the end means "Hide Window".
> - `%USERPROFILE%\rclone-nas.log` saves logs to your user folder for debugging.

2.  **Add to Startup**:
    - Press `Win + R`, type `shell:startup`, and hit Enter.
    - This opens the Startup folder.
    - Right-click inside -> New -> Shortcut.
    - Browse and select your `mount_hidden.vbs` file.

## Method 2: Using the Provided PowerShell Script
You can use the `mount-phone.ps1` script in the `scripts/` folder of this repo.
1. Right click `mount-phone.ps1` -> Send to -> Desktop (Create Shortcut).
2. Move that shortcut to `shell:startup`.
3. *Note*: PowerShell scripts might briefly flash a window on startup. The VBS method is cleaner.

## ✅ Verification Checklist
1. Restart your computer.
2. Wait ~30 seconds after login.
3. Check `This PC` -> Is Drive X: there?
4. If not, check `%USERPROFILE%\rclone-nas.log` for errors.
