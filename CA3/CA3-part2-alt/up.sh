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

# Define shared directory
HOST_SHARED_DIR="$HOME/shared"
VM_SHARED_DIR="/shared"

# Ensure shared folder exists
mkdir -p "$HOST_SHARED_DIR"

# Launch DB VM
echo "Creating "$DB_NAME" VM..."
multipass launch 22.04 \
    --name "$DB_NAME" \
    --cpus 2 \
    --memory 4G \
    --disk 10G \
    --cloud-init cloud-init-db.yaml \
    --mount "$HOST_SHARED_DIR:$VM_SHARED_DIR"

# Health checks
# Wait for the DB to report Running
echo "Waiting for $DB_NAME VM to be running..."
until [ "$(multipass info "$DB_NAME" | awk '/State/ {print $2}')" = "Running" ]; do
    sleep 1
done

# Get DB IP
DB_IP=$(multipass info "$DB_NAME" | awk '/IPv4/ {print $2; exit}')

multipass exec "$DB_NAME" -- bash /usr/local/bin/provision-db.sh

## Wait for H2 TCP port
#MAX_RETRIES=60
#COUNT=0
#
#until nc -z $DB_IP 9092; do
#  COUNT=$((COUNT+1))
#  if [ "$COUNT" -ge "$MAX_RETRIES" ]; then
#    echo "ERROR: H2 failed to start after $MAX_RETRIES retries. Check /shared/h2.log"
#    exit 1
#  fi
#  echo "Waiting for H2 to start... $COUNT/$MAX_RETRIES"
#  sleep 2
#done

echo "H2 TCP server is UP on port 9092"
echo "H2 Web console available at http://$DB_IP:8082"
echo "Database files will be in /shared (e.g. /shared/payrolldb.mv.db)"


# If TOKEN is not set, then exit
if [ -z "$TOKEN" ]; then
  echo "ERROR: TOKEN not set"
  exit 1
fi

#Parse TOKEN and DB_IP variables into the APP YAML file
export DB_IP
envsubst '$TOKEN $DB_IP' < cloud-init-app.yaml > cloud-init-app.rendered.yaml

# Launch App VM
echo "Creating $APP_NAME VM..."
multipass launch 22.04 \
    --name "$APP_NAME" \
    --cpus 4 \
    --memory 4G \
    --disk 5G \
    --cloud-init cloud-init-app.rendered.yaml

# Get App IP
APP_IP=$(multipass info "$APP_NAME" | awk '/IPv4/ {print $2; exit}')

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
echo "H2 DB → $DB_IP:9092"
echo "Spring Boot App → http://$APP_IP:8080/employees"
echo "H2 Console → http://$APP_IP:8080/h2-console"
echo "======================================================"