#!/bin/bash
set -eux
dnf install -y httpd
systemctl enable --now httpd
echo "<html><body><h1>AWS EC2 Enterprise Lab</h1><p>Apache is running successfully.</p></body></html>" > /var/www/html/index.html
