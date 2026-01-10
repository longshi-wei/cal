-- Add database-level DEFAULT for uuid column
-- This ensures uuid is auto-generated even if Prisma client is not regenerated
ALTER TABLE "public"."users" ALTER COLUMN "uuid" SET DEFAULT gen_random_uuid();

