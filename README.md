<!-- 專案標誌 -->
<p align="center">
  <a href="https://github.com/reyerchu/cal">
   <img src="https://user-images.githubusercontent.com/8019099/210054112-5955e812-a76e-4160-9ddd-58f2c72f1cce.png" alt="Logo">
  </a>

  <h3 align="center">Cal.com (RWA Nexus 自訂版)</h3>

  <p align="center">
    開源 Calendly 替代方案
    <br />
    <em>Docker 部署 + 繁體中文介面 + 自訂品牌</em>
    <br />
    <a href="https://cal.rwa.nexus"><strong>訪問網站 »</strong></a>
  </p>
</p>

## 📋 關鍵維護紀錄 (2026-01-19 修復)

本次重大修復解決了資料庫丟失與登入失敗問題：

### 1. 📂 數據恢復 (Postgres 18)
- **問題**：資料庫容器重啟後數據清空，掃描容器資料卷發現 `users` 為 0。
- **發現**：原始數據其實存放在 `calcom_database-data` 資料卷的嵌套子目錄 `/18/docker` 下，且需要 Postgres 18 以上版本才能讀取。
- **修復**：強制指定 `PGDATA=/var/lib/postgresql/data/18/docker` 並使用 `postgres:latest` 映像檔，成功恢復 **55 名原始用戶**。

### 2. 🔐 登入跳轉與 Session 修復
- **JWT Session 錯誤**：修正 `.env` 中 `ALLOWED_HOSTNAMES` 格式（必須為 JSON string `["cal.rwa.nexus","localhost"]`），解決解密失敗問題。
- **Localhost 硬編碼修復**：Calcom 官方 Docker 鏡像在構建時（Build-time）硬編碼了 `localhost:3000`。透過 `manual_run.sh` 在啟動時執行 `sed` 批量替換 `.next` 目錄下的字串為 `https://cal.rwa.nexus`，解決登入後自動轉跳至本地端的問題。

---

## 關於專案

這是 Cal.com 的自訂分支，針對 RWA Nexus 進行了以下修改：

### 🌐 自訂功能

| 功能 | 說明 |
|------|------|
| **繁體中文介面** | 透過 Nginx sub_filter 注入翻譯 JavaScript |
| **自訂品牌** | RWA Nexus 標誌和圖示 |
| **法律頁面** | 隱私權政策、免責聲明、使用條款 |
| **簡化介面** | 移除不需要的導航項目 and 選單選項 |
| **固定標題** | 瀏覽器標籤顯示 "RWA Nexus Cal" |

### 🔧 技術實作

#### 🚀 部署資訊

| 項目 | 值 |
|------|-----|
| 主機 | 192.168.1.105 |
| Port | 3055 |
| 網域 | cal.rwa.nexus |
| 資料庫 | Postgres 15+ (當前使用 Latest/18) |
| 反向代理 | Nginx (Docker) + Apache (外部) |

#### 📁 檔案結構說明

- `manual_run.sh`: 當前主要啟動腳本。解決了 `docker-compose` 相容性與網址熱修補。
- `nginx/nginx.conf`: 包含 UI 簡化（sub_filter）與安全性 Header 配置。
- `.env`: 儲存所有金鑰與 OAuth 資訊。

## 更新記錄

- 2026-01-19: **重大修復**：恢復 55 名遺失用戶、解決 localhost 跳轉問題、修正 JWT Session 解密錯誤。
- 2026-01-11: 添加繁體中文翻譯、簡化介面、固定瀏覽器標題。
- 2026-01-10: 初始 Docker 部署配置。

## 授權

本專案基於原始 Cal.com AGPLv3 授權。
