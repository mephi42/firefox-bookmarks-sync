#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"
. lib.sh

shfmt -w "${SH_FILES[@]}"

black "${PY_FILES[@]}"

for J in "${JSON_FILES[@]}"; do
	jq . "$J" | sponge "$J"
done
