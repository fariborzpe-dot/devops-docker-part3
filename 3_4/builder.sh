#!/bin/sh
# Exercise 3.4: the 3.3 script, made to run inside a container.
# Docker Hub credentials come from the environment variables DOCKER_USER and DOCKER_PWD.

if [ "$#" -ne 2 ]; then
  echo "Usage: builder <github-repo> <docker-image>"
  exit 1
fi

GITHUB_REPO="$1"
DOCKER_IMAGE="$2"
WORKDIR=$(mktemp -d)

set -e
git clone "https://github.com/$GITHUB_REPO" "$WORKDIR/repo"
cd "$WORKDIR/repo"
docker build -t "$DOCKER_IMAGE" .
# --password-stdin keeps the password out of the process list and shell history.
echo "$DOCKER_PWD" | docker login -u "$DOCKER_USER" --password-stdin
docker push "$DOCKER_IMAGE"
echo "Pushed $DOCKER_IMAGE"
