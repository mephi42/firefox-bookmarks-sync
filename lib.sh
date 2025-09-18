# shellcheck shell=bash
# shellcheck disable=SC2034
mapfile -d '' -t SH_FILES < <(git ls-files -z '*.sh')
mapfile -d '' -t PY_FILES < <(git ls-files -z '*.py')
mapfile -d '' -t JSON_FILES < <(git ls-files -z '*.json')
mapfile -d '' -t JS_FILES < <(git ls-files -z '*.js')
