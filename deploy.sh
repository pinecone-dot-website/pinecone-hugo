#!/usr/bin/env bash
#
# Deploy rack.and.pinecone.website
#
#   ./deploy.sh            build and deploy
#   ./deploy.sh --dry-run  build, then show what WOULD change (no upload)
#
set -euo pipefail

REMOTE="eric@68.183.63.41:/var/www/rack.and.pinecone.website/"
DRY_RUN=""

if [[ "${1:-}" == "--dry-run" || "${1:-}" == "-n" ]]; then
  DRY_RUN="--dry-run"
fi

# Always run from the repo root (where this script lives).
cd "$(dirname "$0")"

echo "==> Building (hugo --minify)"
hugo --minify

# Hugo never emits .bak files; if one is lurking in public/ it's a stray
# backup that must not be published. Sweep them before upload.
echo "==> Removing stray backup files from public/"
find public -name '*.bak' -type f -print -delete || true

if [[ -n "$DRY_RUN" ]]; then
  echo "==> DRY RUN — previewing changes (nothing will be uploaded)"
else
  echo "==> Deploying (rsync)"
fi

rsync -avz --delete $DRY_RUN public/ "$REMOTE"

echo "==> Done${DRY_RUN:+ (dry run)}"
