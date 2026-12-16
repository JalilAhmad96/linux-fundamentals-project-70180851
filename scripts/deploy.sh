#!/bin/bash
# Build and deploy the portfolio website.

set -e

BASE="$(cd "$(dirname "$0")/.." && pwd)"
IMAGE="jalil-portfolio:1.0"
NAME="jalil-portfolio"

cd "$BASE"

if [ ! -f Dockerfile ] || [ ! -f site/index.html ]; then
    echo "Required website files missing" >&2
    exit 1
fi

docker build -t "$IMAGE" . || {
    echo "Image build failed" >&2
    exit 1
}

if docker container inspect "$NAME" >/dev/null 2>&1; then
    docker stop "$NAME"
    docker rm "$NAME"
fi

docker run -d --name "$NAME" \
    --restart unless-stopped \
    -p 80:80 "$IMAGE" || {
    echo "Container startup failed" >&2
    exit 1
}

sleep 5
"$BASE/scripts/healthcheck.sh" || exit 1

echo "Deployment successful"
exit 0
