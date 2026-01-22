# 3. Keyless SSH Access

To mount the drive automatically at startup, we cannot type a password every time. We will use SSH Keys.

## Step 1: Generate Keys on Windows
Open Windows PowerShell and run:

```powershell
ssh-keygen -t ed25519 -f "$env:USERPROFILE/.ssh/id_ed25519" -N ""
```
> This creates a private key (`id_ed25519`) and a public key (`id_ed25519.pub`) in your user folder.

## Step 2: Copy Key to Phone
We need to put the **public** key into the phone's authorized list.

**The One-Liner (PowerShell)**:
Update the variables `$PhoneIP` and `$User` below, then paste into PowerShell:

```powershell
$PhoneIP = "192.168.1.50"   # CHANGE THIS
$User = "u0_a293"           # CHANGE THIS
$Port = "8022"

Get-Content "$env:USERPROFILE/.ssh/id_ed25519.pub" | ssh -p $Port $User@$PhoneIP "mkdir -p ~/.ssh && cat >> ~/.ssh/authorized_keys && chmod 700 ~/.ssh && chmod 600 ~/.ssh/authorized_keys"
```
> It will ask for your password one last time.

## Step 3: Verify Keyless Login
Try connecting again:

```powershell
ssh -p 8022 u0_aXXX@192.168.1.50
```
> **Specific Check**: It should NOT ask for a password. It should log you strictly in.

## ✅ Verification Checklist
- [ ] `id_ed25519` files exist in `.ssh` folder.
- [ ] You can SSH into the phone without typing a password.
