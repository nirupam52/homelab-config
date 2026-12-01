#!/bin/sh
# Coding-agent VM: omp, Docker, GitHub CLI. Run once as root by
# vms/create.sh, after base.sh.
set -eu
export DEBIAN_FRONTEND=noninteractive

apt-get install -y --no-install-recommends \
    build-essential python3 python3-venv python3-pip nodejs npm \
    ripgrep fd-find unzip gh docker.io docker-cli docker-compose docker-buildx \
    bubblewrap socat
systemctl enable --now docker
usermod -aG docker agent

# Install the standalone ARM64-compatible binary as agent, not root.
su - agent -c 'set -o pipefail; curl -fsSL https://omp.sh/install | sh -s -- --binary'
su - agent -c '"$HOME/.local/bin/omp" --version'
