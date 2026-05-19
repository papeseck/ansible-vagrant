#!/bin/bash

sudo apt update -y
sudo apt upgrade -y

sudo apt install -y openssh-server

sudo groupadd -g 1200 ansible

sudo useradd -u 1200 \
-g 1200 \
-m \
-c "User Ansible" \
-s /bin/bash ansible

echo "ansible ALL=(ALL) NOPASSWD: ALL" | sudo tee /etc/sudoers.d/ansible

sudo mkdir -p /home/ansible/.ssh

sudo touch /home/ansible/.ssh/authorized_keys

sudo chmod 700 /home/ansible/.ssh
sudo chmod 600 /home/ansible/.ssh/authorized_keys

sudo chown -R ansible:ansible /home/ansible

echo "192.168.10.10 ansible.lcf.io" | sudo tee -a /etc/hosts
echo "192.168.10.20 target.lcf.io" | sudo tee -a /etc/hosts