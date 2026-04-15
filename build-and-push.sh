#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
APP_ENV_FILE="${ROOT_DIR}/.env"

if [[ ! -f "${APP_ENV_FILE}" ]]; then
  echo "Missing ${APP_ENV_FILE}."
  exit 1
fi

set -a
source "${APP_ENV_FILE}"
set +a

IMAGE_REF_ARG="${1:-}"

if [[ -n "${IMAGE_REF_ARG}" ]]; then
  BUILD_IMAGE_REF="${IMAGE_REF_ARG}"
elif [[ -n "${IMAGE_REF:-}" ]]; then
  BUILD_IMAGE_REF="${IMAGE_REF}"
elif [[ -n "${REGISTRY_HOST:-}" && -n "${IMAGE_NAME:-}" && -n "${IMAGE_TAG:-}" ]]; then
  BUILD_IMAGE_REF="${REGISTRY_HOST}/${IMAGE_NAME}:${IMAGE_TAG}"
else
  echo "Set IMAGE_REF in .env, or pass the full image reference as the first argument."
  exit 1
fi

docker build \
  --build-arg NEXT_PUBLIC_SUPABASE_URL="${NEXT_PUBLIC_SUPABASE_URL:-}" \
  --build-arg NEXT_PUBLIC_SUPABASE_ANON_KEY="${NEXT_PUBLIC_SUPABASE_ANON_KEY:-}" \
  -t "${BUILD_IMAGE_REF}" \
  "${ROOT_DIR}"

docker push "${BUILD_IMAGE_REF}"

echo "Pushed ${BUILD_IMAGE_REF}"
