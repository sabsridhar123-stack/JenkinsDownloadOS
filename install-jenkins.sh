#!/bin/bash
# Jenkins installation script for Ubuntu/Debian and RHEL/CentOS/Amazon Linux
 
set -euo pipefail
 
echo "=== Detecting OS ==="
OS=""
if [ -f /etc/os-release ]; then
    . /etc/os-release
    OS=$ID
fi
 
echo "Detected OS: $OS"
 
if [[ "$OS" == "ubuntu" || "$OS" == "debian" ]]; then
    echo "=== Installing Jenkins on Ubuntu/Debian ==="
    sudo apt update -y
    sudo apt install -y openjdk-11-jdk curl gnupg
 
    # Add Jenkins repo & key
    curl -fsSL https://pkg.jenkins.io/debian-stable/jenkins.io-2023.key | sudo tee \
        /usr/share/keyrings/jenkins-keyring.asc > /dev/null
 
    echo deb [signed-by=/usr/share/keyrings/jenkins-keyring.asc] \
        https://pkg.jenkins.io/debian-stable binary/ | \
        sudo tee /etc/apt/sources.list.d/jenkins.list > /dev/null
 
    sudo apt update -y
    sudo apt install -y jenkins
    sudo systemctl enable --now jenkins
 
elif [[ "$OS" == "amzn" ]]; then
    echo "=== Installing Jenkins on Amazon Linux 2023 ==="
    sudo dnf update -y
    # Install Amazon Corretto 17 (recommended for Jenkins)
    sudo dnf install -y java-17-amazon-corretto wget
 
    # Add Jenkins repo & key
    sudo wget -O /etc/yum.repos.d/jenkins.repo \
        https://pkg.jenkins.io/redhat-stable/jenkins.repo
    sudo rpm --import https://pkg.jenkins.io/redhat-stable/jenkins.io-2023.key
 
    sudo dnf install -y jenkins
    sudo systemctl enable --now jenkins
 
elif [[ "$OS" == "centos" || "$OS" == "rhel" ]]; then
    echo "=== Installing Jenkins on RHEL/CentOS ==="
    sudo yum update -y
    sudo yum install -y java-11-openjdk wget
 
    sudo wget -O /etc/yum.repos.d/jenkins.repo \
        https://pkg.jenkins.io/redhat-stable/jenkins.repo
    sudo rpm --import https://pkg.jenkins.io/redhat-stable/jenkins.io-2023.key
 
    sudo yum install -y jenkins
    sudo systemctl enable --now jenkins
 
else
    echo "Unsupported OS: $OS"
    echo "Please install Jenkins manually for this distribution."
    exit 1
fi
 
echo "=== Jenkins Installation Completed ==="
echo "Check Jenkins status with: sudo systemctl status jenkins"
echo "Access Jenkins at: http://<your-server-ip>:8080"
echo "Initial admin password:"
echo "  sudo cat /var/lib/jenkins/secrets/initialAdminPassword"
