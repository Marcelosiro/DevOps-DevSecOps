#Repo clone
git clone "https://x-access-token:$TOKEN@github.com/devops2526-1251995-1252009/devops2526-1251995-1252009.git"

#If repo does not exist, clone it, if it does, pull
#if [ -d "devops2526-1251995-1252009" ]; then
#  cd devops2526-1251995-1252009
#  git pull
#else
#  git clone $REPO
#  cd devops2526-1251995-1252009
#fi

cd /home/vagrant/devops2526-1251995-1252009/CA2/CA2-part2
echo "switched to /CA2/CA2-part2"
git switch CA3-part1

# Ensure gradlew exists and is executable
if [ ! -f "./gradlew" ]; then
  echo "Gradle wrapper not found, creating it..."
  gradle wrapper --gradle-version 8.3
fi
chmod +x ./gradlew

# Clean Gradle caches to avoid cross-build issues
rm -rf ~/.gradle/caches/
rm -rf .gradle/

#./gradlew build
./gradlew bootrun &

cd /home/vagrant/devops2526-1251995-1252009/CA2/CA2-part1/gradle_basic_demo
echo "switched to CA2/CA2-part1/gradle_basic_demo"
# Ensure gradlew exists and is executable
if [ ! -f "./gradlew" ]; then
  echo "Gradle wrapper not found, creating it..."
  gradle wrapper --gradle-version 8.3
fi
chmod +x ./gradlew

# Clean Gradle caches to avoid cross-build issues
rm -rf ~/.gradle/caches/
rm -rf .gradle/

./gradlew runServer &
