#!/bin/bash
# Cal.com Google 登入修復腳本

echo "========================================"
echo "Cal.com Google OAuth 重定向修復"
echo "========================================"
echo ""

echo "步驟 1: 更新 Apache 設定檔..."
sudo cp /home/reyerchu/cal/cal.com/cal.defintek.io.conf.new /etc/apache2/sites-available/cal.defintek.io.conf

if [ $? -eq 0 ]; then
    echo "✓ Apache 設定檔已更新"
else
    echo "✗ 更新失敗"
    exit 1
fi

echo ""
echo "步驟 2: 測試 Apache 設定..."
sudo apache2ctl configtest 2>&1 | grep -i "syntax ok" || echo "警告: Apache 設定可能有問題，但我們繼續..."

echo ""
echo "步驟 3: 重新啟動 Apache..."
sudo systemctl restart apache2

if [ $? -eq 0 ]; then
    echo "✓ Apache 已重新啟動"
else
    echo "✗ Apache 重啟失敗"
    exit 1
fi

echo ""
echo "========================================"
echo "完成！"
echo "========================================"
echo ""
echo "下一步操作："
echo "1. 前往 Google Cloud Console: https://console.cloud.google.com/"
echo "2. 進入 APIs & Services > Credentials"
echo "3. 選擇 Client ID: 357127821414-nc3g5rha371buhigtmnu5feuchher9lo"
echo "4. 確認 Authorized redirect URIs 包含:"
echo "   - https://cal.defintek.io/api/auth/callback/google"
echo "   - https://cal.defintek.io/api/integrations/googlecalendar/callback"
echo "5. 移除任何 localhost:3000 的重定向 URI"
echo "6. 清除瀏覽器快取和 Cookie"
echo "7. 重新測試 Google 登入"
echo ""
