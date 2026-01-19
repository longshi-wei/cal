#!/bin/sh
set -x

# Replace the statically built BUILT_NEXT_PUBLIC_WEBAPP_URL with run-time NEXT_PUBLIC_WEBAPP_URL
# NOTE: if these values are the same, this will be skipped.
scripts/replace-placeholder.sh "$BUILT_NEXT_PUBLIC_WEBAPP_URL" "$NEXT_PUBLIC_WEBAPP_URL"

scripts/wait-for-it.sh ${DATABASE_HOST:-database}:${DATABASE_PORT:-5432} -- echo "database is up"
npx prisma migrate deploy --schema /calcom/packages/prisma/schema.prisma || echo "Prisma migrate failed, continuing..."
npx ts-node --transpile-only /calcom/packages/prisma/seed-app-store.ts || echo "Seed app store failed, continuing..."
# Use npx next start instead of yarn start to avoid yarn plugin issues
cd /calcom/apps/web && npx next start -p 3055
