# 4. Mount X: Drive

Now we configure Rclone to mount the phone storage as a real disk.

## Step 1: Configure Rclone Remote
You can use the interactive wizard (`rclone config`), but creating a config file is faster.

1.  Locate/Create `rclone.conf`:
    - Typical location: `%AppData%\rclone\rclone.conf`
    - (Type `rclone config file` in PowerShell to find the path).

2.  Add the following content to the config file (using Notepad):

```ini
[android_nas]
type = sftp
host = 192.168.1.50
user = u0_a293
port = 8022
key_file = C:\Users\YourUserName\.ssh\id_ed25519
shell_type = unix
md5sum_command = none
sha1sum_command = none
```
> **Edits Required**:
> - `host`: Your Phone IP.
> - `user`: Your Termux Username.
> - `key_file`: Update `YourUserName` to your actual Windows username.

## Step 2: Test the Remote
In PowerShell:
```powershell
rclone lsf android_nas:/storage/shared/NAS
```
> If you see `Permission denied`, ensure you ran `termux-setup-storage` on the phone.
> If it returns nothing (blank), that's fine (folder is empty). Try `rclone mkdir android_nas:/storage/shared/NAS/test_folder` to verify.

## Step 3: Specific Mount Command
To mount it as X: drive, use this command:

```powershell
rclone mount android_nas:/storage/shared/NAS X: --vfs-cache-mode writes --network-mode
```

- **`--vfs-cache-mode writes`**: Essential. Makes Windows "think" files are written instantly, then uploads them in the background. Without this, some apps will fail to save.
- **`--network-mode`**: Makes the drive appear as a Network Drive (better icon/behavior).

> **You will see a "The service rclone has been started" message (or the terminal hangs). DO NOT CLOSE THE WINDOW yet.**
> Open "This PC" and look for Drive X:.

## Step 4: Unmount
To stop the mount, simply press `Ctrl + C` in the PowerShell window, or run:
```powershell
rclone rc vfs/forget
# or generic windows
taskkill /IM rclone.exe /F
```

## ✅ Verification Checklist
- [ ] `rclone lsf` works.
- [ ] `rclone mount` command runs.
- [ ] Drive `X:` appears in Explorer.
- [ ] You can copy a file to `X:` and see it on the phone.
