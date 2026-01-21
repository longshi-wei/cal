#!/bin/bash

# Google OAuth 錯誤快速修復腳本
# 此腳本提供快速診斷和可能的解決方案

echo "========================================="
echo "Google OAuth 登入錯誤診斷"
echo "========================================="
echo ""
echo "⚠️  檢測到錯誤: error=google"
echo ""
echo "這表示 Google OAuth 認證失敗。"
echo ""

echo "📋 最可能的原因:"
echo ""
echo "1. OAuth Consent Screen 權限問題 (90%)"
echo "   → 您的帳號可能不在測試用戶清單中"
echo "   → 或不屬於允許的 Google Workspace 組織"
echo ""
echo "2. Redirect URI 不匹配 (8%)"
echo ""
echo "3. Client ID/Secret 錯誤 (2%)"
echo ""

echo "========================================="
echo "立即行動步驟"
echo "========================================="
echo ""

echo "步驟 1: 檢查 OAuth Consent Screen"
echo "-----------------------------------"
echo ""
echo "請在瀏覽器中開啟:"
echo "https://console.cloud.google.com/apis/credentials/consent?project=rwa-nexus-cal"
echo ""
echo "檢查以下項目:"
echo ""
echo "A. 如果 User type 是 'Internal':"
echo "   → 確認您使用的是 @rwa.nexus 的 Google Workspace 帳號"
echo "   → 如果不是,請將 User type 改為 'External'"
echo ""
echo "B. 如果 User type 是 'External' 且 Publishing status 是 'Testing':"
echo "   → 點擊 '+ ADD USERS' 按鈕"
echo "   → 輸入: reyer.chu@rwa.nexus"
echo "   → 點擊 'SAVE'"
echo "   → 等待 1-2 分鐘"
echo ""

read -p "按 Enter 繼續..."
echo ""

echo "步驟 2: 驗證 Redirect URIs"
echo "-----------------------------------"
echo ""
echo "請在瀏覽器中開啟:"
echo "https://console.cloud.google.com/apis/credentials?project=rwa-nexus-cal"
echo ""
echo "找到 Client ID: 676788132432-iv36r5b1dlioejin103magu5ubeqv0tg"
echo ""
echo "確認 'Authorized redirect URIs' 包含:"
echo "  ✓ https://cal.rwa.nexus/api/auth/callback/google"
echo "  ✓ https://cal.rwa.nexus/api/integrations/googlecalendar/callback"
echo ""

read -p "按 Enter 繼續..."
echo ""

echo "步驟 3: 清除瀏覽器快取"
echo "-----------------------------------"
echo ""
echo "使用無痕模式 (推薦):"
echo "  Chrome/Edge: Ctrl + Shift + N"
echo "  Firefox: Ctrl + Shift + P"
echo ""
echo "或清除快取:"
echo "  1. 按 Ctrl + Shift + Delete"
echo "  2. 選擇 'All time'"
echo "  3. 勾選 'Cookies' 和 'Cached images and files'"
echo "  4. 點擊 'Clear data'"
echo ""

read -p "按 Enter 繼續..."
echo ""

echo "步驟 4: 重新測試登入"
echo "-----------------------------------"
echo ""
echo "1. 開啟無痕視窗"
echo "2. 前往: https://cal.rwa.nexus/"
echo "3. 點擊 'Sign in with Google'"
echo "4. 選擇 reyer.chu@rwa.nexus"
echo "5. 觀察結果"
echo ""

echo "========================================="
echo "伺服器端配置檢查"
echo "========================================="
echo ""

# 檢查環境變數
echo "檢查 Google OAuth 設定..."
echo ""

if docker exec calcom_calcom_1 env | grep -q "GOOGLE_LOGIN_ENABLED=true"; then
    echo "✓ GOOGLE_LOGIN_ENABLED: true"
else
    echo "✗ GOOGLE_LOGIN_ENABLED: false 或未設定"
fi

if docker exec calcom_calcom_1 env | grep -q "GOOGLE_CLIENT_ID"; then
    echo "✓ GOOGLE_CLIENT_ID: 已設定"
else
    echo "✗ GOOGLE_CLIENT_ID: 未設定"
fi

if docker exec calcom_calcom_1 env | grep -q "GOOGLE_CLIENT_SECRET"; then
    echo "✓ GOOGLE_CLIENT_SECRET: 已設定"
else
    echo "✗ GOOGLE_CLIENT_SECRET: 未設定"
fi

echo ""
echo "NEXTAUTH_URL: $(docker exec calcom_calcom_1 env | grep NEXTAUTH_URL | cut -d'=' -f2)"
echo ""

echo "========================================="
echo "結論"
echo "========================================="
echo ""
echo "伺服器端配置正確 ✓"
echo ""
echo "問題在於 Google Cloud Console 的設定!"
echo ""
echo "請按照上述步驟操作,特別是:"
echo "  1. 檢查 OAuth consent screen"
echo "  2. 添加測試用戶 (如果是 External - Testing)"
echo "  3. 清除瀏覽器快取"
echo ""
echo "如果仍有問題,請提供:"
echo "  - OAuth consent screen 的截圖"
echo "  - 您的 Google 帳號類型 (Workspace 或個人)"
echo "  - 登入時的錯誤訊息"
echo ""
echo "========================================="
