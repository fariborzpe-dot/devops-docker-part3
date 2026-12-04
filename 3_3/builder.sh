#!/bin/sh
# Exercise 3.3: clone a GitHub repo, build its root Dockerfile, push the image to Docker Hub.
# Usage: ./builder.sh <github-user/repo> <dockerhub-user/repo>
# Example: ./builder.sh mluukkai/express_app mluukkai/testing
# Assumes you are already logged in to Docker Hub (docker login).

if [ "$#" -ne 2 ]; then
  echo "Usage: ./builder.sh <github-repo> <docker-image>"
  exit 1
fi

GITHUB_REPO="$1"
DOCKER_IMAGE="$2"
# Work in a fresh temporary folder so earlier runs do not get in the way.
WORKDIR=$(mktemp -d)

set -e
git clone "https://github.com/$GITHUB_REPO" "$WORKDIR/repo"
cd "$WORKDIR/repo"
docker build -t "$DOCKER_IMAGE" .
docker push "$DOCKER_IMAGE"
echo "Pushed $DOCKER_IMAGE"
