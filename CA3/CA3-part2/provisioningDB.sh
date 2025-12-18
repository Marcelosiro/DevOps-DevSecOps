# provisioning
sudo apt-get update
sudo apt-get install -y openjdk-17-jre wget
echo "Database provisioning complete!"


# ensure Vagrant synced folder ownership

sudo mkdir -p /shared
sudo chown -R vagrant:vagrant /shared
chmod 755 /shared

# Download H2 JAR to home folder
wget -q https://repo1.maven.org/maven2/com/h2database/h2/2.2.224/h2-2.2.224.jar -O /home/vagrant/h2-2.2.224.jar

# Start H2 TCP + Web console from home folder

nohup java -cp /home/vagrant/h2-2.2.224.jar org.h2.tools.Server \
  -tcp -tcpAllowOthers -tcpPort 9092 -baseDir /shared > /home/vagrant/h2.log 2>&1 &

echo "H2 Server is up and running on port 9092!"

