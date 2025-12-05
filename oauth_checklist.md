# Cal.com Google OAuth 設定檢查清單

## ✅ 已完成的步驟

- [x] 更新 Apache 設定檔（加入 X-Forwarded-Proto、X-Forwarded-Port、X-Forwarded-Host）
- [x] 重新啟動 Apache 服務
- [x] Apache 設定語法測試通過

## 🔄 待完成的步驟

### 1. 檢查 Google Cloud Console OAuth 設定

請在瀏覽器中執行以下步驟：

1. **登入 Google Cloud Console**
   - URL: https://console.cloud.google.com/
   - 帳號: reyerchu@defintek.io

2. **導航至 Credentials 頁面**
   - 左側選單: APIs & Services > Credentials
   - 或直接訪問: https://console.cloud.google.com/apis/credentials

3. **找到並編輯 OAuth 2.0 Client ID**
   - Client ID: `357127821414-nc3g5rha371buhigtmnu5feuchher9lo`
   - 名稱可能是: caldefintel 或類似名稱

4. **檢查 Authorized redirect URIs**
   
   ✅ **應該包含以下 URI：**
   ```
   https://cal.defintek.io/api/auth/callback/google
   https://cal.defintek.io/api/integrations/googlecalendar/callback
   ```

   ❌ **應該移除以下 URI（如果存在）：**
   ```
   http://localhost:3000/api/auth/callback/google
   http://localhost:3000/api/integrations/googlecalendar/callback
   任何其他包含 localhost 或 127.0.0.1 的 URI
   ```

5. **儲存變更**
   - 點擊 "Save" 按鈕

### 2. 清除瀏覽器快取

執行以下步驟清除快取：

**Chrome/Edge:**
- 按 `Ctrl + Shift + Delete` (或 `Cmd + Shift + Delete` on Mac)
- 選擇時間範圍: "All time" 或 "過去 1 小時"
- 勾選: "Cookies and other site data" 和 "Cached images and files"
- 點擊 "Clear data"

**或者，只針對 cal.defintek.io:**
- 前往 `https://cal.defintek.io`
- 按 `F12` 開啟開發者工具
- 右鍵點擊重新整理按鈕
- 選擇 "Empty Cache and Hard Reload"

### 3. 測試 Google 登入

1. 前往 `https://cal.defintek.io`
2. 點擊 "Sign in with Google" 或類似按鈕
3. 選擇或登入 `reyerchu@defintek.io` 帳號
4. 授權 Cal.com 存取 Google 帳號
5. **預期結果**: 成功重定向回 `https://cal.defintek.io` 並完成登入

### 4. 驗證登入成功

登入後，檢查以下項目：

- [ ] URL 是 `https://cal.defintek.io` 開頭（不是 localhost）
- [ ] 能看到您的個人資料或儀表板
- [ ] 沒有錯誤訊息
- [ ] Google Calendar 整合可以正常運作

## 🔍 故障排除

如果登入後仍然重定向到 localhost：

1. **檢查 Apache 是否正確重啟**
   ```bash
   sudo systemctl status apache2
   ```

2. **驗證設定檔是否已更新**
   ```bash
   grep "X-Forwarded-Proto" /etc/apache2/sites-available/cal.defintek.io.conf
   ```
   應該看到: `RequestHeader set X-Forwarded-Proto "https"`

3. **檢查 Docker 容器日誌**
   ```bash
   docker logs calcom-calcom-1 --tail 50
   ```

4. **確認 Apache 錯誤日誌**
   ```bash
   sudo tail -f /var/log/apache2/cal.defintek.io_error.log
   ```

## 📞 需要協助？

如果問題持續存在，請提供：
- Google Cloud Console 的 OAuth 設定截圖
- Apache 錯誤日誌
- 瀏覽器開發者工具的 Network 標籤截圖（登入時）
