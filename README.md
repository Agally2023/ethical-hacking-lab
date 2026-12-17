# Ethical Hacking Lab

A personal, legal practice environment for learning penetration testing, plus a dashboard for turning your own scan output into readable reports.

## Contents

- `docker-compose.yml` — spins up intentionally vulnerable targets (OWASP Juice Shop, DVWA, Metasploitable) on an isolated Docker network, for attacking from your own machine only.
- `README-Windows.md` — setting up Docker Desktop and finding your lab's IP.
- `README-Android.md` — using Termux + Nmap from your phone as the attacking device against the lab.
- `dashboard/index.html` — a static web app where you paste in raw output from Nmap, Wireshark exports, Burp/ZAP, etc. *after running them yourself*, and it parses + stores the results in Supabase and renders a clean, readable report.

## Scope and rules

- Every target here runs on your own machine, inside Docker, on an isolated network.
- Only scan/attack systems you own or have explicit written authorization to test.
- In Kenya, unauthorized access to a computer system is an offence under the Computer Misuse and Cybercrimes Act, 2018.
- The dashboard is a *reporting* tool. It does not launch scans, exploits, or connect to arbitrary targets — it only reads output you paste in after you've run the tools yourself.

## Quick start

1. Install Docker Desktop on Windows, then `docker compose up -d` in this folder.
2. Find your machine's LAN IP (`ipconfig`).
3. From your Android phone's Termux, run `nmap -sV <your-ip>` against the lab.
4. Open `dashboard/index.html` in a browser and paste the scan output in to log and view results.

See `README-Windows.md` and `README-Android.md` for details.

## Pushing this to GitHub yourself

```bash
git clone https://github.com/Agally2023/ethical-hacking-lab.git
cd ethical-hacking-lab
# copy all files from this folder in here
git add .
git commit -m "Add lab config and dashboard"
git push
```
