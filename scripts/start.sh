#!/bin/sh
set -x

# Replace the statically built BUILT_NEXT_PUBLIC_WEBAPP_URL with run-time NEXT_PUBLIC_WEBAPP_URL
scripts/replace-placeholder.sh "$BUILT_NEXT_PUBLIC_WEBAPP_URL" "$NEXT_PUBLIC_WEBAPP_URL"

# Also replace any localhost:3000 references
echo "Replacing localhost:3000 with $NEXT_PUBLIC_WEBAPP_URL..."
find /calcom/apps/web/.next -type f \( -name "*.js" -o -name "*.rsc" -o -name "*.json" \) | xargs sed -i "s|http://localhost:3000|$NEXT_PUBLIC_WEBAPP_URL|g" 2>/dev/null || true

scripts/wait-for-it.sh ${DATABASE_HOST:-database}:${DATABASE_PORT:-5432} -- echo "database is up"
npx prisma migrate deploy --schema /calcom/packages/prisma/schema.prisma || echo "Prisma migrate failed, continuing..."
npx ts-node --transpile-only /calcom/packages/prisma/seed-app-store.ts || echo "Seed app store failed, continuing..."
cd /calcom/apps/web && npx next start -p 3055
