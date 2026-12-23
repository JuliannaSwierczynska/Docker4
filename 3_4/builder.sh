#!/bin/sh
set -e

if [ "$#" -ne 2 ]; then
  echo "Usage: ./builder.sh <github-repo> <docker-image>"
  exit 1
fi

GITHUB_REPO="$1"
DOCKER_IMAGE="$2"
TMP_DIR="$(mktemp -d)"

cleanup() {
  rm -rf "$TMP_DIR"
}
trap cleanup EXIT

if [ -n "${DOCKER_USER:-}" ] && [ -n "${DOCKER_PWD:-}" ]; then
  echo "$DOCKER_PWD" | docker login -u "$DOCKER_USER" --password-stdin
fi

git clone "https://github.com/${GITHUB_REPO}.git" "$TMP_DIR/repo"
docker build -t "$DOCKER_IMAGE" "$TMP_DIR/repo"
docker push "$DOCKER_IMAGE"
