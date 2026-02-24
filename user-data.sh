#!/bin/bash
yum update -y
yum install nginx -y
systemctl start nginx
echo "Deployed via Terraform Auto Scaling" > /usr/share/nginx/html/index.html
