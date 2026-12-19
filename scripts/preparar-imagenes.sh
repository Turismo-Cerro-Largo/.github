#!/usr/bin/env bash
set -euo pipefail

for repo in frontend backend; do
  sha=$FRONTEND_SHA
  if [[ "$repo" == backend ]]; then sha=$BACKEND_SHA; fi
  [[ "$sha" =~ ^[0-9a-f]{40}$ ]] || { echo "Falta el SHA completo de $repo."; exit 1; }

  imagen="ghcr.io/turismo-cerro-largo/$repo:$sha"
  if docker image inspect "$imagen" > /dev/null 2>&1 || docker pull "$imagen"; then
    continue
  fi

  fuentes=".fuentes/$repo"
  mkdir -p "$fuentes"
  git -C "$fuentes" init --quiet
  git -C "$fuentes" fetch --depth 1 "https://github.com/Turismo-Cerro-Largo/$repo.git" "$sha"
  git -C "$fuentes" checkout --detach FETCH_HEAD
  test "$(git -C "$fuentes" rev-parse HEAD)" = "$sha"
  docker build --provenance=false --tag "$imagen" "$fuentes"
done
