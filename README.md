# Hardened Portfolio Website on AWS EC2

**Course:** Linux Fundamentals (BSRAI - 4th Semester)  
**Student:** Muhammad Hassnain Tahir (70182547)  
**Instructor:** Umaira Ahmad Sial  

## Overview
A 4-page static portfolio website packaged in an Alpine Nginx Docker container and deployed on an AWS EC2 Ubuntu LTS server, hardened against unauthorized access and automated with Bash scripts and cron.

## Build & Run Container
```bash
docker build -t mysite:1.0 .
docker run -d --name portfolio-web --restart unless-stopped -p 80:80 mysite:1.0
```

## Deploy on EC2
```bash
chmod 750 scripts/*.sh
./scripts/deploy.sh
```

## Server Hardening Summary
1. Enabled automatic security updates (`unattended-upgrades`).
2. Disabled root login and password authentication in `/etc/ssh/sshd_config`.
3. Enabled UFW firewall (`default deny incoming`, allowing only ports 22 and 80).
4. Verified minimal open ports via `sudo ss -tulpn`.
5. Disabled unused service (`ModemManager.service`).
6. Monitored failed SSH login attempts via `journalctl` pipelines.
7. Enforced least privilege (`400` on `.pem`, `750` on scripts, `.gitignore` & `.dockerignore`).
8. Audited system with `lynis` (Hardening Index: 65) and configured `/etc/issue` & `/etc/issue.net` banners.
