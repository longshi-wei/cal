#!/bin/bash

# Google OAuth 登入診斷腳本
# 此腳本會測試 Google OAuth 流程並收集診斷資訊

echo "========================================="
echo "Google OAuth 登入診斷工具"
echo "========================================="
echo ""

# 1. 檢查環境變數
echo "1. 檢查環境變數設定..."
echo "-----------------------------------"
docker exec calcom_calcom_1 env | grep -E "GOOGLE_CLIENT_ID|GOOGLE_CLIENT_SECRET|GOOGLE_LOGIN_ENABLED|NEXTAUTH_URL|WEBAPP_URL" | while read line; do
    key=$(echo "$line" | cut -d'=' -f1)
    value=$(echo "$line" | cut -d'=' -f2-)
    
    # 隱藏敏感資訊
    if [[ "$key" == *"SECRET"* ]]; then
        echo "$key=***隱藏***"
    elif [[ "$key" == "GOOGLE_CLIENT_ID" ]]; then
        echo "$key=${value:0:20}...${value: -20}"
    else
        echo "$line"
    fi
done
echo ""

# 2. 檢查 Google API 憑證
echo "2. 檢查 GOOGLE_API_CREDENTIALS..."
echo "-----------------------------------"
docker exec calcom_calcom_1 sh -c 'echo $GOOGLE_API_CREDENTIALS' | python3 -c "
import json
import sys
try:
    data = json.loads(sys.stdin.read())
    print(f\"✓ Client ID: {data['web']['client_id'][:20]}...{data['web']['client_id'][-20:]}\")
    print(f\"✓ Project ID: {data['web']['project_id']}\")
    print(f\"✓ Redirect URIs:\")
    for uri in data['web']['redirect_uris']:
        print(f\"  - {uri}\")
except Exception as e:
    print(f\"✗ 錯誤: {e}\")
"
echo ""

# 3. 測試 NextAuth 提供者端點
echo "3. 測試 NextAuth 提供者端點..."
echo "-----------------------------------"
response=$(curl -s "https://cal.rwa.nexus/api/auth/providers")
echo "$response" | python3 -c "
import json
import sys
try:
    data = json.loads(sys.stdin.read())
    if 'google' in data:
        print('✓ Google 提供者已啟用')
        print(f\"  - Sign-in URL: {data['google']['signinUrl']}\")
        print(f\"  - Callback URL: {data['google']['callbackUrl']}\")
    else:
        print('✗ Google 提供者未找到')
except Exception as e:
    print(f\"✗ 錯誤: {e}\")
"
echo ""

# 4. 測試 Google OAuth 端點
echo "4. 測試 Google OAuth 登入端點..."
echo "-----------------------------------"
http_code=$(curl -s -o /dev/null -w "%{http_code}" "https://cal.rwa.nexus/api/auth/signin/google")
echo "HTTP 狀態碼: $http_code"

if [ "$http_code" = "200" ] || [ "$http_code" = "302" ]; then
    echo "✓ 端點可訪問"
else
    echo "✗ 端點返回錯誤 (HTTP $http_code)"
    echo ""
    echo "錯誤詳情:"
    curl -s "https://cal.rwa.nexus/api/auth/signin/google" | head -20
fi
echo ""

# 5. 檢查 Docker 容器健康狀態
echo "5. 檢查 Docker 容器狀態..."
echo "-----------------------------------"
docker ps --filter "name=calcom" --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"
echo ""

# 6. 檢查最近的日誌
echo "6. 檢查最近的應用日誌..."
echo "-----------------------------------"
echo "最近 20 行日誌:"
docker logs calcom_calcom_1 --tail=20 2>&1 | grep -v "Duplicate value found"
echo ""

# 7. 建議的下一步
echo "========================================="
echo "診斷完成!"
echo "========================================="
echo ""
echo "請檢查以下項目:"
echo ""
echo "1. 確認您從 https://cal.rwa.nexus/ 訪問 (不是其他域名)"
echo ""
echo "2. 在 Google Cloud Console 中檢查:"
echo "   - 前往: https://console.cloud.google.com/apis/credentials?project=rwa-nexus-cal"
echo "   - 找到 Client ID 並確認 Authorized redirect URIs 包含:"
echo "     • https://cal.rwa.nexus/api/auth/callback/google"
echo "     • https://cal.rwa.nexus/api/integrations/googlecalendar/callback"
echo ""
echo "3. 檢查 OAuth consent screen:"
echo "   - 前往: https://console.cloud.google.com/apis/credentials/consent?project=rwa-nexus-cal"
echo "   - 如果是 'Internal',確認您的 Google Workspace 允許此應用"
echo "   - 如果是 'External - Testing',將 reyer.chu@rwa.nexus 加入測試用戶"
echo ""
echo "4. 嘗試登入並提供錯誤訊息的截圖"
echo ""
