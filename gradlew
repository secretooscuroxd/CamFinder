#!/usr/bin/env bash
set -euo pipefail
GRADLE_VERSION="8.11.1"
CACHE_DIR="${HOME}/.gradle/camfinder-bootstrap"
DIST_DIR="${CACHE_DIR}/gradle-${GRADLE_VERSION}"
ZIP_FILE="${CACHE_DIR}/gradle-${GRADLE_VERSION}-bin.zip"
mkdir -p "${CACHE_DIR}"
if [ ! -x "${DIST_DIR}/bin/gradle" ]; then
  if [ ! -f "${ZIP_FILE}" ]; then
    curl -fL "https://services.gradle.org/distributions/gradle-${GRADLE_VERSION}-bin.zip" -o "${ZIP_FILE}"
  fi
  unzip -q -o "${ZIP_FILE}" -d "${CACHE_DIR}"
fi
exec "${DIST_DIR}/bin/gradle" "$@"
