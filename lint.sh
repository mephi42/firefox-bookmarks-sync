#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"
. lib.sh

shellcheck "${SH_FILES[@]}"
shfmt -d "${SH_FILES[@]}"

isort --check-only --diff "${PY_FILES[@]}"
black --check --diff "${PY_FILES[@]}"
pylint "${PY_FILES[@]}"

for J in "${JSON_FILES[@]}"; do
	diff -u "$J" <(jq . "$J")
done

eslint \
	--no-eslintrc \
	--env=browser \
	--parser-options='{"ecmaVersion":"latest"}' \
	--max-warnings=0 \
	"${JS_FILES[@]}"
