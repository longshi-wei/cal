# n8n Google 登入重定向修復說明

在 `n8n.defintek.io` 進行 Google 登入後，系統重定向到了 `localhost:3000`。這通常是因為 n8n 沒有正確偵測到它是在 HTTPS 反向代理之後運行，或者是 Google Cloud Console 的設定不正確。

請按照以下步驟解決此問題。

## 1. 更新 Apache 設定

我們需要在 Apache 設定中加入 `X-Forwarded-Proto` 和 `X-Forwarded-Port` 標頭，這樣 n8n 才知道它是透過 HTTPS 存取的。

**檔案：** `/etc/apache2/sites-available/n8n.defintek.io.conf`

請編輯該檔案並更新 `<VirtualHost *:443>` 部分，如下所示（請尋找 `[NEW]` 註解）：

```apache
<VirtualHost *:443>
    ServerName n8n.defintek.io
    
    SSLEngine on
    SSLCertificateFile /etc/letsencrypt/live/defintek.io/fullchain.pem
    SSLCertificateKeyFile /etc/letsencrypt/live/defintek.io/privkey.pem
    
    Header always set Strict-Transport-Security "max-age=31536000; includeSubDomains; preload"
    
    ProxyPreserveHost On
    ProxyRequests Off
    
    # [NEW] 新增這些標頭以確保 n8n 知道它在 HTTPS 後面
    RequestHeader set X-Forwarded-Proto "https"
    RequestHeader set X-Forwarded-Port "443"
    
    # WebSocket support for n8n
    RewriteEngine On
    RewriteCond %{HTTP:Upgrade} =websocket [NC]
    RewriteRule /(.*)           ws://172.17.0.2:5678/$1 [P,L]
    RewriteCond %{HTTP:Upgrade} !=websocket [NC]
    RewriteRule /(.*)           http://172.17.0.2:5678/$1 [P,L]

    ProxyPass / http://172.17.0.2:5678/
    ProxyPassReverse / http://172.17.0.2:5678/
    
    ErrorLog ${APACHE_LOG_DIR}/n8n.defintek.io_error.log
    CustomLog ${APACHE_LOG_DIR}/n8n.defintek.io_access.log combined
</VirtualHost>
```

更新檔案後，請重新啟動 Apache：

```bash
sudo systemctl restart apache2
```

## 2. 檢查 Google Cloud Console

1. 前往 [Google Cloud Console](https://console.cloud.google.com/)。
2. 導航至 **APIs & Services** > **Credentials**。
3. 選擇用於 n8n 的 OAuth 2.0 Client ID。
4. 檢查 **Authorized redirect URIs**。
   - 確保 `https://n8n.defintek.io/rest/oauth2-credential/callback` 存在。
   - 如果存在 `http://localhost:3000/...`，請將其 **移除**，以防止意外重定向到 localhost。

## 3. 清除瀏覽器快取

完成這些更改後，請清除瀏覽器對 `n8n.defintek.io` 的 Cookie 和快取，以確保新設定生效。
