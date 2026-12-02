#!/bin/sh
set -eu

corepack pnpm@11.25.0 --dir cwd-admin install --frozen-lockfile --ignore-scripts
corepack pnpm@11.25.0 --dir cwd-api install --frozen-lockfile --ignore-scripts
VITE_API_BASE_URL=https://cwd.baka.li corepack pnpm@11.25.0 --dir cwd-admin run build
