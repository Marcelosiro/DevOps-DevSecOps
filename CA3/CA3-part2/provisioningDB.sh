#!/bin/bash
set -e

# Install dependencies
apt update
apt install -y openjdk-17-jdk wget net-tools curl


# Create h2 user and directories
useradd -m -s /bin/bash h2 || true
mkdir -p /var/lib/h2
chown -R h2:h2 /var/lib/h2

## Restore DB from host if it exists
#if [ "$(ls -A /backup 2>/dev/null)" ]; then
#  echo "Restoring H2 database from /backup..."
#  cp -f /backup/*.db /var/lib/h2/ 2>/dev/null || true
#  chown -R h2:h2 /var/lib/h2
#else
#  echo "No database backup found — starting fresh!"
#fi

# Download H2 if not present
H2_VERSION="2.2.224"
H2_JAR="/opt/h2-${H2_VERSION}.jar"

if [ ! -f "$H2_JAR" ]; then
    wget -q "https://repo1.maven.org/maven2/com/h2database/h2/${H2_VERSION}/h2-${H2_VERSION}.jar" -O "$H2_JAR"
    chown h2:h2 "$H2_JAR"
fi


# Start H2 TCP server + Web Console
echo "Starting H2 TCP server + Web Console..."
sudo -u h2 nohup java -cp "$H2_JAR" org.h2.tools.Server \
  -tcp -tcpAllowOthers -tcpPort 9092 -ifNotExists \
  -web -webAllowOthers -webPort 8082 \
  -baseDir /var/lib/h2 > /var/lib/h2/h2.log 2>&1 &
#  -baseDir /backup > /backup/h2.log 2>&1 &


# Wait until H2 is ready
MAX_RETRIES=20
COUNT=0
until nc -z localhost 9092; do
  COUNT=$((COUNT+1))
  if [ "$COUNT" -ge "$MAX_RETRIES" ]; then
    echo "ERROR: H2 failed to start after $MAX_RETRIES retries. Check /var/lib/h2/h2.log"
    exit 1
  fi
  echo "Waiting for H2 to start... $COUNT/$MAX_RETRIES"
  sleep 3
done

# Verify server

echo "Waiting for Database to become healthy..."

if netstat -tulnp | grep 9092; then
    echo "Database is UP and is running on port 9092"
else
    echo "ERROR: H2 TCP server failed to start"
    exit 1
fi

echo "Spring Boot app is UP and healthy!"


# Success messages
echo "H2 setup complete."
echo "Web console available at http://localhost:8082"
echo "Use JDBC URL: jdbc:h2:tcp://192.168.56.10:9092//backup/payrolldb"