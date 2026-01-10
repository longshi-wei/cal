<!-- 專案標誌 -->
<p align="center">
  <a href="https://github.com/reyerchu/cal">
   <img src="https://user-images.githubusercontent.com/8019099/210054112-5955e812-a76e-4160-9ddd-58f2c72f1cce.png" alt="Logo">
  </a>

  <h3 align="center">Cal.com</h3>

  <p align="center">
    開源 Calendly 後繼者。
    <br />
    <em>自訂分支含 Docker 部署修復 (v5.9.11)</em>
    <br />
    <a href="https://cal.com"><strong>了解更多 »</strong></a>
    <br />
    <br />
    <a href="https://github.com/reyerchu/cal/discussions">討論</a>
    ·
    <a href="https://cal.com">網站</a>
    ·
    <a href="https://github.com/reyerchu/cal/issues">問題</a>
    ·
    <a href="https://cal.com/roadmap">路線圖</a>
  </p>
</p>

<p align="center">
   <a href="https://www.producthunt.com/products/cal-com"><img src="https://img.shields.io/badge/Product%20Hunt-%231%20Product%20of%20the%20Month-%23DA552E" alt="Product Hunt"></a>
   <img src="https://api.checklyhq.com/v1/badges/groups/1120718?style=flat&theme=default" alt="Checkly QA">
   <a href="https://status.cal.com"><img height="20px" src="https://betteruptime.com/status-badges/v1/monitor/a9kf.svg" alt="正常運行時間"></a>
   <a href="https://github.com/reyerchu/cal/stargazers"><img src="https://img.shields.io/github/stars/reyerchu/cal" alt="分支星星數"></a>
   <img src="https://img.shields.io/badge/version-v5.9.11--custom-blue" alt="自訂版本">
   <a href="https://news.ycombinator.com/item?id=34507672"><img src="https://img.shields.io/badge/Hacker%20News-%231-%23FF6600" alt="Hacker News"></a>
   <a href="https://github.com/reyerchu/cal/blob/main/LICENSE"><img src="https://img.shields.io/badge/license-AGPLv3-purple" alt="授權"></a>
   <a href="https://github.com/reyerchu/cal/pulse"><img src="https://img.shields.io/github/commit-activity/m/reyerchu/cal" alt="每月提交"></a>
   <a href="https://cal.com/pricing"><img src="https://img.shields.io/badge/Pricing-Free-brightgreen" alt="定價"></a>
   <a href="https://jitsu.com?utm_source=github/calcom/cal.com"><img src="https://img.shields.io/badge/Metrics_tracked_by-JITSU-AA00FF?logo=data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAA4AAAAOCAYAAAAfSC3RAAAACXBIWXMAAAsTAAALEwEAmpwYAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAACKSURBVHgBrZDRCYAwDEQv6gCOoKO4hOCXI9QVnEZwiY5iF5GaVClaBNtioCSUvCR3tMJaxIfZgW4AGUoEPVwgPZoS0Dmgg3NBVDFNbMIsmYCak3J1jDk9iCQvsKJvkzr71N81Gj6vDT/LU2P6RhY63jcafk3YJEbgeZpiFyc/5HJKv8Ef273NSfABGbQfUZhnOSAAAAAASUVORK5CYII=" alt="Jitsu 追蹤"></a>
   <img src="https://api.checklyhq.com/v1/badges/checks/5e048048-1b51-47ba-9209-60607507622e?responseTime=true" alt="Checkly 可用性" />
   <a href="https://hub.docker.com/r/calcom/cal.com"><img src="https://img.shields.io/docker/pulls/calcom/cal.com"></a>
   <a href="https://twitch.tv/calcomtv"><img src="https://img.shields.io/twitch/status/calcomtv?style=flat"></a>
   <a href="https://github.com/reyerchu/cal/issues?q=is:issue+is:open+label:%22%F0%9F%99%8B%F0%9F%8F%BB%E2%80%8D%E2%99%82%EF%B8%8Fhelp+wanted%22"><img src="https://img.shields.io/badge/Help%20Wanted-Contribute-blue"></a>
   <a href="https://cal.com/figma"><img src="https://img.shields.io/badge/Figma-Design%20System-blueviolet"></a>
   <a href="https://contributor-covenant.org/version/1/4/code-of-conduct/ "><img src="https://img.shields.io/badge/Contributor%20Covenant-1.4-purple" /></a>
   <a href="https://console.algora.io/org/cal/bounties?status=open"><img src="https://img.shields.io/endpoint?url=https%3A%2F%2Fconsole.algora.io%2Fapi%2Fshields%2Fcal%2Fbounties%3Fstatus%3Dopen" /></a>
</p>

<!-- 關於專案 -->

## 關於專案

<img width="100%" alt="booking-screen" src="https://github.com/calcom/cal.com/assets/8019099/407e727e-ff19-4ca4-bcae-049dca05cf02">

# 適合所有人的排程基礎設施

開源 Calendly 後繼者。您可以完全控制
自己的資料、工作流程和外觀。

Calendly 和其他排程工具都很棒。它讓我們的生活變得輕鬆許多。我們用它來處理商業會議、研討會、瑜伽課程，甚至是與家人的通話。然而，大多數工具在控制和客製化方面都非常有限。

這就是 Cal.com 的用武之地。由我們自行託管或由我們託管。設計上就是白標籤。API 驅動並準備部署在您自己的網域上。完全控制您的活動和資料。

## 自訂修改 (v5.9.11)

此分支包含關鍵的 Docker 部署修復和改進：

### 🔧 **Docker 啟動修復**
- **修復卷掛載問題**：移除有問題的 `calcom_data:/calcom` 卷掛載，該掛載會覆蓋容器檔案
- **修復啟動腳本**：從 `yarn start` 改為 `npx next start` 以避免 Yarn 外掛相容性問題
- **修復連接埠映射**：將連接埠映射從 `3055:3000` 修正為 `3055:3055` 以匹配 `PORT` 環境變數
- **修復健康檢查**：更新健康檢查以使用正確的內部連接埠 (3000 而非 3055)
- **新增錯誤處理**：Prisma 遷移和種子失敗現在會繼續執行而不會停止啟動

### 🚀 **部署改進**
- **增強穩定性**：容器現在可以可靠啟動而無需手動介入
- **更好的錯誤恢復**：啟動腳本優雅處理資料庫連接問題
- **最佳化配置**：簡化 Docker Compose 配置以供生產環境使用

### 📋 **技術細節**
- **基礎版本**：v5.9.6
- **發行版本**：v5.9.11
- **修改檔案**：
  - `docker-compose.yml` - 連接埠映射和卷配置
  - `scripts/start.sh` - 帶錯誤處理的啟動腳本
- **測試**：透過全面健康檢查驗證所有服務正在運行

## 認可

#### [Hacker News](https://news.ycombinator.com/from?site=cal.com)

<a href="https://news.ycombinator.com/item?id=34507672">
  <img
    style="width: 250px; height: 54px;" width="250" height="54"
    alt="在 Hacker News 上展示"
    src="https://hackernews-badge.vercel.app/api?id=34507672"
  />
</a>

<a href="https://news.ycombinator.com/item?id=26817795">
  <img
    style="width: 250px; height: 54px;" width="250" height="54"
    alt="在 Hacker News 上展示"
    src="https://hackernews-badge.vercel.app/api?id=26817795"
  />
