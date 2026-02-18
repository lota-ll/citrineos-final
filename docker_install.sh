#!/bin/bash

# 1.      
echo "---    ---"
for pkg in docker.io docker-doc docker-compose docker-compose-v2 podman-docker containerd runc; do sudo apt-get remove $pkg; done

# 2.      
echo "---   ---"
sudo apt-get update
sudo apt-get install -y ca-certificates curl gnupg

# 3.   GPG  Docker
echo "---   Docker ---"
sudo install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
sudo chmod a+r /etc/apt/keyrings/docker.gpg

# 4.     Apt
echo "---   ---"
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
  $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

# 5.  Docker Engine  Docker Compose
echo "---  Docker  Docker Compose ---"
sudo apt-get update
sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

# 6.    (   sudo docker...)
echo "---   $USER   docker ---"
sudo usermod -aG docker $USER

# 7.  
sudo systemctl enable docker
sudo systemctl start docker

echo "  !"
echo "  :    (logout)   ,      ."
