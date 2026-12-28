#!/bin/bash
# Publish artificialigknorance.com to Cloudflare.
#
#   bash scripts/publish.sh          publish what is on main
#   bash scripts/publish.sh --test   publish from any branch (only before switch day)
#
# Pushing to GitHub no longer publishes the site. This does. It only publishes
# saved work that is already pushed, builds it, uploads it, then checks that the
# real address is serving exactly what was built.
set -euo pipefail
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
cd "$(dirname "$0")/.."
SITE="${SITE:-https://artificialigknorance.com}"

if [ "${1:-}" = "--test" ]; then
  SITE="https://artificialigknorance-website.snapledger-ai.workers.dev"
else
  [ "$(git rev-parse --abbrev-ref HEAD)" = "main" ] || { echo "STOP: not on main." >&2; exit 1; }
  [ -z "$(git status --porcelain)" ] || { echo "STOP: there is unsaved work in this folder. Commit it or move it first." >&2; exit 1; }
  git fetch -q origin main
  [ "$(git rev-parse HEAD)" = "$(git rev-parse origin/main)" ] || { echo "STOP: this folder and GitHub differ. Pull or push first." >&2; exit 1; }
fi

[ -d node_modules ] || npm ci --no-audit --no-fund
npm run build
node scripts/cloudflare-redirects.mjs

CLOUDFLARE_API_TOKEN="$(tr -d '\n' < "$HOME/.cloudflare/counterweight_workers_token")" \
  WRANGLER_SEND_METRICS=false wrangler deploy

WANT="$(shasum -a 256 dist/index.html | cut -d' ' -f1)"
for _ in 1 2 3 4 5 6 7 8 9 10; do
  GOT="$(curl -s --max-time 15 "$SITE/" | shasum -a 256 | cut -d' ' -f1)"
  [ "$WANT" = "$GOT" ] && { echo "PUBLISHED: $SITE is serving this version."; exit 0; }
  sleep 3
done
echo "NOT CONFIRMED: uploaded, but $SITE is not serving this version yet. Check it by hand." >&2
exit 1
