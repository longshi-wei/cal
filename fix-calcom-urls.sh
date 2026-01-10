#!/bin/bash
# Cal.com URL 修復腳本
# 用途：修復官方 Docker 映像中硬編碼的 localhost:3000 為 cal.defintek.io

LOG_PREFIX="[calcom-fix]"
CONTAINER_NAME="calcom-calcom-1"
OLD_URL="http://localhost:3000"
NEW_URL="https://cal.defintek.io"

echo "$LOG_PREFIX $(date +'%Y-%m-%d %H:%M:%S') 開始修復 Cal.com URLs..."

# 等待容器啟動
echo "$LOG_PREFIX 等待容器啟動..."
for i in {1..30}; do
    if docker ps --filter name=$CONTAINER_NAME --format "{{.Status}}" | grep -q "Up"; then
        echo "$LOG_PREFIX 容器已啟動"
        break
    fi
    sleep 2
done

# 等待應用程式就緒
echo "$LOG_PREFIX 等待應用程式就緒..."
sleep 20

# 執行批量替換
echo "$LOG_PREFIX 開始替換 $OLD_URL -> $NEW_URL ..."
docker exec $CONTAINER_NAME sh -c "find /calcom/apps/web/.next -name '*.js' -exec sed -i 's|$OLD_URL|$NEW_URL|g' {} \;" 2>/dev/null

# 驗證
REMAINING=$(docker exec $CONTAINER_NAME find /calcom/apps/web/.next -name "*.js" -exec grep -l "localhost:3000" {} \; 2>/dev/null | wc -l)
echo "$LOG_PREFIX 剩餘包含 localhost:3000 的檔案數: $REMAINING"

# 重啟應用
echo "$LOG_PREFIX 重啟 Cal.com 服務..."
cd /home/reyerchu/cal/cal.com
docker-compose restart calcom

echo "$LOG_PREFIX $(date +'%Y-%m-%d %H:%M:%S') Cal.com URL 修復完成！"

