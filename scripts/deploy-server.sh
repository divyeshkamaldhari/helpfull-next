#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"
APP_ENV_FILE="${ROOT_DIR}/.env"
COMPOSE_FILE="${ROOT_DIR}/docker-compose.server.yml"

if [[ ! -f "${APP_ENV_FILE}" ]]; then
  echo "Missing ${APP_ENV_FILE}. Create it with the application environment variables."
  exit 1
fi

set -a
source "${APP_ENV_FILE}"
set +a

if [[ -n "${IMAGE_REF:-}" ]]; then
  DEPLOY_IMAGE_REF="${IMAGE_REF}"
elif [[ -n "${REGISTRY_HOST:-}" && -n "${IMAGE_NAME:-}" && -n "${IMAGE_TAG:-}" ]]; then
  DEPLOY_IMAGE_REF="${REGISTRY_HOST}/${IMAGE_NAME}:${IMAGE_TAG}"
else
  echo "Set IMAGE_REF, or set REGISTRY_HOST, IMAGE_NAME, and IMAGE_TAG in ${APP_ENV_FILE}."
  exit 1
fi

IMAGE_REF="${DEPLOY_IMAGE_REF}" docker compose -f "${COMPOSE_FILE}" up -d --pull always --force-recreate

echo "Deployed ${DEPLOY_IMAGE_REF}"
