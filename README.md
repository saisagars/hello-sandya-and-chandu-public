# Hello Sandya and Chandu — AWS EC2

Public static greeting page. The repository can be downloaded and deployed to EC2 without GitHub credentials.

## Deploy on an Amazon Linux 2023 EC2 instance

1. Create a public EC2 instance and allow inbound HTTP on TCP port 80 in its security group. Limit SSH (port 22) to your IP.
2. During launch, open **Advanced details** and paste the contents of `ec2-user-data.sh` into **User data**.
3. Launch the instance. After its status checks pass, open `http://<instance-public-ip>/`.

The startup script installs Nginx and fetches `index.html` from this public repository. No GitHub password or token is needed. User data normally runs only on the first boot.
