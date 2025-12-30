#!/usr/bin/env bash
set -e

# Define VM's properties
DB_NAME=db
APP_NAME=app

# Stop VMs if running
if multipass list | grep -q "^$DB_NAME"; then
  echo "Deleting $DB_NAME virtual machine"
  multipass delete "$DB_NAME" --purge
fi

if multipass list | grep -q "^$APP_NAME"; then
  echo "Deleting $APP_NAME virtual machine"
  multipass delete "$APP_NAME" --purge
fi

echo "=== Cleanup complete ==="

# If TOKEN is not set, then exit
if [ -z "$TOKEN" ]; then
  echo "ERROR: TOKEN not set"
  exit 1
fi

# If SSH_KEY_PATH is not set, then exit
if [ -z "$SSH_PUBLIC_KEY" ]; then
  echo "ERROR: SSH_PUBLIC_KEY not set"
  exit 1
fi

# Define shared directory
HOST_SHARED_DIR="$HOME/shared"
VM_SHARED_DIR="/shared"

# Ensure shared folder exists
mkdir -p "$HOST_SHARED_DIR"

# Parse SSH public key variable into the db YAML file
envsubst '$SSH_PUBLIC_KEY' < cloud-init-db.yaml > cloud-init-db.rendered.yaml

# Launch DB VM
echo "Creating "$DB_NAME" VM..."
multipass launch 22.04 \
    --name "$DB_NAME" \
    --cpus 2 \
    --memory 4G \
    --disk 10G \
    --cloud-init cloud-init-db.rendered.yaml \
    --mount "$HOST_SHARED_DIR:$VM_SHARED_DIR"

# Health checks
# Wait for the DB to report Running
echo "Waiting for $DB_NAME VM to be running..."
until [ "$(multipass info "$DB_NAME" | awk '/State/ {print $2}')" = "Running" ]; do
    sleep 1
done

# Get DB IP
DB_IP=$(multipass info "$DB_NAME" | awk '/IPv4/ {print $2; exit}')

# Run the provisioning fil
multipass exec "$DB_NAME" -- bash /usr/local/bin/provision-db.sh

# Remove the Multipass SSH Key and keep only your SSH_PUBLIC_KEY (multipass shell will NOT work after this)
multipass exec "$DB_NAME" -- bash -c '
SSH_FILE="/home/ubuntu/.ssh/authorized_keys"
head -n 1 "$SSH_FILE" > "${SSH_FILE}.tmp"
mv "${SSH_FILE}.tmp" "$SSH_FILE"
chown ubuntu:ubuntu "$SSH_FILE"
chmod 600 "$SSH_FILE"
echo "Multipass ssh key removed!"
'

echo "H2 TCP server is UP on port 9092"
echo "Database files will be in /shared (e.g. /shared/payrolldb.mv.db)"

#Parse TOKEN, DB_IP and SSH_PUBLIC_KEY variables into the APP YAML file
export DB_IP
envsubst '$TOKEN $DB_IP $SSH_PUBLIC_KEY' < cloud-init-app.yaml > cloud-init-app.rendered.yaml

# Launch App VM
echo "Creating $APP_NAME VM..."
multipass launch 22.04 \
    --name "$APP_NAME" \
    --cpus 4 \
    --memory 4G \
    --disk 5G \
    --cloud-init cloud-init-app.rendered.yaml

# Wait for the APP to report Running
echo "Waiting for $APP_NAME VM to be running..."
until [ "$(multipass info "$APP_NAME" | awk '/State/ {print $2}')" = "Running" ]; do
    sleep 1
done

# Get App IP
APP_IP=$(multipass info "$APP_NAME" | awk '/IPv4/ {print $2; exit}')

# Remove the Multipass SSH Key and keep only your SSH_PUBLIC_KEY (multipass shell will NOT work after this)
multipass exec "$APP_NAME" -- bash -c '
SSH_FILE="/home/ubuntu/.ssh/authorized_keys"
head -n 1 "$SSH_FILE" > "${SSH_FILE}.tmp"
mv "${SSH_FILE}.tmp" "$SSH_FILE"
chown ubuntu:ubuntu "$SSH_FILE"
chmod 600 "$SSH_FILE"
echo "Multipass ssh key removed!"
'

# Wait for Spring Boot to start:
echo "Waiting for Spring Boot to start..."
until curl -s "http://$APP_IP:8080/employees" >/dev/null 2>&1; do
    echo -n "."
    sleep 1
done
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
              | |      Part 2-alt       | |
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
echo "Spring Boot App → http://$APP_IP:8080/employees"
echo "H2 Console → http://$APP_IP:8080/h2-console"
echo "Access $DB_NAME VM: ssh ubuntu@$DB_IP"
echo "Access $APP_NAME VM: ssh ubuntu@$APP_IP"
echo "======================================================"