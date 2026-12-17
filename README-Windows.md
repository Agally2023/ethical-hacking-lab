# Windows Setup — Lab Host

This machine hosts the vulnerable targets. Your phone (or another device) will be the attacker, scanning this machine over your local Wi-Fi/LAN.

## 1. Install Docker Desktop

Download from https://www.docker.com/products/docker-desktop/ and install. Enable WSL2 backend if prompted (recommended).

## 2. Start the lab

From the folder containing `docker-compose.yml`:

```powershell
docker compose up -d
```

Check everything is running:

```powershell
docker compose ps
```

You should see `juice-shop`, `dvwa`, and `metasploitable` listed as `Up`.

## 3. Find this machine's IP address

```powershell
ipconfig
```

Look for the `IPv4 Address` under your active Wi-Fi or Ethernet adapter (e.g. `192.168.1.42`). This is the IP your phone will scan.

## 4. Access targets directly (optional, for browser-based testing)

- Juice Shop: `http://<your-ip>:3000`
- DVWA: `http://<your-ip>:8080` (default login: `admin` / `password`, set security level to "low" for beginners)

Metasploitable has no exposed browser port by design — enumerate it with Nmap first to see what's open.

## 5. Finding Metasploitable's container IP

Since Metasploitable isn't published to a host port, find its internal IP to scan it directly:

```powershell
docker inspect -f "{{.NetworkSettings.Networks.ethical-hacking-lab_hacklab.IPAddress}}" metasploitable
```

Scan that IP from a device on the same Docker network, or run Nmap from the Windows host itself:

```powershell
nmap -sV <metasploitable-container-ip>
```

## 6. Shutting down

```powershell
docker compose down
```

## Rules

Only scan/attack `juice-shop`, `dvwa`, and `metasploitable` on this lab network. Never point these tools at your home router, ISP, work network, or anything you don't own or have written permission to test.
