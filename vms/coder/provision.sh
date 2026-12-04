#!/bin/sh
# Coding-agent VM: omp, GitHub CLI, Docker (for the admin only). Run once as
# root by vms/create.sh, after base.sh. The agent ends up an ordinary user:
# no sudo, and not in the docker group, which would give root.
set -eu
export DEBIAN_FRONTEND=noninteractive

apt-get install -y --no-install-recommends \
    build-essential python3 python3-venv python3-pip nodejs npm \
    ripgrep fd-find unzip gh docker.io docker-cli docker-compose docker-buildx \
    bubblewrap socat
systemctl enable --now docker

# Install the standalone ARM64-compatible binary as agent, not root.
su - agent -c 'set -o pipefail; curl -fsSL https://omp.sh/install | sh -s -- --binary'
su - agent -c '"$HOME/.local/bin/omp" --version'

# Last step: take sudo away from the agent. Root tasks run from the Pi with
# `incus exec coder -- ...`.
rm -f /etc/sudoers.d/agent
