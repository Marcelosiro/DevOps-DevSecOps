#!/bin/bash
set -e

# Install dependencies
apt-get update -y
apt-get install -y openjdk-17-jdk wget net-tools curl

# Ensure shared dir and payrolldb.mv.db exists
mkdir -p /shared
if [ ! /shared/payroll.mv.db ]; then
  touch payrolldb.mv.db
fi

# H2 configuration
H2_VERSION="2.2.224"
H2_JAR="/opt/h2-${H2_VERSION}.jar"

if [ ! -f "$H2_JAR" ]; then
  wget -q "https://repo1.maven.org/maven2/com/h2database/h2/${H2_VERSION}/h2-${H2_VERSION}.jar" -O "$H2_JAR"
  chown root:root "$H2_JAR"
fi

echo "Starting H2 TCP server + Web Console..."

# Start H2 in server mode (TCP + Web), baseDir=/shared
nohup java -cp "$H2_JAR" org.h2.tools.Server \
  -tcp -tcpAllowOthers -tcpPort 9092 -ifNotExists \
  -web -webAllowOthers -webPort 8082 \
  -baseDir /shared \
  > /shared/h2.log 2>&1 &

# Wait for H2 TCP port
MAX_RETRIES=60
COUNT=0
until nc -z localhost 9092; do
  COUNT=$((COUNT+1))
  if [ "$COUNT" -ge "$MAX_RETRIES" ]; then
    echo "ERROR: H2 failed to start after $MAX_RETRIES retries. Check /shared/h2.log"
    exit 1
  fi
  echo "Waiting for H2 to start... $COUNT/$MAX_RETRIES"
  sleep 2
done

#Success messages
echo "H2 TCP server is UP on port 9092"
echo "H2 Web console available at http://localhost:8082"
echo "Database files will be in /shared (e.g. /shared/payrolldb.mv.db)"
