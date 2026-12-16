#!/usr/bin/env bash
# deploy.sh: Builds Docker image, replaces old container, and runs healthcheck.sh.
PROJECT_DIR="/home/ubuntu/linux-fundamentals-project-70182547"
IMAGE_TAG="${1:-mysite:1.0}"
CONTAINER_NAME="portfolio-web"

if [ ! -f "$PROJECT_DIR/Dockerfile" ]; then
    echo "Error: Dockerfile not found in $PROJECT_DIR" >&2
    exit 1
fi

cd "$PROJECT_DIR" || exit 1

if ! docker build -t "$IMAGE_TAG" .; then
    echo "Error: Docker build failed." >&2
    exit 2
fi

docker stop "$CONTAINER_NAME" >/dev/null 2>&1 || true
docker rm "$CONTAINER_NAME" >/dev/null 2>&1 || true

if ! docker run -d --name "$CONTAINER_NAME" --restart unless-stopped -p 80:80 "$IMAGE_TAG"; then
    echo "Error: Failed to start container." >&2
    exit 3
fi

sleep 2
"$PROJECT_DIR/scripts/healthcheck.sh"
exit $?
