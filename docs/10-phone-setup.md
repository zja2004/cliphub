# 1. Phone Setup (Termux)

We will turn your phone into a server using **Termux**.

## Step 1: Install Termux
**DO NOT** install from Google Play Store (it is outdated).
1.  Download **Termux** from F-Droid: [Download Link](https://f-droid.org/en/packages/com.termux/)
    - Look for "Download APK" (usually towards the bottom).
2.  Install the APK on your phone.

## Step 2: Initialize Environment
Open the Termux app. You will see a terminal screen.
Type the following commands one by one (press Enter after each):

```bash
# Update package lists (Type 'y' if asked)
pkg update -y
pkg upgrade -y
```

## Step 3: Install SSH & Utils
We need OpenSSH to allow the computer to connect.

```bash
# Install openssh
pkg install openssh -y
```

## Step 4: Setup Storage Access (CRITICAL)
Termux needs permission to see your photos/files.

```bash
termux-setup-storage
```
> ⚠️ **Action Required**: A popup will appear on Android asking for file permissions. Click **Allow**.

This creates a folder `~/storage` which links to your real phone storage.
- We will be using `~/storage/shared/NAS` as our shared folder.
- Run this to create the folder:
```bash
mkdir -p ~/storage/shared/NAS
```

## Step 5: Start SSH Server
Set a password for your user first (we will switch to keys later, but a password is needed initially).

```bash
passwd
```
> Enter a simple password (e.g., `123456`). You won't see the text while typing.

Now start the server:
```bash
sshd
```

## Step 6: Get Connection Info
You need your **Username** and **IP Address**.

**Find Username:**
```bash
whoami
```
> Output example: `u0_a293` (Write this down!)

**Find IP Address:**
```bash
ifconfig
```
> Look for `wlan0` section -> `inet 192.168.x.x`. (Write this down!)

## ✅ Verification Checklist
- [ ] Termux is installed and updated.
- [ ] `termux-setup-storage` was run and permission granted.
- [ ] `NAS` folder created.
- [ ] `passwd` set.
- [ ] `sshd` command ran without error.
- [ ] You have your **IP** and **Username**.

## 🔋 Power Management (Important)
Android loves to kill background apps. To keep your NAS alive:
1.  Pull down the notification shade.
2.  Usually, you will see a Termux notification "Termux - 1 session". 
3.  Expand it and tap **Acquire wakelock**. This prevents the CPU from sleeping.
4.  (Optional) Go to Android Settings -> Apps -> Termux -> Battery -> **Unrestricted** / **No optimizations**.
