# Linux Fundamentals Semester Project

Name: Jalil Ahmad
SAP ID: 70180851
Section: B
University: The University of Lahore

## Project
Automatic Battery Switching System Portfolio

## Description
An engineering portfolio deployed on AWS EC2
using Ubuntu, Docker and nginx.

## Deployment
chmod 750 scripts/*.sh
./scripts/deploy.sh

## Automation
- Website deployment
- Health check every five minutes
- Daily backup at 02:00
- Retention of the latest three backups

## Security
- SSH key authentication
- UFW firewall
- Automatic security updates
- Failed login monitoring
- Fail2ban
- Lynis hardening index improved from 65 to 66

## Website
http://3.26.64.192
