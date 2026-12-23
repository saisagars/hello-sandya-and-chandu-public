#!/bin/bash
set -euo pipefail

dnf install -y nginx curl
curl -fsSL https://raw.githubusercontent.com/saisagars/hello-sandya-and-chandu-public/main/index.html -o /usr/share/nginx/html/index.html
systemctl enable --now nginx
