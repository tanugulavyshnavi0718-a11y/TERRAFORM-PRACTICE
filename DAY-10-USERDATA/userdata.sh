#!/bin/bash

echo "Installing Nginx"

sudo yum update -y
sudo yum install nginx -y

echo "<h1>Welcome to Linux EC2 Server</h1>" > /usr/share/nginx/html/index.html
echo "<h2>Created using Terraform User Data</h2>" >> /usr/share/nginx/html/index.html

sudo systemctl start nginx
sudo systemctl enable nginx