# Linux Fundamentals Semester Project

- Name: Jalil Ahmad
- SAP ID: 70180851
- Section: B
- University: The University of Lahore

## Project Description
An engineering portfolio featuring the Automatic Battery Switching System, hosted on AWS EC2 using Ubuntu, Docker and nginx.

## AWS Connection
```bash
ssh -i Jalil1.pem ubuntu@3.26.64.192
```

## Docker Build and Run
```bash
docker build -t jalil-portfolio:1.0 .
docker run -d --name jalil-portfolio --restart unless-stopped -p 80:80 jalil-portfolio:1.0
```

The Docker run command is for a new deployment.

## Automated Deployment
```bash
chmod 750 scripts/*.sh
./scripts/deploy.sh
./scripts/healthcheck.sh
./scripts/backup.sh
```

## Cron Automation
- Health check every 5 minutes.
- Daily backup at 02:00 server time.
- Retention of the latest three backups.

## Server Security
- SSH key authentication.
- Root and password login disabled.
- AWS SSH port 22 restricted to My IP.
- HTTP port 80 allowed for public access.
- UFW firewall enabled.
- Automatic security updates enabled.
- Apache2 disabled.
- Failed login monitoring and Fail2ban.
- Lynis security audit: initial index 65, improved to 66 after hardening. Latest saved index checked on 1 January 2027: 62.

## Verification Commands
```bash
docker ps
curl http://localhost/health.txt
sudo ufw status verbose
sudo sshd -T
sudo ss -tulpn
crontab -l
ls -lh ~/backups
git log --oneline
```

## Website
http://3.26.64.192/
