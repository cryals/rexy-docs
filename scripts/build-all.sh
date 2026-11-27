#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_ROOT"

rm -rf public
mkdir -p public

echo "Building User Portal -> public/users"
mkdocs build --strict --config-file user-portal/mkdocs.yml --site-dir ../public/users

echo "Building Developer Portal -> public/developers"
mkdocs build --strict --config-file dev-portal/mkdocs.yml --site-dir ../public/developers

cp landing/index.html public/index.html
touch public/.nojekyll

echo "Dual-portal build complete in $REPO_ROOT/public"
