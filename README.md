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

## 關於專案

這是 Cal.com 的自訂分支，針對 RWA Nexus 進行了以下修改：

### 🌐 自訂功能

| 功能 | 說明 |
|------|------|
| **繁體中文介面** | 透過 Nginx sub_filter 注入翻譯 JavaScript |
| **自訂品牌** | RWA Nexus 標誌和圖示 |
| **法律頁面** | 隱私權政策、免責聲明、使用條款 |
| **簡化介面** | 移除不需要的導航項目和選單選項 |
| **固定標題** | 瀏覽器標籤顯示 "Cal - Calendly-like" |

### 🔧 技術實作

#### Nginx Sub_filter 配置
```nginx
# 注入 CSS 隱藏不需要的 UI 元素
sub_filter "</head>" "<style>
  aside a[href*=\"/workflows\"] { display: none !important; }
  aside a[href*=\"/insights\"] { display: none !important; }
  aside a[href*=\"/teams\"] { display: none !important; }
  aside small { display: none !important; }
</style></head>";

# 注入固定頁尾
sub_filter "</body>" "<div style=\"position: fixed; bottom: 0;...\">
  © 2026 RWA Nexus Cal | 隱私權政策 免責聲明 使用條款
</div></body>";
```

### 📁 檔案結構

```
cal.com/
├── docker-compose.yml      # Docker 編排配置
├── nginx/
│   └── nginx.conf          # Nginx 反向代理 + sub_filter
├── branding/
│   ├── logo.svg            # RWA Nexus 標誌
│   ├── icon.svg            # 網站圖示
│   └── translate.js        # 翻譯腳本（備用）
├── legal/
│   ├── privacy-policy.html # 隱私權政策
│   ├── disclaimer.html     # 免責聲明
│   └── terms-of-use.html   # 使用條款
└── .env                    # 環境變數
```

### 🚀 部署資訊

| 項目 | 值 |
|------|-----|
| 主機 | 192.168.1.105 |
| Port | 3055 |
| 網域 | cal.rwa.nexus |
| Docker 版本 | calcom/cal.com:v4.7.4 |
| 反向代理 | Nginx (Docker) + Apache (外部) |

### 📋 隱藏的 UI 元素

- 側邊欄：路由表單、工作流程、洞察、團隊
- 下拉選單：離開辦公室、進入社群、產品藍圖、幫助、下載桌面應用程式
- 底部版權資訊

### 🔄 更新記錄

- 2026-01-11: 添加繁體中文翻譯、簡化介面、固定瀏覽器標題
- 2026-01-10: 初始 Docker 部署配置

## 授權

本專案基於原始 Cal.com AGPLv3 授權。
