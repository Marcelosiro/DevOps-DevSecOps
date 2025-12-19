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
git switch CA3-part2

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
echo "Starting REST services with spring in the background..."
./gradlew bootrun &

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
