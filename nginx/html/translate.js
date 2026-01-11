(function(){
  var translations = {
    "Welcome back": "歡迎回來",
    "Sign in with Google": "使用 Google 登入",
    "Continue with Google": "使用 Google 繼續",
    "or": "或",
    "Email address": "電子郵件地址",
    "Password": "密碼",
    "Forgot?": "忘記密碼？",
    "Sign in": "登入",
    "Don't have an account?": "還沒有帳號？",
    "Create an account": "建立帳號",
    "Sign up": "註冊",
    "Event Types": "活動類型",
    "Bookings": "預約",
    "Availability": "開放時間",
    "Teams": "團隊",
    "Apps": "應用程式",
    "Settings": "設定",
    "Workflows": "工作流程",
    "Routing Forms": "路由表單",
    "Insights": "洞察",
    "Help": "幫助",
    "View profile": "檢視個人資料",
    "Manage calendars": "管理日曆",
    "Logout": "登出",
    "Log out": "登出",
    "Profile": "個人資料",
    "General": "一般",
    "Security": "安全",
    "Calendars": "日曆",
    "Appearance": "外觀",
    "Conferencing": "視訊會議",
    "Developer": "開發者",
    "Billing": "帳單",
    "Admin": "管理員",
    "No upcoming bookings": "沒有即將到來的預約",
    "See all bookings": "查看所有預約",
    "Upcoming": "即將到來",
    "Recurring": "重複",
    "Past": "過去",
    "Cancelled": "已取消",
    "Unconfirmed": "未確認",
    "minutes": "分鐘",
    "min": "分鐘",
    "hour": "小時",
    "hours": "小時",
    "day": "天",
    "days": "天",
    "week": "週",
    "weeks": "週",
    "New Event Type": "新活動類型",
    "Create your first event type": "建立您的第一個活動類型",
    "Event name": "活動名稱",
    "URL": "網址",
    "Description": "描述",
    "Duration": "時長",
    "Location": "地點",
    "Create": "建立",
    "Cancel": "取消",
    "Save": "儲存",
    "Update": "更新",
    "Delete": "刪除",
    "Edit": "編輯",
    "Copy link": "複製連結",
    "Preview": "預覽",
    "Duplicate": "複製",
    "Add to website": "加入網站",
    "Share": "分享",
    "Show password": "顯示密碼",
    "Hide password": "隱藏密碼",
    "Enter your email address": "輸入您的電子郵件地址",
    "Enter your password": "輸入您的密碼",
    "Remember me": "記住我",
    "Add this app to your home screen for faster access and improved experience.": "將此應用程式加入主畫面以獲得更快速的存取和更好的體驗。",
    "Dismiss": "關閉",
    "Install": "安裝"
  };

  function translateText(node) {
    if (node.nodeType === 3) {
      var text = node.textContent.trim();
      if (translations[text]) {
        node.textContent = node.textContent.replace(text, translations[text]);
      }
    } else if (node.nodeType === 1) {
      if (node.placeholder && translations[node.placeholder]) {
        node.placeholder = translations[node.placeholder];
      }
      if (node.getAttribute && node.getAttribute("aria-label")) {
        var label = node.getAttribute("aria-label");
        if (translations[label]) {
          node.setAttribute("aria-label", translations[label]);
        }
      }
      for (var i = 0; i < node.childNodes.length; i++) {
        translateText(node.childNodes[i]);
      }
    }
  }

  function translatePage() {
    document.title = "Cal - Calendly-like";
    translateText(document.body);
  }

  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", translatePage);
  } else {
    translatePage();
  }
  
  var observer = new MutationObserver(function(mutations) {
    mutations.forEach(function(mutation) {
      mutation.addedNodes.forEach(function(node) {
        if (node.nodeType === 1) translateText(node);
      });
    });
    document.title = "Cal - Calendly-like";
  });
  observer.observe(document.body || document.documentElement, { childList: true, subtree: true });
  setInterval(translatePage, 500);
})();
