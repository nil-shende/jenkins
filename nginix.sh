#!/bin/bash
set -e

# Update system
apt-get update -y

# Install nginx
apt-get install -y nginx

# Enable and start nginx
systemctl enable nginx
systemctl start nginx

# Create custom web page
cat <<EOF > /var/www/html/index.html
<!DOCTYPE html>
<html>
<head>
  <title>Welcome</title>
  <style>
    body { font-family: Arial; background-color: #f4f4f4; text-align: center; margin-top: 100px; }
    h1 { color: #2c3e50; }
  </style>
</head>
<body>
  <h1>NGINX Installed Successfully 🚀</h1>
  <p>Deployed using EC2 User Data</p>
</body>
</html>
EOF

# Restart nginx to apply changes
systemctl restart nginx
