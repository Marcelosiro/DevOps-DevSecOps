#!/bin/bash
set -e

# Provisioning
apt-get update
apt-get install -y git openjdk-17-jdk
echo "App provisioning complete!"

# Validate TOKEN
if [ -z "$TOKEN" ]; then
  echo "ERROR: TOKEN environment variable is not set"
  exit 1
fi

# Repo configuration
REPO="https://x-access-token:${TOKEN}@github.com/devops2526-1251995-1252009/devops2526-1251995-1252009.git"
REPO_DIR="/home/vagrant/devops2526-1251995-1252009"

echo "=== Checking repo ==="

# Clone or update repository
if [ -d "$REPO_DIR/.git" ]; then
  echo "Repo exists, pulling latest changes..."
  cd "$REPO_DIR"
  git pull
else
  echo "Repo not found, cloning..."
  git clone "$REPO" "$REPO_DIR"
fi

# Ensure correct ownership
#chown -R vagrant:vagrant "$REPO_DIR"
cd "$REPO_DIR/CA2/CA2-part2"
git switch CA3-part2

# Stop any existing Gradle processes
sudo pkill -f "bootRun" || true

# Wait for database
DB_HOST=192.168.56.10
DB_PORT=9092
MAX_RETRIES=300
COUNT=0

echo "Waiting for database at $DB_HOST:$DB_PORT ..."

while ! nc -z "$DB_HOST" "$DB_PORT"; do
  COUNT=$((COUNT + 1))
  if [ "$COUNT" -ge "$MAX_RETRIES" ]; then
    echo "ERROR: Database did not become available after $MAX_RETRIES attempts"
    exit 1
  fi
  echo "Database not ready yet... retry $COUNT/$MAX_RETRIES"
  sleep 5
done

echo "Database is UP!"

# Start Spring Boot app
echo "Starting REST services with Spring Boot in the background..."
nohup ./gradlew bootrun --quiet \
  > spring.log 2>&1 &

# Verify Spring Boot app is running
APP_URL="http://localhost:8080/employees"
MAX_RETRIES=120
COUNT=0

echo "Waiting for Spring Boot app to be reachable..."

until curl -sf "$APP_URL" > /dev/null; do
  COUNT=$((COUNT+1))
  if [ "$COUNT" -ge "$MAX_RETRIES" ]; then
    echo "ERROR: Spring Boot app did not start"
    exit 1
  fi
  echo "App not ready yet... $COUNT/$MAX_RETRIES"
  sleep 5
done

echo "Spring Boot app is UP!"

echo "==========================================================="
echo "
                      __..._   _...__
                  _..-       Y       -.._
                  \  SwITch  |   CA3     /
                  \\  DEVOPS  |  Part 2  //
                  \\\         |         ///
                   \\\ _..---.|.---.._ ///
                    \\ _..---.Y.---.._ //
"
echo "All tasks started successfully!"
echo "==========================================================="
echo "Use port 8080 to access REST services."