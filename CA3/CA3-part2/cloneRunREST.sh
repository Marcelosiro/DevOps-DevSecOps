#Validate Token
if [ -z "$TOKEN" ]; then
  echo "ERROR: TOKEN environment variable is not set"
  exit 1
fi

# Repo URL
REPO="https://x-access-token:${TOKEN}@github.com/devops2526-1251995-1252009/devops2526-1251995-1252009.git"
REPO_DIR="devops2526-1251995-1252009"

echo "=== Checking repo ==="

# Clone or pull repository
if [ -d "$REPO_DIR/.git" ]; then
  echo "Repo exists, pulling latest changes..."
  cd "$REPO_DIR"
  git pull
else
  echo "Repo not found, cloning..."
  git clone "$REPO"
  cd "$REPO_DIR"
fi

echo "Repo located at $(pwd)"

cd CA2/CA2-part2
echo "switched to /CA2/CA2-part2"
git switch CA3-part2


# Create DB wait + app start script
cat <<'EOF' > /usr/local/bin/start-personnel-app.sh
#!/bin/bash
set -e

DB_HOST=192.168.56.10
DB_PORT=9092
MAX_RETRIES=300
COUNT=0

echo "Waiting for database at $DB_HOST:$DB_PORT..."

while ! nc -z "$DB_HOST" "$DB_PORT"; do
  COUNT=$((COUNT + 1))
  if [ "$COUNT" -ge "$MAX_RETRIES" ]; then
    echo "Database not available after $MAX_RETRIES attempts"
    exit 1
  fi
  echo "Database is not ready yet... retry $COUNT/$MAX_RETRIES"
  sleep 5
done

echo "Database is UP — starting Spring Boot"
exec ./gradlew bootRun
EOF

chmod +x /usr/local/bin/start-personnel-app.sh


# systemd service
cat <<EOF > /etc/systemd/system/personnel-app.service
[Unit]
Description=Personnel Spring Boot Application
After=network.target
Requires=network.target

[Service]
WorkingDirectory=$REPO_DIR/CA2/CA2-part2
ExecStart=/usr/local/bin/start-personnel-app.sh
Restart=always
User=root

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable personnel-app
systemctl start personnel-app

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
echo "Use port 8080 to access Building REST services with spring."
