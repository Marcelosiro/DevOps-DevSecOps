# provisioning
sudo apt-get update
sudo apt-get install -y openjdk-17-jre wget
echo "Database provisioning complete!"

# Create H2 user (idempotent)
useradd -m h2 || true

# Download H2 JAR to home folder
cd /opt
wget -q https://repo1.maven.org/maven2/com/h2database/h2/2.2.224/h2-2.2.224.jar
chown h2:h2 h2-2.2.224.jar

# Persistent DB directory
mkdir -p /var/lib/h2
chown -R h2:h2 /var/lib/h2

# Systemd service
cat <<EOF > /etc/systemd/system/h2.service
[Unit]
Description=H2 Database Server
After=network.target

[Service]
Type=simple
User=h2
ExecStart=/usr/bin/java -jar /opt/h2-2.2.224.jar \
  -tcp \
  -tcpAllowOthers \
  -tcpPort 9092 \
  -web \
  -webAllowOthers \
  -webPort 8082 \
  -baseDir /var/lib/h2
Restart=always

[Install]
WantedBy=multi-user.target
EOF
systemctl daemon-reload
systemctl enable h2
systemctl start h2
echo "H2 Server is up and running on port 9092!"

