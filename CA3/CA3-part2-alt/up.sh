#!/usr/bin/env bash
set -e

# Disk size for both VMs
DISK=20G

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

# --- Prepare App VM cloud-init with TOKEN ---
envsubst '$TOKEN' < cloud-init-app.yaml > cloud-init-app.template.yaml


# --- Launch DB VM ---
if multipass list | grep -q "^db-vm"; then
    echo "DB VM exists → starting"
    multipass start db-vm
else
    echo "Creating DB VM..."
    multipass launch 22.04 \
        --name db-vm \
        --cpus 2 \
        --mem 4G \
        --disk $DISK \
        --cloud-init cloud-init-db.yaml \
        --mount "$HOST_SHARED_DIR:$VM_SHARED_DIR"
fi

# gets the IP address of the DB VM and stores it in a variable
DB_IP=$(multipass info db-vm | awk '/IPv4/ {print $2}')

# --- Launch App VM ---
if multipass list | grep -q "^app-vm"; then
    echo "App VM exists → starting"
    multipass start app-vm
else
    echo "Creating App VM..."
    multipass launch 22.04 \
        --name app-vm \
        --cpus 4 \
        --mem 2G \
        --disk $DISK \
        --cloud-init cloud-init-app.yaml
fi

# Pass DB IP to App VM temporarily for provisioning
multipass exec app-vm -- bash -c "echo 'export DB_HOST=$DB_IP' >> /home/ubuntu/.bashrc"

echo "Both VMs are up!"
echo "H2 DB → $DB_IP:9092"
echo "App VM → http://$(multipass info app-vm | awk '/IPv4/ {print $2}'):8080"