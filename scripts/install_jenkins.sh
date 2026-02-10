#!/bin/bash
set -e
sudo apt update -y
sudo apt install -y openjdk-17-jdk docker.io awscli
sudo systemctl enable docker
sudo systemctl start docker

curl -fsSL https://pkg.jenkins.io/debian-stable/jenkins.io-2023.key | sudo tee /usr/share/keyrings/jenkins-keyring.asc > /dev/null
echo deb [signed-by=/usr/share/keyrings/jenkins-keyring.asc] https://pkg.jenkins.io/debian-stable binary/ | sudo tee /etc/apt/sources.list.d/jenkins.list > /dev/null

sudo apt update -y
sudo apt install -y jenkins
sudo usermod -aG docker jenkins
sudo systemctl enable jenkins
sudo systemctl start jenkins

echo "Jenkins installed. Initial admin password:"
sudo cat /var/lib/jenkins/secrets/initialAdminPassword
