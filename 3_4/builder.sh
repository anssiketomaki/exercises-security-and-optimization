#!/bin/sh
set -e

if [ "$#" -ne 2 ]; then
  echo "Usage: ./builder.sh <github-repo> <docker-image>"
  exit 1
fi

if [ -z "$DOCKER_USER" ] || [ -z "$DOCKER_PWD" ]; then
  echo "Missing DOCKER_USER or DOCKER_PWD environment variable!"
  exit 1
fi

cleanup() {
	rm -rf "$TEMP_DIR"
}

TEMP_DIR=$(mktemp -d)
trap cleanup EXIT

echo "=> logging in $DOCKER_USER.."
printf '%s\n' "$DOCKER_PWD" | docker login --username "$DOCKER_USER" --password-stdin

echo "=> getting.."
git clone "https://github.com/$1" "$TEMP_DIR"
cd "$TEMP_DIR"

echo "=> building.."
docker build -t "$2" .

echo "=> Pushing.."
docker push "$2"

echo
exit 0
