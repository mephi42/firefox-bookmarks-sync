#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
	echo "Usage: $0 <path-to-markdown-file>" >&2
	exit 1
fi
MD_FILE_PATH="$1"

BASEDIR="$(cd "$(dirname "$0")" && pwd)"
APP_PATH="${BASEDIR}/bookmarks_sync.py"
TARGET_DIR="${HOME}/.mozilla/native-messaging-hosts"
HOST_NAME="bookmarks_sync.mephi42"

mkdir -p "${TARGET_DIR}"

cat >"${TARGET_DIR}/${HOST_NAME}.json" <<EOF
{
  "name": "${HOST_NAME}",
  "description": "Bookmarks Sync App",
  "path": "${APP_PATH}",
  "type": "stdio",
  "allowed_extensions": [
    "@bookmarks-sync.mephi42"
  ]
}
EOF

cat >"${HOME}/.config/${HOST_NAME}.json" <<EOF
{
  "output_file": "${MD_FILE_PATH}"
}
EOF
