#!/bin/bash
# n8n Apache 設定修復腳本

echo "正在更新 n8n Apache 設定檔..."
sudo cp /home/reyerchu/cal/cal.com/n8n.defintek.io.conf.new /etc/apache2/sites-available/n8n.defintek.io.conf

echo "正在重新啟動 Apache..."
sudo systemctl restart apache2

echo "完成！請檢查 Apache 狀態："
sudo systemctl status apache2 --no-pager -l

echo ""
echo "下一步："
echo "1. 清除瀏覽器對 n8n.defintek.io 的快取和 Cookie"
echo "2. 前往 Google Cloud Console 檢查 OAuth 重定向 URI"
echo "3. 確保包含: https://n8n.defintek.io/rest/oauth2-credential/callback"
echo "4. 測試 Google 登入功能"
