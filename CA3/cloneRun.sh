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

cd CA2/CA2-part2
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
echo "Starting REST services with spring in the background..."
./gradlew bootrun &

cd ../CA2-part1/gradle_basic_demo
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

echo "Starting Chat Server in the background..."
./gradlew runServer &

echo "All tasks started successfully!"
echo "Use port 8080 to access Building REST services with spring."
echo "Use port 59001 to access Chat server."
