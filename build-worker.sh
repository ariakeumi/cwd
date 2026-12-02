#!/bin/sh
set -eu

npm ci --prefix cwd-admin --ignore-scripts --legacy-peer-deps --no-audit --no-fund
npm ci --prefix cwd-api --ignore-scripts --legacy-peer-deps --no-audit --no-fund
VITE_API_BASE_URL=https://cwd.baka.li npm --prefix cwd-admin run build
