#!/bin/bash
echo "=== 重啟 Docker 服務 ==="
systemctl restart docker
sleep 5

echo "=== 檢查 Docker 狀態 ==="
if ! docker ps > /dev/null 2>&1; then
    echo "Docker 啟動失敗，嘗試移除 socket..."
    rm -f /var/run/docker.sock
    systemctl restart docker
    sleep 5
fi

echo "=== 恢復所有容器 (包含 n8n) ==="
# 啟動所有已停止的容器
docker ps -a -q | xargs -r docker start

echo "=== 確保 Cal.com 運行 ==="
cd /home/reyerchu/cal/cal.com
docker-compose up -d

echo "=== 完成！請檢查服務 ==="
docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"

