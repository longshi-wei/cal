# 移除所有相關容器
docker rm -f cal-database cal-redis calcom calcom-nginx 2>/dev/null

echo 'Starting Database...'
docker run -d --name cal-database --restart always --network stack   -e POSTGRES_USER=unicorn_user -e POSTGRES_PASSWORD=magical_password -e POSTGRES_DB=calendso   -e PGDATA=/var/lib/postgresql/data/18/docker   -v calcom_database-data:/var/lib/postgresql/data postgres:latest

echo 'Starting Redis...'
docker run -d --name cal-redis --restart always --network stack   -p 6380:6379 -v calcom_redis-data:/data redis:latest

echo 'Starting Calcom with Hot-fix for localhost...'
# 先以暫停模式啟動容器以進行檔案替換
docker run -d --name calcom --restart always --network stack   --env-file /home/reyerchu/cal.com/.env   -e NODE_ENV=production   -e DATABASE_URL=postgresql://unicorn_user:magical_password@cal-database:5432/calendso   -e DATABASE_DIRECT_URL=postgresql://unicorn_user:magical_password@cal-database:5432/calendso   -e REDIS_URL=redis://cal-redis:6379   -e NEXT_PUBLIC_WEBAPP_URL=https://cal.rwa.nexus   -e BUILT_NEXT_PUBLIC_WEBAPP_URL=https://cal.rwa.nexus   -e NEXT_PUBLIC_WEBSITE_URL=https://cal.rwa.nexus   -e NEXTAUTH_URL=https://cal.rwa.nexus   -e WEBAPP_URL=https://cal.rwa.nexus   -v /home/reyerchu/cal.com/branding/logo.svg:/calcom/apps/web/public/cal-logo-word.svg:ro   calcom/cal.com:v4.7.4

echo 'Applying SED hot-fix to replace localhost:3000 with cal.rwa.nexus...'
# 在容器內批量替換硬編碼的網址
docker exec -u root calcom sh -c "grep -rl 'http://localhost:3000' /calcom/apps/web/.next | xargs -r sed -i 's|http://localhost:3000|https://cal.rwa.nexus|g'"
docker exec -u root calcom sh -c "grep -rl 'localhost:3000' /calcom/apps/web/.next | xargs -r sed -i 's|localhost:3000|cal.rwa.nexus|g'"

echo 'Restarting Calcom to apply changes...'
docker restart calcom

echo 'Starting Nginx...'
docker run -d --name calcom-nginx --restart always --network stack   -p 3055:80   -v /home/reyerchu/cal.com/nginx/nginx.conf:/etc/nginx/conf.d/default.conf:ro   nginx:alpine

docker ps --filter name=cal
