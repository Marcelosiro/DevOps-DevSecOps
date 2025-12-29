#!/usr/bin/env bash
set -e

echo "=== Cleaning up existing VMs ==="

# Stop VMs if running
multipass stop db-vm  2>/dev/null || true
multipass delete db-vm app-vm 2>/dev/null || true
multipass purge || true

echo "=== Cleanup complete ==="

# Define shared directory
HOST_SHARED_DIR="$HOME/shared"
VM_SHARED_DIR="/shared"
mkdir -p "$HOST_SHARED_DIR"

# Check TOKEN
if [ -z "$TOKEN" ]; then
  echo "ERROR: TOKEN not set"
  exit 1
fi

DB_HOST=$(multipass info db-vm | awk '/IPv4/ {print $2}')
export DB_HOST

envsubst '$TOKEN $DB_HOST' < cloud-init-app.yaml > cloud-init-app.rendered.yaml

# --- Launch DB VM ---
echo "Creating DB VM..."
multipass launch 22.04 \
    --name db-vm \
    --cpus 2 \
    --memory 4G \
    --disk 10G \
    --cloud-init cloud-init-db.yaml \
    --mount "$HOST_SHARED_DIR:$VM_SHARED_DIR"

# Use VM name for App VM connection
DB_HOST="db-vm"

# --- Launch App VM ---
echo "Creating App VM..."
multipass launch 22.04 \
    --name app-vm \
    --cpus 4 \
    --memory 4G \
    --disk 5G \
    --cloud-init cloud-init-app.rendered.yaml

# Provision the App VM (runs Spring Boot)
multipass exec app-vm -- bash -c "sudo -u ubuntu bash /usr/local/bin/provision-app.sh"

# Get App IP
APP_IP=$(multipass info app-vm | awk '/IPv4/ {print $2}')

# --- Wait for Spring Boot to start ---
echo "Waiting for Spring Boot (/employees) to start..."
until curl -s "http://$APP_IP:8080/employees" >/dev/null 2>&1; do
    echo -n "."
    sleep 2
done
echo
echo "Spring Boot is up!"


# Success messages
echo "======================================================"
echo '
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

'
echo "======================================================"
echo "Setup complete!"
echo "H2 DB → $DB_IP:9092"
echo "Spring Boot App → http://$APP_IP:8080/employees"
echo "H2 Console → http://$APP_IP:8080/h2-console"
echo "======================================================"