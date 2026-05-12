#!/bin/sh
set -e
echo "[startup] Pushing DB schema..."
pnpm --filter @workspace/db run push
echo "[startup] Starting API server..."
exec node --import tsx/esm artifacts/api-server/src/index.ts
