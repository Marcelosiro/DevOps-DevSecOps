#!/bin/env bash
set -e

SSH_FILE="/home/ubuntu/.ssh/authorized_keys"

# Create a temporary file only with the added SSH key (it will be on top)
head -n 1 "$SSH_FILE" > "${SSH_FILE}.tmp"

# Substitute the authorized keys with the temporary file
mv "${SSH_FILE}.tmp" "$SSH_FILE"

# Ensure correct ownership
chown ubuntu:ubuntu "$SSH_FILE"
chmod 600 "$SSH_FILE"

# Success message
echo "Multipass ssh key removed!"
