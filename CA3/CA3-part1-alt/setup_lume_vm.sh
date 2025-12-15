#!/bin/bash

# Define VM name
VM_NAME="my-macos-vm"

# Define ports to forward (host:vm)
PORTS=(8080 59001)

# Define provisioning scripts
PROVISION_SCRIPT_1="provisioning.sh"
PROVISION_SCRIPT_2="cloneRun.sh"

# Create provisioning scripts
cat > "$PROVISION_SCRIPT_1" << 'EOF'
#!/bin/bash
# Update and install dependencies
echo "Running provisioning script..."
brew update
brew install git gradle maven
echo "Provisioning complete!"
EOF

cat > "$PROVISION_SCRIPT_2" << 'EOF'
#!/bin/bash
# Validate TOKEN
if [ -z "$TOKEN" ]; then
  echo "ERROR: TOKEN environment variable is not set"
  echo "Please set a TOKEN environment variable with your GitHub Token"
  exit 1
fi

# Repo URL
REPO="https://x-access-token:${TOKEN}@github.com/devops2526-1251995-1252009/devops2526-1251995-1252009.git"
REPO_DIR="devops2526-1251995-1252009"

echo "==========================================================="
echo "Checking repo..."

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

echo "Repo located at $(pwd)"
echo "==========================================================="

echo "Switching to correct branch..."
git switch CA3-part1

echo "==========================================================="

cd CA2/CA2-part2
echo "Switched to /CA2/CA2-part2 - REST services with spring"

# Ensure gradlew exists and is executable
if [ ! -f "./gradlew" ]; then
  echo "Gradle wrapper not found, creating it..."
  gradle wrapper --gradle-version 8.3
fi
chmod +x ./gradlew

# Clean Gradle caches to avoid cross-build issues
rm -rf ~/.gradle/caches/
rm -rf .gradle/

echo "Starting REST services with spring in background..."
./gradlew bootrun &

cd ../CA2-part1/gradle_basic_demo
echo "Switched to CA2/CA2-part1/gradle_basic_demo - Chat application"

# Ensure gradlew exists and is executable
if [ ! -f "./gradlew" ]; then
  echo "Gradle wrapper not found, creating it..."
  gradle wrapper --gradle-version 8.3
fi
chmod +x ./gradlew

# Clean Gradle caches to avoid cross-build issues
rm -rf ~/.gradle/caches/
rm -rf .gradle/

echo "Starting Chat Server in background..."
./gradlew runServer &

echo "==========================================================="
echo "
                      __..._   _...__
                  _..-       Y       -.._
                  \  SwITch  |   CA3     /
                  \\  DEVOPS  |  Part 1  //
                  \\\         |         ///
                   \\\ _..---.|.---.._ ///
                    \\ _..---.Y.---.._ //

"

echo "All tasks started successfully!"
echo "==========================================================="
echo "Use port 8080 to access Building REST services with spring."
echo "==========================================================="
echo "Use port 59001 to access Chat server."
EOF

# Make provisioning scripts executable
chmod +x "$PROVISION_SCRIPT_1" "$PROVISION_SCRIPT_2"

# Create and run the VM
echo "Creating macOS VM..."
lume create "$VM_NAME"

echo "Starting macOS VM..."
lume run "$VM_NAME" &

# Wait for the VM to boot
sleep 30

# Get the VM's IP address
VM_IP=$(lume ssh "$VM_NAME" "ifconfig | grep 'inet ' | grep -v 127.0.0.1 | awk '{print \$2}'")

# Copy provisioning scripts to the VM
echo "Copying provisioning scripts to the VM..."
scp "$PROVISION_SCRIPT_1" "$VM_NAME:/tmp/provisioning.sh"
scp "$PROVISION_SCRIPT_2" "$VM_NAME:/tmp/cloneRun.sh"

# Run provisioning scripts in the VM
echo "Running provisioning scripts in the VM..."
lume ssh "$VM_NAME" "chmod +x /tmp/provisioning.sh && /tmp/provisioning.sh"
lume ssh "$VM_NAME" "chmod +x /tmp/cloneRun.sh && TOKEN=$TOKEN /tmp/cloneRun.sh &"

# Set up SSH tunneling for port forwarding
echo "Setting up port forwarding..."
for port in "${PORTS[@]}"; do
    echo "Forwarding port $port..."
    ssh -f -N -L "$port":localhost:"$port" "$VM_NAME" &
done

# Clean up local provisioning scripts
rm "$PROVISION_SCRIPT_1" "$PROVISION_SCRIPT_2"

echo "Setup complete!"
echo "You can now access the forwarded ports on your host machine."
