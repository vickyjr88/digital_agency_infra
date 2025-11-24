#!/bin/bash
sudo apt-get update
sudo apt-get install -y docker.io docker-compose git
sudo usermod -aG docker ubuntu
# Start Docker
sudo systemctl enable docker
sudo systemctl start docker
