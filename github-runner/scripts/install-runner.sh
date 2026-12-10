# First, we use Terraform to create an EC2 instance with the required IAM role and security group. When the instance starts, the User Data script runs automatically and installs all the required tools,
# such as Git, Terraform, Docker, AWS CLI, kubectl and Helm.
# After that, the script gets the GitHub credential from AWS Secrets Manager and uses it to generate a temporary registration token. Then it connects the EC2 instance 
# to our GitHub repository as a self-hosted runner.
# Once the runner status becomes Online, it is ready to execute our GitHub Actions pipeline jobs.


#!/bin/bash
set -euo pipefail

exec > >(tee /var/log/runner-setup.log) 2>&1

apt-get update

apt-get install -y \
  curl wget unzip git jq \
  ca-certificates docker.io

systemctl enable --now docker
usermod -aG docker ubuntu

# Install AWS CLI v2 using the official installer
# Install a pinned Terraform version
# Install a pinned kubectl version
# Install a pinned Helm version

# Download the approved GitHub Actions runner version
RUNNER_VERSION="YOUR_APPROVED_VERSION"

mkdir -p /home/ubuntu/actions-runner
cd /home/ubuntu/actions-runner

curl -fL -o runner.tar.gz \
  "https://github.com/actions/runner/releases/download/v${RUNNER_VERSION}/actions-runner-linux-x64-${RUNNER_VERSION}.tar.gz"

tar xzf runner.tar.gz
chown -R ubuntu:ubuntu /home/ubuntu/actions-runner

# Retrieve GitHub credential from Secrets Manager
# Generate a short-lived registration token through GitHub API
# Configure runner using config.sh
# Install and start the runner service