</a>

#### [Product Hunt](https://producthunt.com/products/cal-com?utm_source=badge-top-post-badge&utm_medium=badge)

<a href="https://producthunt.com/posts/calendso?utm_source=badge-top-post-badge&utm_medium=badge&utm_souce=badge-calendso" target="_blank"><img src="https://api.producthunt.com/widgets/embed-image/v1/top-post-badge.svg?post_id=291910&theme=light&period=monthly" alt="Cal.com - 開源 Calendly 替代方案 | Product Hunt" style="width: 250px; height: 54px;" width="250" height="54" /></a> <a href="https://producthunt.com/posts/calendso?utm_source=badge-featured&utm_medium=badge&utm_souce=badge-calendso" target="_blank"><img src="https://api.producthunt.com/widgets/embed-image/v1/featured.svg?post_id=291910&theme=light" alt="Cal.com - 開源 Calendly 替代方案 | Product Hunt" style="width: 250px; height: 54px;" width="250" height="54" /></a> <a href="https://producthunt.com/stories/how-this-open-source-calendly-alternative-rocketed-to-product-of-the-day" target="_blank"><img src="https://cal.com/maker-grant.svg" alt="Cal.com - 開源 Calendly 替代方案 | Product Hunt" style="width: 250px; height: 54px;" width="250" height="54" /></a>

此專案使用 browserstack 進行測試

### 建置工具

