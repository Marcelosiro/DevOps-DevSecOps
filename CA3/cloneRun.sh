#Validate Token
if [ -z "$TOKEN" ]; then
  echo "ERROR: TOKEN environment variable is not set"
  echo "Please set a TOKEN environment variable with your GitHub Tolken"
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

#./gradlew build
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
