# 📱 Android Phone as Wireless NAS

> **Turn your old Android phone into a secure, wireless NAS for Windows using Termux, SSH, and Rclone.**

![Phone to NAS Diagram](docs/img/placeholder_diagram.png)

This project provides a comprehensive, beginner-friendly guide and automation scripts to mount your Android phone's storage as a local disk (e.g., `X:`) on Windows over Wi-Fi.

## 🌟 Features
- **Wireless File Access**: Access phone storage like a native Windows drive.
- **Secure**: Uses SFTP with SSH Key authentication (no passwords needed).
- **Automated**: One-click scripts for connecting and startup.
- **Stealth**: Runs silently in the background without annoying windows.
- **No Root Required**: Works on standard Android phones.

---

## 📋 Configuration Parameters
These are the default assumptions used in this guide. You may need to change them based on your setup.

| Parameter | Value | Description |
| :--- | :--- | :--- |
| **Phone IP** | `192.168.1.xxx` | Local IP of your phone (Static IP recommended). |
| **SSH Port** | `8022` | Default Termux SSH port. |
| **Username** | `u0_aXXX` | Your Termux username (changes per device). |
| **Mount Drive** | `X:` | The drive letter on Windows. |
| **Shared Path** | `~/storage/shared/NAS` | The directory on phone to share (maps to `/sdcard/NAS`). |

---

## 🚀 Quick Start (Min Path ~10 mins)

1.  **[Phone Setup](docs/10-phone-setup.md)**: Install Termux & enable SSH.
2.  **[Windows Setup](docs/20-windows-setup.md)**: Install WinFsp & Rclone.
3.  **[Keyless Entry](docs/30-keyless-ssh.md)**: Setup password-less login.
4.  **[Mount Drive](docs/40-mount-x-drive.md)**: Configure Rclone and assume control.
5.  **[Auto-Start](docs/50-autostart.md)**: Make it run automatically when you turn on your PC.

### 📥 One-Click Scripts
Located in `scripts/windows/`:
- `install-check.ps1`: Checks if you have Rclone, WinFsp, and can connect to the phone.
- `mount-phone.ps1`: The main script to mount the drive.

---

## 🔒 Security Warning
- **Internal Network Only**: This setup is designed for your home Wi-Fi (LAN).
- **Do NOT expose Port 8022 to the Internet**: Never set up port forwarding for this on your router unless you are an expert and understand the risks.
- **SSH Keys**: Keep your private key (`id_ed25519`) safe.

---

## 🛠️ Troubleshooting
Something plain wrong? Drive not showing up?
👉 **[Read the Troubleshooting Guide / FAQ](docs/90-troubleshooting.md)**

Covers:
- `Permission denied` errors
- Drive `X:` not appearing
- SSH connection timeouts
- Battery optimization killing the server

---

## License
MIT
