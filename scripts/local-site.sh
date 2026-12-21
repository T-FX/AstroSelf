#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
bun_run() {
  ASTRO_LOCAL=1 npm exec --yes --package=bun@1.5.0 -- bun "$@"
}
case "${1:-}" in
  dev)
    bun_run run dev --host 127.0.0.1
    ;;
  build)
    bun_run run build
    ;;
  preview)
    bun_run run build
    bun_run run preview --host 127.0.0.1
    ;;
  publish)
    test "$(git branch --show-current)" = dev || { echo "Run on dev." >&2; exit 1; }
    test -z "$(git status --porcelain)" || { echo "Commit all changes first." >&2; exit 1; }
    git fetch origin main
    git merge-base --is-ancestor FETCH_HEAD HEAD || { echo "Remote main has diverged. Reconcile branches first." >&2; exit 1; }
    bun_run run build
    test -z "$(git status --porcelain)" || { echo "Build changed tracked files. Review first." >&2; exit 1; }
    git push origin HEAD:refs/heads/main
    ;;
  *)
    echo "Usage: bash scripts/local-site.sh {dev|build|preview|publish}" >&2
    exit 2
    ;;
esac
