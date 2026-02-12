RHCSA Project 2 — Production Web Server Deployment (RHEL 10)
Project Overview

This project is on  Red Hat Enterprise Linux (RHEL 10) server is configured as a production-ready web host.
The goal is to implement core RHCSA-level skills including service management, networking validation, SELinux handling, firewall configuration, Flatpak usage, and automation using cron.

The server (servera) was deployed inside a VirtualBox lab environment to replicate an Enterprise infrastructure scenario.

 Objectives

Configure networking and verify connectivity
Deploy and manage an Apache HTTP web server
Configure firewall rules and SELinux contexts
Create a dedicated non-root user for application management
Install a Flatpak application under a user environment
Implement automated health logging using cron
Practice troubleshooting and system validation

OS	RHEL 10
VM Platform	Oracle VirtualBox
Hostname	servera
Services	httpd, firewalld, crond
Package Manager	dnf
Automation	bash + cron
 Key Features Implemented
 Networking Verification

Checked active interfaces using ip a

Validated internet connectivity using ping

Verified local web access with curl

Apache Web Server Deployment

Installed httpd

Enabled and started service using systemd

Created a custom web page inside:

/var/www/html/index.html
 Firewall Configuration

Allowed HTTP traffic permanently:

firewall-cmd --permanent --add-service=http
firewall-cmd --reload
 SELinux Integration

Restored proper file contexts:

restorecon -Rv /var/www/html
Flatpak User Environment

Created non-root user: flatuser

Added Flathub repository

Installed a Flatpak application using user scope

Created monitoring script:

/usr/local/bin/web_status_log.sh

Cron job logs Apache status every 2 minutes:

/var/log/web_status.log

Example Output:
when cron runs every two minute
==== Thu Feb 12 13:04 ====
active

 Project Structure
project2-production-web/
│
├── project2_production_web.sh
└── README.md

to verify and run

chmod +x project2_production_web.sh
./project2_production_web.sh

Verify services:

systemctl status httpd
cat /var/log/web_status.log

Linux Service Management (systemctl)

Networking Diagnostics
SELinux Context Management
Firewall Administration
Bash Automation
Cron Scheduling
Flatpak Application Management
Log Monitoring


Role Focus: Linux Administration / RHCSA Preparation
