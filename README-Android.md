# Android Setup — Attacking Device

Your phone plays the role of the attacker, scanning the Windows lab machine over local Wi-Fi.

## 1. Install Termux

Get it from F-Droid (recommended) or GitHub — **not** the outdated Play Store version:
https://f-droid.org/packages/com.termux/

## 2. Set up packages

```bash
pkg update && pkg upgrade
pkg install nmap
```

No root required for basic Nmap scanning.

## 3. Connect to the same Wi-Fi as the Windows machine

Both devices must be on the same local network for this to work.

## 4. Scan the lab

Using the IP you found on the Windows machine (e.g. `192.168.1.42`):

```bash
nmap -sV 192.168.1.42
```

This enumerates open ports and services on `juice-shop` (3000) and `dvwa` (8080) if those host ports are exposed, or scan the Metasploitable container's own IP directly if you've put your phone on the same Docker network (more advanced — typically easier to run that part of the lab from the Windows host instead).

Useful flags for learning:

```bash
nmap -sV -sC 192.168.1.42        # service/version detection + default scripts
nmap -p- 192.168.1.42            # scan all 65535 ports (slower)
nmap -O 192.168.1.42             # OS detection (needs more privileges, may be limited without root)
```

## 5. Save your output

```bash
nmap -sV 192.168.1.42 -oN scan-output.txt
```

Then open or copy `scan-output.txt` (e.g. via `termux-setup-storage` to access shared storage) and paste its contents into `dashboard/index.html` to log and view the results as a readable report.

## Limits on Android

- No root needed for Nmap/Termux basics.
- Wi-Fi packet-injection tools (e.g. Aircrack-ng) typically need root + a compatible external adapter — not covered here.
- Heavy password cracking or running VMs is better suited to a laptop.

## Rules

Only scan the IP(s) of your own lab machine. Never scan your home router, ISP, work network, neighbors' devices, or anything you don't own or have written permission to test.
