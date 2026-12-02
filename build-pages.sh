#!/bin/sh
set -eu

corepack pnpm@11.25.0 --dir cwd-admin install --frozen-lockfile
corepack pnpm@11.25.0 --dir cwd-api install --frozen-lockfile
VITE_API_BASE_URL=https://cwd.baka.li corepack pnpm@11.25.0 --dir cwd-admin run build
corepack pnpm@11.25.0 --dir cwd-api exec wrangler deploy --config wrangler.pages-build.json --dry-run --minify --outdir ../pages-worker
cp pages-worker/pages-entry.js cwd-admin/dist/_worker.js
printf '%s\n' '{"version":1,"include":["/","/api/*","/admin/*"],"exclude":[]}' > cwd-admin/dist/_routes.json
