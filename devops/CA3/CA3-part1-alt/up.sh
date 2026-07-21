#!/usr/bin/env bash
set -e

# Define VM's properties
VM_NAME=vm
CPUS=4
MEM=4G
DISK=20G

# Delete VM if it exists (to allow re-provisioning)
if multipass list | grep -q "^$VM_NAME"; then
  echo "Deleting $VM_NAME virtual machine"
  multipass delete "$VM_NAME" --purge
fi

# Define host and guest shared directories
HOST_SHARED_DIR="$HOME/shared"
VM_SHARED_DIR="/shared"

# Ensure shared folder exists
mkdir -p "$HOST_SHARED_DIR"

# If TOKEN is not set, then exit
if [ -z "$TOKEN" ]; then
  echo "ERROR: TOKEN not set"
  exit 1
fi

# envsubst copies an environment variable to be used in this .yaml
envsubst '$TOKEN' < cloud-init.yaml > cloud-init.rendered.yaml

# Create VM
echo "Creating VM"
multipass launch 22.04 \
  --name "$VM_NAME" \
  --cpus "$CPUS" \
  --memory "$MEM" \
  --disk "$DISK" \
  --cloud-init cloud-init.rendered.yaml \
  --mount "$HOST_SHARED_DIR:$VM_SHARED_DIR"


# Health checks
# Wait for the VM to report Running
echo "Waiting for VM to be running..."
until [ "$(multipass info "$VM_NAME" | awk '/State/ {print $2}')" = "Running" ]; do
    sleep 1
done

VM_IP=$(multipass info "$VM_NAME" | awk '/IPv4/ {print $2}')

# Wait for Spring Boot to start:
echo "Waiting for Spring Boot (8080) to start..."
until curl -s "http://$VM_IP:8080/" >/dev/null 2>&1; do
    echo -n "."
    sleep 1
done
echo "Spring Boot is up!"

# Success messages
echo "======================================================"
echo "
              ,---------------------------,
              |  /---------------------\  |
              | |        SwITch         | |
              | |        DEVOPS         | |
              | |         CA3           | |
              | |                       | |
              | |      Part 1-alt       | |
              |  \_____________________/  |
              |___________________________|
            ,---\_____     []     _______/------,
          /         /______________\           /|
        /___________________________________ /  | ___
        |                                   |   |    )
        |  _ _ _                 [-------]  |   |   (
        |  o o o                 [-------]  |  /    _)_
        |__________________________________ |/     /  /
    /-------------------------------------/|      ( )/
  /-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/ /
/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/-/ /
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

"
echo "======================================================"
echo "Setup complete!"
echo "Spring Boot → http://$VM_IP:8080/employees"
echo "H2 Console → http://$VM_IP:8080/h2-console"
echo "Chat Server → $VM_IP:59001 (non-HTTP)"
echo "Chat Client → ./gradlew runClient --args=\"$VM_IP 59001\""