- [Next.js](https://nextjs.org/?ref=cal.com)
- [tRPC](https://trpc.io/?ref=cal.com)
- [React.js](https://reactjs.org/?ref=cal.com)
- [Tailwind CSS](https://tailwindcss.com/?ref=cal.com)
- [Prisma.io](https://prisma.io/?ref=cal.com)
- [Daily.co](https://go.cal.com/daily)

## 聯絡我們

如有商業詢問，請聯絡我們的銷售團隊。

<a href="https://cal.com/sales"><img src="https://cal.com/book-with-cal-dark.svg" alt="使用 Cal.com 預約我們"></a>

## 保持更新

Cal.com 於 2021 年 9 月 15 日正式推出 v.1.0 版本，到目前為止我們已經走了很長一段路。關注此儲存庫的 **releases** 以獲取未來更新的通知：

![cal-star-github](https://user-images.githubusercontent.com/8019099/154853944-a9e3c999-3da3-4048-b149-b4f73893c6fb.gif)

<!-- 開始使用 -->

## 開始使用

要取得本機副本並運行，請遵循以下簡單步驟。

### 先決條件

以下是運行 Cal.com 所需的條件。

- Node.js (版本：>=18.x)
- PostgreSQL (版本：>=13.x)
- Yarn _(推薦)_

> 如果您想要啟用任何可用的整合，您可能需要為每個整合取得額外的憑證。更多詳細資訊可以在下面的 [整合部分](#integrations) 中找到。

## 開發

### 設定

1. 將儲存庫複製到公開 GitHub 儲存庫 (或 fork https://github.com/calcom/cal.com/fork)。如果您計劃分發程式碼，請保持原始碼公開以符合 [AGPLv3](https://github.com/calcom/cal.com/blob/main/LICENSE)。要在私有儲存庫中複製，[取得商業授權](https://cal.com/sales)

   ```sh
   git clone https://github.com/calcom/cal.com.git
   ```

   > 如果您使用 Windows，請在 `gitbash` 中以管理員權限運行以下命令：<br> > `git clone -c core.symlinks=true https://github.com/calcom/cal.com.git` <br>
   > 有關詳細資訊，請參閱 [文件](https://cal.com/docs/how-to-guides/how-to-troubleshoot-symbolic-link-issues-on-windows#enable-symbolic-links)。

2. 進入專案資料夾

   ```sh
   cd cal.com
   ```

3. 使用 yarn 安裝套件

   ```sh
   yarn
   ```

4. 設定您的 `.env` 檔案

   - 複製 `.env.example` 到 `.env`
   - 使用 `openssl rand -base64 32` 產生金鑰，並在 `.env` 檔案中的 `NEXTAUTH_SECRET` 下新增它。
   - 使用 `openssl rand -base64 32` 產生金鑰，並在 `.env` 檔案中的 `CALENDSO_ENCRYPTION_KEY` 下新增它。

5. 設定 Node
   如果您的 Node 版本不符合文件指示的專案要求，"nvm" (Node Version Manager) 允許使用專案所需的 Node 版本：

   ```sh
   nvm use
   ```

   您可能需要先安裝特定版本然後使用它：

   ```sh
   nvm install && nvm use
   ```

   您可以從 [這裡](https://github.com/nvm-sh/nvm) 安裝 nvm。

#### 使用 `yarn dx` 快速開始

> - **需要安裝 Docker 和 Docker Compose**
> - 將啟動本地 Postgres 實例，包含一些測試用戶 - 憑證將記錄在控制台中

```sh
yarn dx
```

#### 開發提示

1. 在您的 shell 腳本中新增 `export NODE_OPTIONS=“--max-old-space-size=16384”` 以增加 node 程序的記憶體限制。或者，您可以在運行應用程式之前在終端機中運行此命令。用您想要分配給 node 程序的 RAM 數量替換 16384。

2. 在您的 .env 檔案中新增 `NEXT_PUBLIC_LOGGER_LEVEL={level}` 以控制所有 tRPC 查詢和變異的記錄詳細程度。\
   {level} 可以是以下之一：

   `0` 為 silly \
   `1` 為 trace \
   `2` 為 debug \
   `3` 為 info \
   `4` 為 warn \
   `5` 為 error \
   `6` 為 fatal

   當您在 .env 檔案中設定 `NEXT_PUBLIC_LOGGER_LEVEL={level}` 時，它會啟用該等級及更高級別的記錄。以下是它的工作原理：

   記錄器將包含指定等級及更高級別的所有記錄。例如：\

   - 如果您設定 `NEXT_PUBLIC_LOGGER_LEVEL=2`，它將從等級 2 (debug) 向上記錄，意味著等級 2 (debug)、3 (info)、4 (warn)、5 (error) 和 (fatal) 將被記錄。\
   - 如果您設定 `NEXT_PUBLIC_LOGGER_LEVEL=3`，它將從等級 3 (info) 向上記錄，意味著等級 3 (info)、4 (warn)、5 (error) 和 6 (fatal) 將被記錄，但等級 2 (debug) 和等級 1 (trace) 將被忽略。\

```sh
echo 'NEXT_PUBLIC_LOGGER_LEVEL=3' >> .env
```

例如，將記錄器等級設定為 info。

#### Gitpod 設定

1. 點擊下面的按鈕在 Gitpod 中開啟此專案。

2. 這將在您的瀏覽器中開啟一個完全配置的工作區，所有必要的依賴項都已安裝。

[![在 Gitpod 中開啟](https://gitpod.io/button/open-in-gitpod.svg)](https://gitpod.io/#https://github.com/calcom/cal.com)

#### 手動設定

1. 在 `.env` 檔案中配置環境變數。用適用值替換 `<user>`、`<pass>`、`<db-host>` 和 `<db-port>`

   ```
   DATABASE_URL='postgresql://<user>:<pass>@<db-host>:<db-port>'
   ```

   <details>
   <summary>如果您不知道如何配置 DATABASE_URL，請按照這裡的步驟建立快速本地資料庫</summary>

   1. [下載](https://www.postgresql.org/download/) 並在本機安裝 postgres (如果您還沒有安裝)。

   2. 執行 `createDB <DB name>` 建立您自己的本地資料庫

   3. 現在使用您建立的資料庫開啟您的 psql shell：`psql -h localhost -U postgres -d <DB name>`

   4. 在 psql shell 中執行 `\conninfo`。您將獲得以下資訊。
      ![image](https://user-images.githubusercontent.com/39329182/236612291-51d87f69-6dc1-4a23-bf4d-1ca1754e0a35.png)

   5. 現在提取所有資訊並新增到您的 DATABASE_URL。URL 看起來會像這樣
      `postgresql://postgres:postgres@localhost:5432/Your-DB-Name`。連接埠是可配置的，不必是 5432。

   </details>

   如果您不想建立本地資料庫。那麼您也可以考慮使用像 railway.app、Northflank 或 render 這樣的服務。

   - [使用 railway.app 設定 postgres DB](https://docs.railway.app/guides/postgresql)
   - [使用 Northflank 設定 postgres DB](https://northflank.com/guides/deploy-postgres-database-on-northflank)
   - [使用 render 設定 postgres DB](https://render.com/docs/databases)

1. 從 `.env` 複製並貼上您的 `DATABASE_URL` 到 `.env.appStore`。

1. 使用 Prisma schema 設定資料庫 (位於 `packages/prisma/schema.prisma`)

   在開發環境中，運行：

   ```sh
   yarn workspace @calcom/prisma db-migrate
   ```

   在生產環境中，運行：

   ```sh
   yarn workspace @calcom/prisma db-deploy
   ```

1. 運行 [mailhog](https://github.com/mailhog/MailHog) 以在開發期間查看發送的電子郵件

   > **_注意：_** 當 `E2E_TEST_MAILHOG_ENABLED` 為 "1" 時需要

   ```sh
   docker pull mailhog/mailhog
   docker run -d -p 8025:8025 -p 1025:1025 mailhog/mailhog
   ```

1. 運行 (在開發模式中)

   ```sh
   yarn dev
   ```

#### 設定您的第一個用戶

##### 方法 1

1. 開啟 [Prisma Studio](https://prisma.io/studio) 以查看或修改資料庫內容：

   ```sh
   yarn db-studio
   ```

1. 點擊 `User` 模型以新增用戶記錄。
1. 填寫 `email`、`username`、`password` 欄位，並將 `metadata` 設定為空 `{}` (記得使用 [BCrypt](https://bcrypt-generator.com/) 加密您的密碼)，然後點擊 `Save 1 Record` 建立您的第一個用戶。
   > 新用戶預設設定為 `TRIAL` 計劃。您可能需要在 `packages/prisma/schema.prisma` 檔案中根據您的需求調整此行為。
1. 在瀏覽器中開啟 [http://localhost:3000](http://localhost:3000) 並使用您剛建立的第一個用戶登入。

##### 方法 2

運行以下命令為本地資料庫播種

```sh
cd packages/prisma
yarn db-seed
```

上述命令將使用虛擬用戶填充本地資料庫。

### E2E 測試

確保將環境變數 `NEXTAUTH_URL` 設定為正確的值。如果您在本機運行，如 `.env.example` 中的文件所述，該值應為 `http://localhost:3000`。

```sh
# 在終端機中直接運行：
yarn test-e2e

# 要開啟最後的 HTML 報告，請運行：
yarn playwright show-report test-results/reports/playwright-html-report
```

#### 解決問題

##### E2E 測試瀏覽器未安裝

運行 `npx playwright install` 下載測試瀏覽器並解決運行 `yarn test-e2e` 時出現的以下錯誤：

```
Executable doesn't exist at /Users/alice/Library/Caches/ms-playwright/chromium-1048/chrome-mac/Chromium.app/Contents/MacOS/Chromium
```

### 從較早版本升級

1. 拉取當前版本：

   ```sh
   git pull
   ```

1. 檢查依賴項是否已新增/更新/移除

   ```sh
   yarn
   ```

1. 運行以下<b>其中一個</b>命令來應用資料庫遷移：

   在開發環境中，運行：

   ```sh
   yarn workspace @calcom/prisma db-migrate
   ```

   (在某些情況下，這可能會清除您的開發資料庫)

   在生產環境中，運行：

   ```sh
   yarn workspace @calcom/prisma db-deploy
   ```

1. 檢查 `.env` 變數的變更

   ```sh
   yarn predev
   ```

1. 啟動伺服器。在開發環境中，只需執行：

   ```sh
   yarn dev
   ```

   對於生產版本，例如運行：

   ```sh
   yarn build
   yarn start
   ```

1. 享受新版本。
<!-- 部署 -->

## 部署

### Docker

**官方支援**：我們團隊將開始正式支援此儲存庫中的 Dockerfile 和 docker-compose 資源。

**重要**：Cal.com **不會** 支援使用這些 Docker 資源的安裝。雖然我們提供並維護 Docker 配置，但對 Docker 基礎安裝的支援由用戶負責。

此映像可以在 DockerHub 上找到：[https://hub.docker.com/r/calcom/cal.com](https://hub.docker.com/r/calcom/cal.com)。

**ARM 用戶注意**：使用 {version}-arm 後綴來拉取映像。例如：`docker pull calcom/cal.com:v5.6.19-arm`。

#### 要求

確保在伺服器/系統上安裝了 `docker` 和 `docker compose`。大多數 Docker 工具都會安裝這兩者，包括 Docker Desktop 和 Rancher Desktop。

注意：根據 Docker 文件，`docker compose`（沒有連字號）現在是使用 docker-compose 的主要方法。

#### (大多數用戶) 使用 Docker Compose 運行 Cal.com

如果您正在評估 Cal.com 或運行幾乎沒有修改的版本，這個選項適合您。

1. 複製 calcom/cal.com

   ```bash
   git clone --recursive https://github.com/calcom/cal.com.git
   ```

2. 進入目錄

   ```bash
   cd cal.com
   ```

3. 準備您的配置：將 `.env.example` 重新命名為 `.env`，然後更新 `.env`

   ```bash
   cp .env.example .env
   ```

   大多數配置可以保持原樣，但有關配置選項，請參閱下面的 [重要運行時變數](#important-run-time-variables)。

   **推播通知 (VAPID 金鑰)**
   如果您看到類似以下的錯誤：

   ```
   Error: No key set vapidDetails.publicKey
   ```

   這表示您的 Web Push 環境變數遺失。
   您必須產生並設定 `NEXT_PUBLIC_VAPID_PUBLIC_KEY` 和 `VAPID_PRIVATE_KEY`。

   使用以下命令產生它們：

   ```bash
   npx web-push generate-vapid-keys
   ```

   然後更新您的 `.env` 檔案：

   ```env
   NEXT_PUBLIC_VAPID_PUBLIC_KEY=your_public_key_here
   VAPID_PRIVATE_KEY=your_private_key_here
   ```

   **不要** 將真實金鑰提交到 `.env.example` —— 只能是占位符。

   更新您 .env 檔案中的適當值，然後繼續。

4. (可選) 透過運行以下命令預先拉取映像：

   ```bash
   docker compose pull
   ```

   這將使用 docker-compose.yaml 檔案中 `image:` 指定的預設映像位置。

   注意：為了協助支援，預設使用 Scarf.sh 作為下載指標的註冊表代理。

5. 透過 docker compose 啟動 Cal.com

   (大多數基本用戶，以及首次運行) 要運行完整堆疊，包括本地 Postgres 資料庫、Cal.com 網頁應用程式和 Prisma Studio：

   ```bash
   docker compose up -d
   ```

   要針對遠端資料庫運行 Cal.com 網頁應用程式和 Prisma Studio，請確保 DATABASE_URL 已配置為可用資料庫並運行：

   ```bash
   docker compose up -d calcom studio
   ```

   要僅運行 Cal.com 網頁應用程式，請確保 DATABASE_URL 已配置為可用資料庫並運行：

   ```bash
   docker compose up -d calcom
   ```

   **注意：要以附加模式運行以進行除錯，請從您想要的運行命令中移除 `-d`。**

6. 在瀏覽器中開啟 [http://localhost:3000](http://localhost:3000)，或您定義的 NEXT_PUBLIC_WEBAPP_URL。首次運行 Cal.com 時，設定精靈將初始化。定義您的第一個用戶，您就可以開始使用了！

#### 更新 Cal.com

1. 停止 Cal.com 堆疊

   ```bash
   docker compose down
   ```

2. 拉取最新變更

   ```bash
   docker compose pull
   ```

3. 視需要更新環境變數。
4. 重新啟動 Cal.com 堆疊

   ```bash
   docker compose up -d
   ```

#### (Advanced users) Build and Run Cal.com

1. Clone calcom/docker.

   ```bash
   git clone https://github.com/calcom/cal.com.git calcom-docker
   ```

2. Change into the directory

   ```bash
   cd calcom-docker
   ```

3. Update the calcom submodule. This project depends on the Cal.com source code, which is included here as a Git submodule. To make sure you get everything you need, update the submodule with the command below.

   ```bash
   git submodule update --remote --init
   ```

   Note: DO NOT use recursive submodule update, otherwise you will receive a git authentication error.

4. Rename `.env.example` to `.env` and then update `.env`

   For configuration options see [Build-time variables](#build-time-variables) below. Update the appropriate values in your .env file, then proceed.

5. Build the Cal.com docker image:

   Note: Due to application configuration requirements, an available database is currently required during the build process.

   a) If hosting elsewhere, configure the `DATABASE_URL` in the .env file, and skip the next step

   b) If a local or temporary database is required, start a local database via docker compose.

   ```bash
   docker compose up -d database
   ```

6. Build Cal.com via docker compose (DOCKER_BUILDKIT=0 must be provided to allow a network bridge to be used at build time. This requirement will be removed in the future)

   ```bash
   DOCKER_BUILDKIT=0 docker compose build calcom
   ```

7. Start Cal.com via docker compose

   (Most basic users, and for First Run) To run the complete stack, which includes a local Postgres database, Cal.com web app, and Prisma Studio:

   ```bash
   docker compose up -d
   ```

   To run Cal.com web app and Prisma Studio against a remote database, ensure that DATABASE_URL is configured for an available database and run:

   ```bash
   docker compose up -d calcom studio
   ```

   To run only the Cal.com web app, ensure that DATABASE_URL is configured for an available database and run:

   ```bash
   docker compose up -d calcom
   ```

   **Note: to run in attached mode for debugging, remove `-d` from your desired run command.**

8. Open a browser to [http://localhost:3000](http://localhost:3000), or your defined NEXT_PUBLIC_WEBAPP_URL. The first time you run Cal.com, a setup wizard will initialize. Define your first user, and you're ready to go!

#### Configuration

##### Important Run-time variables

These variables must also be provided at runtime

| Variable                | Description                                                                                                                                                                      | Required | Default                                                             |
| ----------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------- | ------------------------------------------------------------------- |
| DATABASE_URL            | database url with credentials - if using a connection pooler, this setting should point there                                                                                    | required | `postgresql://unicorn_user:magical_password@database:5432/calendso` |
| CALCOM_LICENSE_KEY      | Enterprise License Key                                                                                                                                                           | optional |                                                                     |
| NEXT_PUBLIC_WEBAPP_URL  | Base URL of the site. NOTE: if this value differs from the value used at build-time, there will be a slight delay during container start (to update the statically built files). | optional | `http://localhost:3000`                                             |
| NEXTAUTH_URL            | Location of the auth server. By default, this is the Cal.com docker instance itself.                                                                                             | optional | `{NEXT_PUBLIC_WEBAPP_URL}/api/auth`                                 |
| NEXTAUTH_SECRET         | must match build variable                                                                                                                                                        | required | `secret`                                                            |
| CALENDSO_ENCRYPTION_KEY | must match build variable                                                                                                                                                        | required | `secret`                                                            |

##### Build-time variables

If building the image yourself, these variables must be provided at the time of the docker build, and can be provided by updating the .env file. Currently, if you require changes to these variables, you must follow the instructions to build and publish your own image.

Updating these variables is not required for evaluation, but is required for running in production. Instructions for generating variables can be found in the [Cal.com instructions](https://github.com/calcom/cal.com)

| Variable                               | Description                                                                                                                                | Required | Default                                                             |
| -------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------ | -------- | ------------------------------------------------------------------- |
| DATABASE_URL                           | database url with credentials - if using a connection pooler, this setting should point there                                              | required | `postgresql://unicorn_user:magical_password@database:5432/calendso` |
| MAX_OLD_SPACE_SIZE                     | Needed for Nodejs/NPM build options                                                                                                        | required | 4096                                                                |
| NEXT_PUBLIC_LICENSE_CONSENT            | license consent - true/false                                                                                                               | required |                                                                     |
| NEXTAUTH_SECRET                        | Cookie encryption key                                                                                                                      | required | `secret`                                                            |
| CALENDSO_ENCRYPTION_KEY                | Authentication encryption key                                                                                                              | required | `secret`                                                            |
| NEXT_PUBLIC_WEBAPP_URL                 | Base URL injected into static files                                                                                                        | optional | `http://localhost:3000`                                             |
| NEXT_PUBLIC_WEBSITE_TERMS_URL          | custom URL for terms and conditions website                                                                                                | optional | `https://cal.com/terms`                                             |
| NEXT_PUBLIC_WEBSITE_PRIVACY_POLICY_URL | custom URL for privacy policy website                                                                                                      | optional | `https://cal.com/privacy`                                           |
| NEXT_PUBLIC_API_V2_URL                 | URL for the v2 API, only required for custom integrations or custom booking experiences using [Cal.com Platform](https://cal.com/platform) | optional |                                                                     |
| CALCOM_TELEMETRY_DISABLED              | Allow Cal.com to collect anonymous usage data (set to `1` to disable)                                                                      | optional |                                                                     |
| NEXT_PUBLIC_SINGLE_ORG_SLUG            | Required if ORGANIZATIONS_ENABLED is true                                                                                                  | optional |                                                                     |
| ORGANIZATIONS_ENABLED                  | Used for Enterprise or Organizations plan                                                                                                  | optional |                                                                     |

#### Troubleshooting

##### SSL edge termination

If running behind a load balancer which handles SSL certificates, you will need to add the environmental variable `NODE_TLS_REJECT_UNAUTHORIZED=0` to prevent requests from being rejected. Only do this if you know what you are doing and trust the services/load-balancers directing traffic to your service.

##### Failed to commit changes: Invalid 'prisma.user.create()'

Certain versions may have trouble creating a user if the field `metadata` is empty. Using an empty json object `{}` as the field value should resolve this issue. Also, the `id` field will autoincrement, so you may also try leaving the value of `id` as empty.

##### CLIENT_FETCH_ERROR

If you experience this error, it may be the way the default Auth callback in the server is using the WEBAPP_URL as a base url. The container does not necessarily have access to the same DNS as your local machine, and therefor needs to be configured to resolve to itself. You may be able to correct this by configuring `NEXTAUTH_URL=http://localhost:3000/api/auth`, to help the backend loop back to itself.

```
docker-calcom-1  | @calcom/web:start: [next-auth][error][CLIENT_FETCH_ERROR]
docker-calcom-1  | @calcom/web:start: https://next-auth.js.org/errors#client_fetch_error request to http://testing.localhost:3000/api/auth/session failed, reason: getaddrinfo ENOTFOUND testing.localhost {
docker-calcom-1  | @calcom/web:start:   error: {
docker-calcom-1  | @calcom/web:start:     message: 'request to http://testing.localhost:3000/api/auth/session failed, reason: getaddrinfo ENOTFOUND testing.localhost',
docker-calcom-1  | @calcom/web:start:     stack: 'FetchError: request to http://testing.localhost:3000/api/auth/session failed, reason: getaddrinfo ENOTFOUND testing.localhost\n' +
docker-calcom-1  | @calcom/web:start:       '    at ClientRequest.<anonymous> (/calcom/node_modules/next/dist/compiled/node-fetch/index.js:1:65756)\n' +
docker-calcom-1  | @calcom/web:start:       '    at ClientRequest.emit (node:events:513:28)\n' +
docker-calcom-1  | @calcom/web:start:       '    at ClientRequest.emit (node:domain:489:12)\n' +
docker-calcom-1  | @calcom/web:start:       '    at Socket.socketErrorListener (node:_http_client:494:9)\n' +
docker-calcom-1  | @calcom/web:start:       '    at Socket.emit (node:events:513:28)\n' +
docker-calcom-1  | @calcom/web:start:       '    at Socket.emit (node:domain:489:12)\n' +
docker-calcom-1  | @calcom/web:start:       '    at emitErrorNT (node:internal/streams/destroy:157:8)\n' +
docker-calcom-1  | @calcom/web:start:       '    at emitErrorCloseNT (node:internal/streams/destroy:122:3)\n' +
docker-calcom-1  | @calcom/web:start:       '    at processTicksAndRejections (node:internal/process/task_queues:83:21)',
docker-calcom-1  | @calcom/web:start:     name: 'FetchError'
docker-calcom-1  | @calcom/web:start:   },
docker-calcom-1  | @calcom/web:start:   url: 'http://testing.localhost:3000/api/auth/session',
docker-calcom-1  | @calcom/web:start:   message: 'request to http://testing.localhost:3000/api/auth/session failed, reason: getaddrinfo ENOTFOUND testing.localhost'
docker-calcom-1  | @calcom/web:start: }
```

<img referrerpolicy="no-referrer-when-downgrade" src="https://static.scarf.sh/a.png?x-pxid=81cda9f7-a102-453b-ac01-51c35650bd70" />

### Railway

[![Deploy on Railway](https://railway.app/button.svg)](https://railway.app/new/template/cal)

You can deploy Cal.com on [Railway](https://railway.app) using the button above. The team at Railway also have a [detailed blog post](https://blog.railway.app/p/calendso) on deploying Cal.com on their platform.

### Northflank

[![Deploy on Northflank](https://assets.northflank.com/deploy_to_northflank_smm_36700fb050.svg)](https://northflank.com/stacks/deploy-calcom)

You can deploy Cal.com on [Northflank](https://northflank.com) using the button above. The team at Northflank also have a [detailed blog post](https://northflank.com/guides/deploy-calcom-with-northflank) on deploying Cal.com on their platform.

### Vercel

Currently Vercel Pro Plan is required to be able to Deploy this application with Vercel, due to limitations on the number of serverless functions on the free plan.

[![Deploy with Vercel](https://vercel.com/button)](https://vercel.com/new/clone?repository-url=https%3A%2F%2Fgithub.com%2Fcalcom%2Fcal.com&env=DATABASE_URL,NEXT_PUBLIC_WEBAPP_URL,NEXTAUTH_URL,NEXTAUTH_SECRET,CRON_API_KEY,CALENDSO_ENCRYPTION_KEY&envDescription=See%20all%20available%20env%20vars&envLink=https%3A%2F%2Fgithub.com%2Fcalcom%2Fcal.com%2Fblob%2Fmain%2F.env.example&project-name=cal&repo-name=cal.com&build-command=cd%20../..%20%26%26%20yarn%20build&root-directory=apps%2Fweb%2F)

### Render

[![Deploy to Render](https://render.com/images/deploy-to-render-button.svg)](https://render.com/deploy?repo=https://github.com/calcom/docker)

### Elestio

[![Deploy on Elestio](https://elest.io/images/logos/deploy-to-elestio-btn.png)](https://elest.io/open-source/cal.com)

<!-- 路線圖 -->

## 路線圖

<a href="https://cal.com/roadmap"><img src="https://user-images.githubusercontent.com/8019099/176388295-25081ca4-207e-4468-8079-37b195fa8e59.png" alt="Cal.com 路線圖" /></a>

請參閱 [路線圖專案](https://cal.com/roadmap) 以獲取建議功能列表 (以及已知問題)。您可以更改視圖以查看計劃的標記版本。

<!-- 授權 -->

## 授權

Cal.com, Inc. 是一家商業開源公司，這意味著此開源儲存庫的某些部分需要商業授權。這個概念稱為 "Open Core"，其中核心技術 (99%) 完全開源，根據 [AGPLv3](https://opensource.org/license/agpl-v3) 授權，最後 1% 涵蓋在商業授權下 (["/ee" 企業版](https://github.com/calcom/cal.com/tree/main/packages/features/ee))，我們相信這對於需要企業功能的大型組織來說完全相關。企業功能由 Cal.com, Inc. 的核心工程團隊建立，他們是全職聘用的。您可以在 https://cal.com/open 上找到他們的薪酬。

> [!NOTE]
> 我們的理念很簡單，所有 "Singleplayer APIs" 都在 AGPLv3 下開源。所有商業 "Multiplayer APIs" 都在商業授權下。

|                                   | AGPLv3 | EE  |
| --------------------------------- | ------ | --- |
| 商業用途的自託管                 | ✅     | ✅  |
| 私有複製                         | ✅     | ✅  |
| 公開分支                         | ✅     | ✅  |
| 需要 CLA                          | ✅     | ✅  |
| 官方支援                          | ❌     | ✅  |
| 私有衍生作品                     | ❌     | ✅  |
| SSO                              | ❌     | ✅  |
| 管理面板                         | ❌     | ✅  |
| 模擬                             | ❌     | ✅  |
| 受管理活動類型                   | ❌     | ✅  |
| 組織                             | ❌     | ✅  |
| 付款                             | ❌     | ✅  |
| 平台                             | ❌     | ✅  |
| 團隊                             | ❌     | ✅  |
| 用戶                             | ❌     | ✅  |
| 視訊                             | ❌     | ✅  |
| 工作流程                         | ❌     | ✅  |

> [!TIP]
> 我們與社群密切合作，並總是歡迎關於什麼應該開源以及什麼可以商業化的回饋。這個列表並非一成不變，我們過去曾將某些東西從商業移到開源。如果您覺得有什麼不對勁，請開啟 [討論](https://github.com/calcom/cal.com/discussions)。

## Repo Activity

<img width="100%" src="https://repobeats.axiom.co/api/embed/6bfca2f20f39738048b6e70ca205efde46352c3d.svg" />

<!-- 貢獻 -->

## 貢獻

請參閱我們的 [貢獻指南](/CONTRIBUTING.md)。

### 好的首次問題

我們有一個 [需要幫助](https://github.com/calcom/cal.com/issues?q=is:issue+is:open+label:%22%F0%9F%99%8B%F0%9F%8F%BB%E2%80%8D%E2%99%82%EF%B8%8Fhelp+wanted%22) 的列表，其中包含範圍相對有限的小功能和錯誤。這是開始參與、獲得經驗並熟悉我們貢獻過程的好地方。

<!-- BOUNTIES -->

### Bounties

<a href="https://console.algora.io/org/cal/bounties?status=open">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://console.algora.io/api/og/cal/bounties.png?p=0&status=open&theme=dark">
    <img alt="Bounties of cal" src="https://console.algora.io/api/og/cal/bounties.png?p=0&status=open&theme=light">
  </picture>
</a>

<!-- CONTRIBUTORS -->

### Contributors

<a href="https://github.com/calcom/cal.com/graphs/contributors">
  <img src="https://contrib.rocks/image?repo=calcom/cal.com" />
</a>

<!-- TRANSLATIONS -->

### Translations

Don't code but still want to contribute? Join our [Discussions](https://github.com/calcom/cal.com/discussions) and join the [#Translate channel](https://github.com/calcom/cal.com/discussions/categories/translations) and let us know what language you want to translate.

![ar translation](https://img.shields.io/badge/dynamic/json?color=blue&label=ar&style=flat&logo=crowdin&query=%24.progress.0.data.translationProgress&url=https%3A%2F%2Fbadges.awesome-crowdin.com%2Fstats-200011276-1.json) ![bg translation](https://img.shields.io/badge/dynamic/json?color=blue&label=bg&style=flat&logo=crowdin&query=%24.progress.1.data.translationProgress&url=https%3A%2F%2Fbadges.awesome-crowdin.com%2Fstats-200011276-1.json) ![cs translation](https://img.shields.io/badge/dynamic/json?color=blue&label=cs&style=flat&logo=crowdin&query=%24.progress.2.data.translationProgress&url=https%3A%2F%2Fbadges.awesome-crowdin.com%2Fstats-200011276-1.json) ![de translation](https://img.shields.io/badge/dynamic/json?color=blue&label=de&style=flat&logo=crowdin&query=%24.progress.3.data.translationProgress&url=https%3A%2F%2Fbadges.awesome-crowdin.com%2Fstats-200011276-1.json) ![el translation](https://img.shields.io/badge/dynamic/json?color=blue&label=el&style=flat&logo=crowdin&query=%24.progress.4.data.translationProgress&url=https%3A%2F%2Fbadges.awesome-crowdin.com%2Fstats-200011276-1.json) ![en translation](https://img.shields.io/badge/dynamic/json?color=blue&label=en&style=flat&logo=crowdin&query=%24.progress.5.data.translationProgress&url=https%3A%2F%2Fbadges.awesome-crowdin.com%2Fstats-200011276-1.json) ![es translation](https://img.shields.io/badge/dynamic/json?color=blue&label=es&style=flat&logo=crowdin&query=%24.progress.6.data.translationProgress&url=https%3A%2F%2Fbadges.awesome-crowdin.com%2Fstats-200011276-1.json) ![es-419 translation](https://img.shields.io/badge/dynamic/json?color=blue&label=es-419&style=flat&logo=crowdin&query=%24.progress.7.data.translationProgress&url=https%3A%2F%2Fbadges.awesome-crowdin.com%2Fstats-200011276-1.json) ![fr translation](https://img.shields.io/badge/dynamic/json?color=blue&label=fr&style=flat&logo=crowdin&query=%24.progress.8.data.translationProgress&url=https%3A%2F%2Fbadges.awesome-crowdin.com%2Fstats-200011276-1.json) ![he translation](https://img.shields.io/badge/dynamic/json?color=blue&label=he&style=flat&logo=crowdin&query=%24.progress.9.data.translationProgress&url=https%3A%2F%2Fbadges.awesome-crowdin.com%2Fstats-200011276-1.json) ![hu translation](https://img.shields.io/badge/dynamic/json?color=blue&label=hu&style=flat&logo=crowdin&query=%24.progress.10.data.translationProgress&url=https%3A%2F%2Fbadges.awesome-crowdin.com%2Fstats-200011276-1.json) ![it translation](https://img.shields.io/badge/dynamic/json?color=blue&label=it&style=flat&logo=crowdin&query=%24.progress.11.data.translationProgress&url=https%3A%2F%2Fbadges.awesome-crowdin.com%2Fstats-200011276-1.json) ![ja translation](https://img.shields.io/badge/dynamic/json?color=blue&label=ja&style=flat&logo=crowdin&query=%24.progress.12.data.translationProgress&url=https%3A%2F%2Fbadges.awesome-crowdin.com%2Fstats-200011276-1.json) ![ko translation](https://img.shields.io/badge/dynamic/json?color=blue&label=ko&style=flat&logo=crowdin&query=%24.progress.13.data.translationProgress&url=https%3A%2F%2Fbadges.awesome-crowdin.com%2Fstats-200011276-1.json) ![nl translation](https://img.shields.io/badge/dynamic/json?color=blue&label=nl&style=flat&logo=crowdin&query=%24.progress.14.data.translationProgress&url=https%3A%2F%2Fbadges.awesome-crowdin.com%2Fstats-200011276-1.json) ![no translation](https://img.shields.io/badge/dynamic/json?color=blue&label=no&style=flat&logo=crowdin&query=%24.progress.15.data.translationProgress&url=https%3A%2F%2Fbadges.awesome-crowdin.com%2Fstats-200011276-1.json) ![pl translation](https://img.shields.io/badge/dynamic/json?color=blue&label=pl&style=flat&logo=crowdin&query=%24.progress.16.data.translationProgress&url=https%3A%2F%2Fbadges.awesome-crowdin.com%2Fstats-200011276-1.json) ![pt translation](https://img.shields.io/badge/dynamic/json?color=blue&label=pt&style=flat&logo=crowdin&query=%24.progress.17.data.translationProgress&url=https%3A%2F%2Fbadges.awesome-crowdin.com%2Fstats-200011276-1.json) ![pt-BR translation](https://img.shields.io/badge/dynamic/json?color=blue&label=pt-BR&style=flat&logo=crowdin&query=%24.progress.18.data.translationProgress&url=https%3A%2F%2Fbadges.awesome-crowdin.com%2Fstats-200011276-1.json) ![ro translation](https://img.shields.io/badge/dynamic/json?color=blue&label=ro&style=flat&logo=crowdin&query=%24.progress.19.data.translationProgress&url=https%3A%2F%2Fbadges.awesome-crowdin.com%2Fstats-200011276-1.json) ![ru translation](https://img.shields.io/badge/dynamic/json?color=blue&label=ru&style=flat&logo=crowdin&query=%24.progress.20.data.translationProgress&url=https%3A%2F%2Fbadges.awesome-crowdin.com%2Fstats-200011276-1.json) ![sr translation](https://img.shields.io/badge/dynamic/json?color=blue&label=sr&style=flat&logo=crowdin&query=%24.progress.21.data.translationProgress&url=https%3A%2F%2Fbadges.awesome-crowdin.com%2Fstats-200011276-1.json) ![sv translation](https://img.shields.io/badge/dynamic/json?color=blue&label=sv&style=flat&logo=crowdin&query=%24.progress.22.data.translationProgress&url=https%3A%2F%2Fbadges.awesome-crowdin.com%2Fstats-200011276-1.json) ![tr translation](https://img.shields.io/badge/dynamic/json?color=blue&label=tr&style=flat&logo=crowdin&query=%24.progress.23.data.translationProgress&url=https%3A%2F%2Fbadges.awesome-crowdin.com%2Fstats-200011276-1.json) ![uk translation](https://img.shields.io/badge/dynamic/json?color=blue&label=uk&style=flat&logo=crowdin&query=%24.progress.24.data.translationProgress&url=https%3A%2F%2Fbadges.awesome-crowdin.com%2Fstats-200011276-1.json) ![vi translation](https://img.shields.io/badge/dynamic/json?color=blue&label=vi&style=flat&logo=crowdin&query=%24.progress.25.data.translationProgress&url=https%3A%2F%2Fbadges.awesome-crowdin.com%2Fstats-200011276-1.json) ![zh-CN translation](https://img.shields.io/badge/dynamic/json?color=blue&label=zh-CN&style=flat&logo=crowdin&query=%24.progress.26.data.translationProgress&url=https%3A%2F%2Fbadges.awesome-crowdin.com%2Fstats-200011276-1.json) ![zh-TW translation](https://img.shields.io/badge/dynamic/json?color=blue&label=zh-TW&style=flat&logo=crowdin&query=%24.progress.27.data.translationProgress&url=https%3A%2F%2Fbadges.awesome-crowdin.com%2Fstats-200011276-1.json)

## Enabling Content Security Policy

- Set CSP_POLICY="non-strict" env variable, which enables [Strict CSP](https://web.dev/strict-csp/) except for unsafe-inline in style-src . If you have some custom changes in your instance, you might have to make some code change to make your instance CSP compatible. Right now it enables strict CSP only on login page and on other SSR pages it is enabled in Report only mode to detect possible issues. On, SSG pages it is still not supported.

## Single Org Mode

Refer to docs [here](./docs/self-hosting/guides/organization/single-organization-setup) for a detailed documentation with screenshots.

## Integrations

### Obtaining the Google API Credentials

1. Open [Google API Console](https://console.cloud.google.com/apis/dashboard). If you don't have a project in your Google Cloud subscription, you'll need to create one before proceeding further. Under Dashboard pane, select Enable APIS and Services.
2. In the search box, type calendar and select the Google Calendar API search result.
3. Enable the selected API.
4. Next, go to the [OAuth consent screen](https://console.cloud.google.com/apis/credentials/consent) from the side pane. Select the app type (Internal or External) and enter the basic app details on the first page.
5. In the second page on Scopes, select Add or Remove Scopes. Search for Calendar.event and select the scope with scope value `.../auth/calendar.events`, `.../auth/calendar.readonly` and select Update.
6. In the third page (Test Users), add the Google account(s) you'll be using. Make sure the details are correct on the last page of the wizard and your consent screen will be configured.
7. Now select [Credentials](https://console.cloud.google.com/apis/credentials) from the side pane and then select Create Credentials. Select the OAuth Client ID option.
8. Select Web Application as the Application Type.
9. Under Authorized redirect URI's, select Add URI and then add the URI `<Cal.com URL>/api/integrations/googlecalendar/callback` and `<Cal.com URL>/api/auth/callback/google` replacing Cal.com URL with the URI at which your application runs.
10. The key will be created and you will be redirected back to the Credentials page. Select the newly generated client ID under OAuth 2.0 Client IDs.
11. Select Download JSON. Copy the contents of this file and paste the entire JSON string in the `.env` file as the value for `GOOGLE_API_CREDENTIALS` key.

#### _Adding google calendar to Cal.com App Store_

After adding Google credentials, you can now Google Calendar App to the app store.
You can repopulate the App store by running

```
cd packages/prisma
yarn seed-app-store
```

You will need to complete a few more steps to activate Google Calendar App.
Make sure to complete section "Obtaining the Google API Credentials". After that do the
following

1. Add extra redirect URL `<Cal.com URL>/api/auth/callback/google`
1. Under 'OAuth consent screen', click "PUBLISH APP"

### Obtaining Microsoft Graph Client ID and Secret

1. Open [Azure App Registration](https://portal.azure.com/#blade/Microsoft_AAD_IAM/ActiveDirectoryMenuBlade/RegisteredApps) and select New registration
2. Name your application
3. Set **Who can use this application or access this API?** to **Accounts in any organizational directory (Any Azure AD directory - Multitenant)**
4. Set the **Web** redirect URI to `<Cal.com URL>/api/integrations/office365calendar/callback` replacing Cal.com URL with the URI at which your application runs.
5. Use **Application (client) ID** as the **MS_GRAPH_CLIENT_ID** attribute value in .env
6. Click **Certificates & secrets** create a new client secret and use the value as the **MS_GRAPH_CLIENT_SECRET** attribute

### Obtaining Zoom Client ID and Secret

1. Open [Zoom Marketplace](https://marketplace.zoom.us/) and sign in with your Zoom account.
2. On the upper right, click "Develop" => "Build App".
3. Select "General App" , click "Create".
4. Name your App.
5. Choose "User-managed app" for "Select how the app is managed".
6. De-select the option to publish the app on the Zoom App Marketplace, if asked.
7. Now copy the Client ID and Client Secret to your `.env` file into the `ZOOM_CLIENT_ID` and `ZOOM_CLIENT_SECRET` fields.
8. Set the "OAuth Redirect URL" under "OAuth Information" as `<Cal.com URL>/api/integrations/zoomvideo/callback` replacing Cal.com URL with the URI at which your application runs.
9. Also add the redirect URL given above as an allow list URL and enable "Subdomain check". Make sure, it says "saved" below the form.
10. You don't need to provide basic information about your app. Instead click on "Scopes" and then on "+ Add Scopes". On the left,
    1. click the category "Meeting" and check the scope `meeting:write:meeting`.
    2. click the category "User" and check the scope `user:read:settings`.
11. Click "Done".
12. You're good to go. Now you can easily add your Zoom integration in the Cal.com settings.

### Obtaining Daily API Credentials

1. Visit our [Daily.co Partnership Form](https://go.cal.com/daily) and enter your information
2. From within your dashboard, go to the [developers](https://dashboard.daily.co/developers) tab.
3. Copy your API key.
4. Now paste the API key to your `.env` file into the `DAILY_API_KEY` field in your `.env` file.
5. If you have the [Daily Scale Plan](https://daily.co/pricing) set the `DAILY_SCALE_PLAN` variable to `true` in order to use features like video recording.

### Obtaining Basecamp Client ID and Secret

1. Visit the [37 Signals Integrations Dashboard](launchpad.37signals.com/integrations) and sign in.
2. Register a new application by clicking the Register one now link.
3. Fill in your company details.
4. Select Basecamp 4 as the product to integrate with.
5. Set the Redirect URL for OAuth `<Cal.com URL>/api/integrations/basecamp3/callback` replacing Cal.com URL with the URI at which your application runs.
6. Click on done and copy the Client ID and secret into the `BASECAMP3_CLIENT_ID` and `BASECAMP3_CLIENT_SECRET` fields.
7. Set the `BASECAMP3_CLIENT_SECRET` env variable to `{your_domain} ({support_email})`.
   For example, `Cal.com (support@cal.com)`.

### Obtaining HubSpot Client ID and Secret

1. Open [HubSpot Developer](https://developer.hubspot.com/) and sign into your account, or create a new one.
2. From within the home of the Developer account page, go to "Manage apps".
3. Click "Create app" button top right.
4. Fill in any information you want in the "App info" tab
5. Go to tab "Auth"
6. Now copy the Client ID and Client Secret to your `.env` file into the `HUBSPOT_CLIENT_ID` and `HUBSPOT_CLIENT_SECRET` fields.
7. Set the Redirect URL for OAuth `<Cal.com URL>/api/integrations/hubspot/callback` replacing Cal.com URL with the URI at which your application runs.
8. In the "Scopes" section at the bottom of the page, make sure you select "Read" and "Write" for scope called `crm.objects.contacts`
9. Click the "Save" button at the bottom footer.
10. You're good to go. Now you can see any booking in Cal.com created as a meeting in HubSpot for your contacts.

### Obtaining Webex Client ID and Secret

[See Webex Readme](./packages/app-store/webex/)

### Obtaining ZohoCRM Client ID and Secret

1. Open [Zoho API Console](https://api-console.zoho.com/) and sign into your account, or create a new one.
2. From within the API console page, go to "Applications".
3. Click "ADD CLIENT" button top right and select "Server-based Applications".
4. Fill in any information you want in the "Client Details" tab
5. Go to tab "Client Secret" tab.
6. Now copy the Client ID and Client Secret to your `.env` file into the `ZOHOCRM_CLIENT_ID` and `ZOHOCRM_CLIENT_SECRET` fields.
7. Set the Redirect URL for OAuth `<Cal.com URL>/api/integrations/zohocrm/callback` replacing Cal.com URL with the URI at which your application runs.
8. In the "Settings" section check the "Multi-DC" option if you wish to use the same OAuth credentials for all data centers.
9. Click the "Save"/ "UPDATE" button at the bottom footer.
10. You're good to go. Now you can easily add your ZohoCRM integration in the Cal.com settings.

### Obtaining Zoho Calendar Client ID and Secret

[Follow these steps](./packages/app-store/zohocalendar/)

### Obtaining Zoho Bigin Client ID and Secret

[Follow these steps](./packages/app-store/zoho-bigin/)

### Obtaining Pipedrive Client ID and Secret

[Follow these steps](./packages/app-store/pipedrive-crm/)

## Workflows

### Setting up SendGrid for Email reminders

1. Create a SendGrid account (https://signup.sendgrid.com/)
2. Go to Settings -> API keys and create an API key
3. Copy API key to your `.env` file into the `SENDGRID_API_KEY` field
4. Go to Settings -> Sender Authentication and verify a single sender
5. Copy the verified E-Mail to your `.env` file into the `SENDGRID_EMAIL` field
6. Add your custom sender name to the `.env` file into the `NEXT_PUBLIC_SENDGRID_SENDER_NAME` field (fallback is Cal.com)

### Setting up Twilio for SMS reminders

1. Create a Twilio account (https://twilio.com/try-twilio)
2. Click ‘Get a Twilio phone number’
3. Copy Account SID to your `.env` file into the `TWILIO_SID` field
4. Copy Auth Token to your `.env` file into the `TWILIO_TOKEN` field
5. Copy your Twilio phone number to your `.env` file into the `TWILIO_PHONE_NUMBER` field
6. Add your own sender ID to the `.env` file into the `NEXT_PUBLIC_SENDER_ID` field (fallback is Cal.com)
7. Create a messaging service (Develop -> Messaging -> Services)
8. Choose any name for the messaging service
9. Click 'Add Senders'
10. Choose phone number as sender type
11. Add the listed phone number
12. Leave all other fields as they are
13. Complete setup and click ‘View my new Messaging Service’
14. Copy Messaging Service SID to your `.env` file into the `TWILIO_MESSAGING_SID` field
15. Create a verify service
16. Copy Verify Service SID to your `.env` file into the `TWILIO_VERIFY_SID` field

## Changesets

We use changesets to generate changelogs and publish public packages (packages with `private: true` are ignored).

An example of good readme is [atoms readme](https://github.com/calcom/cal.com/blob/main/packages/platform/atoms/README.md). Every public package must:

1. Follow semantic versioning when using changesets.
2. Mark breaking changes using `❗️Breaking change`

<!-- LICENSE -->

## License

Distributed under the [AGPLv3 License](https://github.com/calcom/cal.com/blob/main/LICENSE). See `LICENSE` for more information.

<!-- 致謝 -->

## 致謝

特別感謝這些令人驚嘆的專案，它們幫助為 Cal.com 提供動力：

- [Vercel](https://vercel.com/?utm_source=calend-so&utm_campaign=oss)
- [Next.js](https://nextjs.org/)
- [Day.js](https://day.js.org/)
- [Tailwind CSS](https://tailwindcss.com/)
- [Prisma](https://prisma.io/)

Cal.com 是一個 [開源創業公司](https://cal.com/open)，[Jitsu](https://github.com/jitsucom/jitsu) (一個開源的 Segment 替代方案) 幫助我們追蹤大部分使用指標。

## RWA Nexus 自訂更新 (2026-01-11)

### 網域遷移
- 從 `cal.defintek.io` 遷移至 `cal.rwa.nexus`
- 伺服器從 192.168.1.114 遷移至 192.168.1.105

### 品牌更新
- 更新 Logo 和 Icon 為 RWA Nexus 品牌
- 品牌檔案位於 `/branding/` 目錄

### 法律頁面
新增法律頁面（位於 `/legal/`）：
- 隱私權政策：`/legal/privacy-policy.html`
- 免責聲明：`/legal/disclaimer.html`
- 使用條款：`/legal/terms-of-use.html`

### UI 客製化
透過 Nginx sub_filter 隱藏以下元素：
- 側邊欄卡片
- Cal.com 版權資訊
- 路由表單、工作流程、洞察導航連結
- 部分下拉選單項目（不在辦公室、加入社群等）

### Docker 配置更新
- `docker-compose.yml` - 更新環境變數和品牌掛載
- `.env` - 更新網域相關設定
- `nginx/nginx.conf` - 新增法律頁面路由和 CSS 注入
