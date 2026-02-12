#!/bin/bash

echo "=====  RHCSA PROJECT 2 :Production web server ====="

#1.Enable networking + test

echo "Checking network interfaces..."
ip a

echo "Testing internet connectivity..."
ping -c 3 8.8.8.8 

#2.Install Required Packages

echo "Installing httpd, Firewall, Flatpak..."

sudo dnf install -y httpd firewalld flatpak git curl

#3.Enable services

echo "Starting services..."

sudo systemctl enable --now httpd
sudo systemctl enable --now firewalld 

#4.Create Web Page 

echo "Creating web content..."

echo "<h1>Production web server - servera</h1>" | sudo tee /var/www/html/index.html

#5.Firewall Configuration

echo "Allowing Http traffic..."

sudo firewall-cmd --permanent --add-service=http
sudo firewall-cmd --reload

#6.Selinux content fix 

echo "Fixing SElinux labels..."

sudo restorecon -Rv /var/www/html

#7.Create Flatpak user

echo "Creating user:flatuser"

sudo useradd flatuser
echo "flatuser:passwd123" | sudo chpasswd

#8.Configure Flatpak repo

echo "Adding Flathub repo"

sudo flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo

#9.Install flatpak app 

echo "Installing FLatpak app (calculator)..."
su - flatuser
sudo flatpak install  flathub org.gnome.Calculator
 

#10.Create Cron Logging Job

echo "creating cron job..."

sudo tee /usr/local/bin/web_status_log.sh > /dev/null <<EOF
#!/bin/bash
echo "==== \$(date) ====" >> /var/log/web_status.log
systemctl is-active httpd >> /var/log/web_status.log
EOF

sudo chmod +x /usr/local/bin/web_status_log.sh

echo "*/2 * * * * root /usr/local/bin/web_status_log.sh" | sudo tee /etc/cron.d/webstatus

#11.Troubleshooting output
echo "Service Status:"
systemctl status httpd --no-pager

echo "Firewall:"
sudo firewall-cmd --list-all

echo "SELinux:"
getenforce

echo "Local WEb Test:"
curl http://localhost

echo "==== Project Complete ====="


