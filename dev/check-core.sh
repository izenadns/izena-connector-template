#!/usr/bin/env bash
set -euo pipefail

if (( $# == 0 )); then
  echo "Usage: $0 CONNECTOR_DIR [CONNECTOR_DIR ...]" >&2
  exit 2
fi

template=$(cd "$(dirname "$0")/.." && pwd)
go_version=$(grep '^go ' "$template/go.mod")
status=0
for connector in "$@"; do
  for path in .editorconfig .gitattributes .github/workflows .gitignore .golangci.yml \
              Makefile goreleaser.yaml osv-scanner.toml release-please-config.json; do
    diff -qr "$template/$path" "$connector/$path" || status=1
  done
  if ! grep -Fxq "$go_version" "$connector/go.mod"; then
    echo "$connector/go.mod must declare $go_version" >&2
    status=1
  fi
done
exit "$status"
