# Troubleshooting Guide

## 1. Termux `Permission denied` when accessing files
**Symptom**: `rclone lsf` says "permission denied" or "error reading directory".
**Cause**: Termux does not have Android file permissions.
**Fix**:
1. Open Termux on phone.
2. Run `termux-setup-storage` again.
3. Watch phone screen, ensure you click **ALLOW**.
4. Verify by running `ls ~/storage/shared` in Termux.

## 2. Drive X: Does Not Appear (rclone started)
**Symptom**: Rclone says "The service... started" but no X: drive in This PC.
**Cause**: **WinFsp** is not installed or not working.
**Fix**:
1. Ensure you installed WinFsp (not just rclone).
2. Reboot Windows.
3. Check if Drive letter X is already taken (Plugged in USB?). Change command to use `Y:` or `Z:`.

## 3. SSH Connection Timeout / "Connection refused"
**Symptom**: SSH hangs or fails immediately.
**Cause A**: Phone IP changed.
- **Fix**: Check `ifconfig` on phone again. Configure Static IP in router.
**Cause B**: Phone is "sleeping".
- **Fix**: Unlock phone screen. Acquire "Wake Lock" in Termux notification. Ensure Battery Optimization is OFF for Termux.
**Cause C**: Firewall.
- **Fix**: Set Network profile to "Private" on Windows.

## 4. "Port 8022: bind: address already in use"
**Symptom**: Attempting to start `sshd` on phone fails.
**Cause**: SSH Server is already running.
**Fix**: It's fine! It's already running. If you want to restart it: `pkill sshd` then `sshd`.

## 5. Rclone Log says "kex_exchange_identification"
**Symptom**: SSH handshake fails.
**Cause**: Usually network instability or non-standard SSH config.
**Fix**: Reboot phone (or just restart Termux app).

## 6. Interpreting Rclone Logs
If the drive doesn't mount, check `%USERPROFILE%\rclone-nas.log`.
- **"Failed to create file system"**: Config error (wrong user/IP/key path).
- **"mount helper error"**: WinFsp issue.
