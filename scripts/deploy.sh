#!/usr/bin/env bash
set -euo pipefail
VERSION="${1:?Usage: deploy.sh VERSION}"
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
export APP_TAG="$VERSION"
docker compose -p hse-pipeline-release -f "$ROOT/docker-compose.deploy.yml" pull
docker compose -p hse-pipeline-release -f "$ROOT/docker-compose.deploy.yml" up -d
curl --fail --silent --show-error --retry 12 --retry-delay 1 --retry-connrefused --retry-all-errors \
  http://localhost:8080/health
ACTUAL="$(curl --fail --silent --show-error http://localhost:8080/ | python3 -c 'import json,sys; print(json.load(sys.stdin)["version"])')"
[[ "$ACTUAL" == "$VERSION" ]] || { echo "Expected $VERSION, got $ACTUAL" >&2; exit 1; }
docker compose -p hse-pipeline-release -f "$ROOT/docker-compose.deploy.yml" ps
