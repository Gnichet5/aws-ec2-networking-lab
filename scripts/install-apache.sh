#!/usr/bin/env bash
set -euo pipefail

# Reconstructed lab bootstrap script for Amazon Linux 2 / 2023
dnf update -y || yum update -y
dnf install -y httpd || yum install -y httpd

systemctl enable httpd
systemctl start httpd

cat <<'EOF' > /var/www/html/index.html
<!DOCTYPE html>
<html lang="en">
<head><meta charset="UTF-8"><title>AWS EC2 Networking Lab</title></head>
<body>
  <h1>AWS EC2 &amp; Networking Lab</h1>
  <p>Apache HTTP Server running inside VPC 10.20.0.0/16.</p>
</body>
</html>
EOF

systemctl status httpd --no-pager
