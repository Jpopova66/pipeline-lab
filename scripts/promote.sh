#!/usr/bin/env bash
set -euo pipefail
VERSION="${1:?Usage: promote.sh VERSION}"
JCR="${JCR:-localhost:18081}"
: "${ART_USER:?Set ART_USER}"
: "${ART_PASSWORD:?Set ART_PASSWORD}"
IMAGE="$JCR/docker/jpopova66/pipeline-lab:$VERSION"
STAGING="$JCR/docker-staging-local/pipeline-lab:$VERSION"
docker pull "$IMAGE"
docker tag "$IMAGE" "$STAGING"
docker push "$STAGING"
jf rt docker-promote pipeline-lab docker-staging-local docker-release-local \
  --source-tag="$VERSION" --target-tag="$VERSION" --copy=true \
  --url="http://$JCR/artifactory" --user="$ART_USER" --password="$ART_PASSWORD"
jf rt search 'docker-release-local/pipeline-lab/**' \
  --url="http://$JCR/artifactory" --user="$ART_USER" --password="$ART_PASSWORD"
