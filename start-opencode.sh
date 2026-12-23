#!/usr/bin/env bash
set -euo pipefail

if [[ -z "${OMNI_API_KEY:-}" ]]; then
  printf '%s\n' 'Set and export OMNI_API_KEY before running start-opencode.sh.' >&2
  exit 1
fi

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
opencode service stop
exec opencode pair --remote
