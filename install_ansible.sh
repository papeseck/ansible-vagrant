#!/bin/bash

sudo apt update -y
sudo apt upgrade -y

sudo apt install -y git software-properties-common

sudo apt-add-repository --yes --update ppa:ansible/ansible

sudo apt install -y ansible

sudo groupadd -g 1200 ansible

sudo useradd -u 1200 \
-g 1200 \
-m \
-c "User Ansible" \
-s /bin/bash ansible

sudo chmod 775 /home/ansible
sudo chown -R ansible:ansible /home/ansible

echo "ansible ALL=(ALL) NOPASSWD: ALL" | sudo tee /etc/sudoers.d/ansible

echo "192.168.10.10 ansible.lcf.io" | sudo tee -a /etc/hosts
echo "192.168.10.20 target.lcf.io" | sudo tee -a /etc/hosts