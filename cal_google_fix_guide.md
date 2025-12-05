# Cal.com Google 登入重定向修復說明

## 問題描述

在 `cal.defintek.io` 登入 Google 帳號後，系統重定向到 `localhost:3000` 而不是正確的 HTTPS URL。

## 根本原因

Apache 反向代理缺少必要的 HTTP 標頭，導致 Cal.com 無法正確識別它是透過 HTTPS 存取的。當 Next.js (Cal.com 使用的框架) 生成 OAuth 重定向 URL 時，它會使用錯誤的協議和端口。

## 解決方案

### 方法 1: 使用自動化腳本（推薦）

執行修復腳本：

\`\`\`bash
./fix_cal_google.sh
\`\`\`

### 方法 2: 手動執行

1. **更新 Apache 設定檔**

\`\`\`bash
sudo cp /home/reyerchu/cal/cal.com/cal.defintek.io.conf.new /etc/apache2/sites-available/cal.defintek.io.conf
\`\`\`

2. **重新啟動 Apache**

\`\`\`bash
sudo systemctl restart apache2
\`\`\`

## 修改內容

在 Apache 設定中加入了以下標頭：

\`\`\`apache
RequestHeader set X-Forwarded-Proto "https"
RequestHeader set X-Forwarded-Port "443"
RequestHeader set X-Forwarded-Host "cal.defintek.io"
\`\`\`

這些標頭告訴 Cal.com：
- 使用者是透過 HTTPS 連接的
- 使用標準 HTTPS 端口 (443)
- 主機名稱是 cal.defintek.io

## Google Cloud Console 設定檢查

1. 前往 [Google Cloud Console](https://console.cloud.google.com/)
2. 導航至 **APIs & Services** > **Credentials**
3. 選擇 OAuth 2.0 Client ID: `357127821414-nc3g5rha371buhigtmnu5feuchher9lo`
4. 確認 **Authorized redirect URIs** 包含：
   - `https://cal.defintek.io/api/auth/callback/google`
   - `https://cal.defintek.io/api/integrations/googlecalendar/callback`
5. **移除**任何 `http://localhost:3000/...` 的重定向 URI

## 測試步驟

1. 清除瀏覽器對 `cal.defintek.io` 的 Cookie 和快取
2. 前往 `https://cal.defintek.io`
3. 點擊 Google 登入
4. 完成 Google 授權
5. 確認成功重定向回 `cal.defintek.io` 而非 localhost

## 技術細節

- **Cal.com 版本**: 從 Docker image `calcom-calcom` 運行
- **容器端口**: 3000 (內部) → 3055 (主機)
- **Apache 代理目標**: `http://172.21.0.4:3000/`
- **Docker 網路**: stack (172.21.0.0/16)

## 相關文件

- 新的 Apache 設定: `cal.defintek.io.conf.new`
- 修復腳本: `fix_cal_google.sh`
- Docker Compose 設定: `docker-compose.yml`
