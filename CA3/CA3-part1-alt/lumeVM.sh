#!/bin/bash
set -e
# Run ubuntu vm
#source ./lumeSTART.sh

# Get the Lume VM IP
LUMEVM_IP=$(lume ls | awk 'NR==2 {print $10}')
TOKEN="$TOKEN"

# Repo URL
REPO="https://***REMOVED-GITHUB-TOKEN***@github.com/devops2526-1251995-1252009/devops2526-1251995-1252009.git"
REPO_DIR="devops2526-1251995-1252009"


#scp "$TOKENPATH" lume@"$LUMEVM_IP":/home/lume/

# Run commands on the remote VM
ssh -t lume@"$LUMEVM_IP" << EOF
echo "lume" | sudo -S killall unattended-upgrade
echo "lume" | sudo -S dpkg --configure -a
echo "lume" | sudo -S apt update
echo "lume" | sudo -S apt-get install -y git openjdk-17-jdk
echo "Provisioning complete!"

##Validate Token
#if [ -z "$TOKEN" ]; then
#  echo "ERROR: TOKEN environment variable is not set"
#  exit 1
#fi

echo "=== Checking repo ==="

# Clone or pull repository
if [ -d "$REPO_DIR" ]; then
  echo "Repo exists, pulling latest changes..."
  cd "$REPO_DIR"
  git pull
else
  echo "Repo not found, cloning..."
  git clone "$REPO"
  cd "$REPO_DIR"
fi

cd /home/lume/"$REPO_DIR"/CA2/CA2-part2
echo "switched to /CA2/CA2-part2"
git switch CA3-part1

#./gradlew build
echo "Starting REST services with spring in the background..."
./gradlew bootrun &

cd ../CA2-part1/gradle_basic_demo
echo "switched to CA2/CA2-part1/gradle_basic_demo"

echo "Starting Chat Server in the background..."
./gradlew runServer &

echo "All tasks started successfully!"
echo "Use port $LUMEVM_IP:8080 to access Building REST services with spring."
echo "Use port $LUMEVM_IP:59001 to access Chat server."

EOF




