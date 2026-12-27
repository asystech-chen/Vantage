librewolf-footer = 有用的連結
pane-librewolf-title = Vantage
category-librewolf =
    .tooltiptext = about:config 更改，邏輯分組且易於訪問
vantage-update-heading = 更新
# 關於 Vantage
vantage-about-heading = 關於 Vantage
vantage-about-version = 版本 { $version }
vantage-about-update-checking = 正在檢查更新…
vantage-about-update-available = 發現新版本，前往官網下載
vantage-about-up-to-date = 已是最新版本

vantage-update-checkbox =
    .label = 自動檢查更新
vantage-theme-checkbox =
    .label = 啟用 Vantage 主題
vantage-theme-description = 為瀏覽器啟用 Vantage 的藍綠配色與圓角工具列、分頁。切換後立即生效；使用第三方主題時自動讓位，不會修改你的 userChrome.css。

vantage-update-description = 啟動時自動檢查 Vantage 是否有新版本。發現新版本時會在視窗頂部顯示通知，但不會自動安裝更新。

vantage-ai-heading = AI 側邊欄
vantage-ai-checkbox =
    .label = 啟用側欄的 AI 聊天
vantage-ai-description = 啟用後，您可以在瀏覽器側邊欄中使用 AI 聊天助手。此功能將在側邊欄面板中載入第三方 AI 服務。
vantage-ai-sidebar-checkbox =
    .label = 顯示新版側欄
vantage-ai-sidebar-description = 啟用後：可快速使用書籤、手機上的分頁、AI 聊天機器人等內容，無需分心於其他介面。停用後：新側欄不再顯示；勾選「啟用側欄的 AI 聊天」時會自動重新顯示。

librewolf-header = Vantage 首選項
librewolf-warning-title = 注意！
librewolf-warning-description = 我們仔細選擇預設設定，專注於隱私和安全。更改這些設定時，請閱讀描述以瞭解這些更改的影響。
librewolf-general-heading = 瀏覽器行為
librewolf-extension-update-checkbox =
    .label = 自動更新附加元件
librewolf-sync-checkbox =
    .label = 啟用 Firefox 同步
librewolf-autocopy-checkbox =
    .label = 啟用中鍵貼上
librewolf-styling-checkbox =
    .label = 允許 userChrome.css 自定義
librewolf-network-heading = 網路
librewolf-ipv6-checkbox =
    .label = 啟用 IPv6
vantage-doh-checkbox =
    .label = 啟用 DNS over HTTPS（DoH）
vantage-doh-mode-label = DoH 模式：
vantage-doh-mode-fallback =
    .label = 優先（DoH 不可用時回退系統 DNS）
vantage-doh-mode-only =
    .label = 僅 DoH（不回退）
vantage-doh-description = 開啟後：DNS 查詢透過加密的 HTTPS 傳送至下方所選的 DNS 供應商解析（預設阿里 AliDNS）。DoH 不可用時自動回退系統 DNS，內網/VPN 存取不受影響。
vantage-doh-provider-label = DNS 供應商：
vantage-doh-provider-custom =
    .label = 自訂…
vantage-doh-custom-label = 自訂 DoH 網址：
librewolf-privacy-heading = 隱私
librewolf-webrtc-ip-checkbox =
    .label = 限制 WebRTC 本機 IP 暴露
librewolf-webrtc-ip-description = 限制 WebRTC 僅使用預設網路介面，防止洩露內網 IP 位址。
librewolf-font-vis-checkbox =
    .label = 限制字型可見性
librewolf-font-vis-description = 僅向網站暴露基礎系統字型，防止字型指紋追蹤。不影響網頁字型渲染效果。
vantage-insecure-field-warning-checkbox =
    .label = 在區域網路頁面也顯示「連線不安全」提示
vantage-insecure-field-warning-description = 預設只在公網 HTTP 頁面提示。開啟後，以 IP 或主機名稱存取的內網 HTTP 頁面也會顯示此提示。
vantage-enterprise-roots-checkbox =
    .label = 信任系統根憑證（本機/企業憑證）
vantage-enterprise-roots-description = 開啟後，瀏覽器使用作業系統憑證儲存區：由本機或內網安裝的自簽/代理根憑證簽發的站台憑證可正常通過驗證。變更後需重新啟動瀏覽器才會生效。
vantage-enterprise-roots-warning = 信任系統憑證儲存區也表示信任系統中安裝的任意根憑證，請只在確知來源時開啟。

librewolf-xorigin-ref-checkbox =
    .label = 限制跨域引用
librewolf-broken-heading = 指紋追蹤
librewolf-webgl-checkbox =
    .label = 啟用 WebGL
librewolf-rfp-checkbox =
    .label = 啟用防指紋追蹤
librewolf-letterboxing-checkbox =
    .label = 啟用 letterboxing
librewolf-security-heading = 安全
librewolf-ocsp-checkbox =
    .label = 強制執行 OCSP 硬失敗
librewolf-goog-safe-checkbox =
    .label = 啟用 Google 安全瀏覽
librewolf-goog-safe-download-checkbox =
    .label = 掃描下載
librewolf-extension-update-description = 無需手動干預即可保持擴充套件程式最新。這對您的安全很有利。
librewolf-extension-update-warning1 = 如果您不在每次更新前審查擴充套件程式的程式碼，應啟用此選項。
librewolf-ipv6-description = 允許 { -brand-short-name } 使用 IPv6 連線。
librewolf-ipv6-warning1 = 與其在瀏覽器中阻止 IPv6，我們建議在您的作業系統中啟用 IPv6 隱私擴充套件。
librewolf-ocsp-description = 如果無法執行 OCSP 檢查，則阻止連線到網站。
librewolf-ocsp-warning1 = 這樣會提高安全性，但當 OCSP 伺服器宕機時會導致故障。
librewolf-sync-description = 將資料與其它瀏覽器同步。需要重新啟動。
librewolf-tabs-heading = 分頁行為
librewolf-tabs-scroll-checkbox =
    .label = 滾輪切換分頁
librewolf-tabs-dblclick-checkbox =
    .label = 雙擊關閉分頁
librewolf-tabs-urlbar-checkbox =
    .label = 網址列輸入在新分頁開啟
librewolf-tabs-bookmarks-checkbox =
    .label = 書籤在新分頁開啟
librewolf-tabs-search-checkbox =
    .label = 搜尋在新分頁開啟
librewolf-tabs-ctrlTab-checkbox =
    .label = Ctrl+Tab 按最近使用排序
librewolf-tabs-unload-checkbox =
    .label = 記憶體不足時休眠不活躍分頁

librewolf-styling-description = 開啟後：可通過 userChrome.css 檔案自定義瀏覽器外觀（如修改工具列、分頁樣式等）。適合喜歡高度自定義的使用者。
librewolf-styling-warning1 = 關閉後：使用預設瀏覽器外觀。建議只載入信任來源的 CSS 主題，惡意樣式可能竊取輸入內容。
librewolf-xorigin-ref-description = 開啟後：只在同一網站內跳轉時才傳送來源資訊，訪問外部網站時不暴露您從哪個頁面而來。
librewolf-xorigin-ref-warning1 = 開啟後：跨站跳轉不再傳送來源資訊，可能使依賴來源驗證的網站（登入跳轉、防盜鏈等）無法正常運作；關閉後，所有網站都能看到您從哪個頁面跳轉而來。
librewolf-sync-warning1 = Firefox 同步在傳輸到伺服器之前在本地加密資料。
librewolf-autocopy-description = 選擇一些文字複製，然後用滑鼠中鍵貼上。

librewolf-download-tmp-checkbox =
    .label = 下載檔案存入暫存目錄
librewolf-download-tmp-description = 開啟後：下載的檔案存入系統暫存目錄，關閉瀏覽器後自動清理，避免資料殘留。
librewolf-download-tmp-warning1 = 關閉後：檔案直接存入下載資料夾，方便管理。注意即使手動刪除，下載檔案仍可能被復原工具找回。

# 下載加速
vantage-download-speed-heading = 下載加速
vantage-download-mt-checkbox =
    .label = 啟用多執行緒下載
vantage-download-mt-description = 開啟後：支援分段請求的伺服器會並行下載檔案片段再合併，提升大型檔案下載速度。若某些網站下載失敗，可關閉此選項。
vantage-download-maxparts-label = 最大連線數：
vantage-download-maxparts-warning = 超過 8 個連線可能被部分網站限速或封鎖。
vantage-download-minsize-label = 多執行緒最小檔案大小：
vantage-download-minsize-unit = MB
vantage-download-tmpdir-label = 分片快取目錄：
vantage-download-tmpdir-browse = 瀏覽…
vantage-download-tmpdir-hint = 留空使用使用者快取目錄。下載大型檔案請選擇剩餘空間充足的位置。
vantage-download-tmpdir-picker-title = 選擇分片快取目錄
librewolf-webgl-description = 開啟後：網頁可以使用 WebGL 渲染 3D 圖形，但可能被用來識別您的裝置（指紋追蹤）。
librewolf-webgl-warning1 = 關閉後：增強隱私，但使用 WebGL 的網頁（如 3D 地圖、線上遊戲）可能無法正常顯示。
librewolf-rfp-description = 開啟後：統一隱藏瀏覽器特徵（螢幕解析度、時區、字型、語言等），使您看起來與其他使用者相同，極大增強隱私。
librewolf-rfp-warning1 = 關閉後：瀏覽器特性完全暴露，網站可輕鬆識別和追蹤您。部分網站可能依賴這些特性正常工作。
librewolf-letterboxing-description = 開啟後：瀏覽器視窗尺寸將被限制為幾個標準值，防止網站通過視窗大小識別和追蹤您。視窗兩側可能出現黑邊。
librewolf-letterboxing-warning1 = 關閉後：網站可以通過您的視窗尺寸輔助識別您的身份。此功能需要先開啟「防指紋追蹤」才會生效。
librewolf-goog-safe-description = 如果您擔心惡意軟體和網路釣魚，請考慮啟用它。
librewolf-goog-safe-warning1 = 因擔心審查而禁用，但推薦給不太高階的使用者。所有檢查都在本地進行。
librewolf-goog-safe-download-description = 允許安全瀏覽掃描您的下載，以識別可疑檔案。
librewolf-goog-safe-download-warning1 = 所有檢查都在本地進行。

librewolf-signatures-checkbox =
    .label = 要求擴充套件簽名
librewolf-signatures-description = 開啟後：僅允許安裝經 Mozilla 簽名的擴充套件，防止惡意擴充套件侵害瀏覽器安全。
librewolf-signatures-warning1 = 關閉後：允許安裝未簽名擴充套件，方便開發者測試自編擴充套件。請謹慎安裝來源不明的擴充套件。

librewolf-pdfjs-scripting-checkbox =
    .label = 允許 PDF 檢視器執行指令碼
librewolf-pdfjs-scripting-description = 開啟後：PDF 檔案可執行 JavaScript，支援互動式表單和動態內容。部分 PDF 表單依賴此功能。
librewolf-pdfjs-scripting-warning1 = 關閉後：禁止 PDF 檔案執行指令碼，防止基於 PDF 的安全攻擊。絕大多數 PDF 文件仍可正常檢視。
librewolf-config-link = 所有高階設定 (about:config)
librewolf-open-profile = 疑難排解資訊 (about:support)
content-blocking-section-top-level-description = Vantage 預設支援並啟用嚴格模式下的增強跟蹤保護。這是瀏覽器中最重要的設定之一，因為它提供狀態分割槽、嚴格的阻止列表和其他精妙的隱私功能。我們不建議更改為其他模式。

## Privacy Dashboard
vantage-privacy-dashboard-link = 檢視隱私儀表板
librewolf-debug = 打開調試頁面

vantage-nova-checkbox =
    .label = 啟用 Nova 新介面
vantage-nova-description = Nova 是 Firefox 153 引入的新外觀（圓潤分頁、浮動工具列）。開啟後 Vantage 主題會自動切換為 Nova 適配配色（藍綠漸變標題欄）。切換即時生效。

vantage-findbar-position-checkbox =
    .label = 搜尋列顯示在右上角

# 設定備份與還原
vantage-backup-heading = 設定備份與還原
vantage-backup-description = 將瀏覽器設定（書籤、歷史紀錄、擴充元件、設定）匯出為壓縮檔，或從備份還原。還原會覆蓋目前設定並重新啟動瀏覽器。
vantage-backup-export-button = 匯出備份…
vantage-backup-export-title = 匯出設定備份
vantage-backup-export-success = 設定已成功匯出。
vantage-backup-export-fail = 匯出失敗：{ $error }
vantage-backup-import-button = 從備份還原…
vantage-backup-import-title = 從備份還原設定
vantage-backup-import-invalid = 所選檔案不是有效的 Vantage 設定備份。
vantage-backup-import-invalid-path = 備份包含非法路徑，已拒絕還原。
vantage-backup-import-confirm-title = 還原設定
vantage-backup-import-confirm = 這將覆蓋目前所有設定（書籤、歷史紀錄、設定、擴充元件）並重新啟動瀏覽器。還原前會自動備份目前設定。確定繼續嗎？
vantage-backup-import-backup-fail = 自動備份目前設定失敗：{ $error }
vantage-backup-import-locked = 部分檔案被占用，無法替換（{ $files }…）。請關閉瀏覽器後重新還原。您原有的設定備份是安全的。
vantage-backup-import-done = 設定已還原，瀏覽器即將重新啟動。

vantage-backup-export-confirm-title = 匯出設定備份
vantage-backup-export-confirm = 備份將包含敏感資料：Cookie（網站登入狀態）、瀏覽紀錄、表單紀錄和網站資料。登入密碼已排除，以保障安全。請妥善保管備份檔案，切勿分享給他人。繼續嗎？

vantage-download-resume-checkbox =
    .label = 斷點續傳
vantage-download-resume-description = 啟用後：下載中斷時（例如瀏覽器被關閉），按一下「重試」即可從中斷處繼續，不必重新下載整個檔案。僅在啟用多執行緒下載時生效。


vantage-download-cancelkeep-checkbox =
    .label = 取消時保留資料（可暫停並恢復）
vantage-download-cancelkeep-description = 啟用後，取消進行中的下載會將其暫停並保留已下載的資料，可隨時從中斷處繼續。停用後，取消會清除已下載的資料（與標準下載管理員一致；因關閉瀏覽器或當機而中斷的下載仍可在重新啟動後恢復）。僅在啟用斷點續傳時生效。
vantage-download-minsize-description = 小於此尺寸的檔案會以單一連線下載（硬要分片只會更慢）；更大的檔案才會拆成多份平行下載，最多不超過上方設定的最大連線數。

# ---- 指紋隨機化（FPP）----
vantage-fpp-heading = 指紋隨機化
vantage-fpp-checkbox =
    .label = 啟用指紋隨機化（FPP）
vantage-fpp-preset-label = 預設：
vantage-fpp-preset-off =
    .label = 關閉
vantage-fpp-preset-basic =
    .label = 基礎
vantage-fpp-preset-enhanced =
    .label = 增強
vantage-fpp-preset-custom =
    .label = 自訂
vantage-fpp-canvas =
    .label = Canvas
vantage-fpp-webgl =
    .label = WebGL
vantage-fpp-audio =
    .label = 音訊
vantage-fpp-font =
    .label = 字型
vantage-fpp-screen =
    .label = 螢幕/視窗
vantage-fpp-tz =
    .label = 時區/語言
vantage-fpp-pbmode-checkbox =
    .label = 隱私視窗也啟用
vantage-fpp-description = 對可被指紋化的表面（Canvas、WebGL、音訊、字型、螢幕、時區）加入隨機雜訊，降低跨站追蹤。「基礎」使用 Firefox 內建預設項，「增強」開啟全部隨機化項，「自訂」可逐項勾選。注意：啟用「抵抗指紋」（上方）時以其為準。
vantage-fpp-warning1 = 隨機化可能影響少數網站（地圖、繪圖、部分媒體）。如遇問題可關閉。

librewolf-webrtc-ip-warning1 = 關閉後：WebRTC 可能向網頁暴露您的內網 IP 位址。

librewolf-tabs-unload-description = 開啟後：記憶體緊張時瀏覽器會自動休眠不活躍的分頁以釋放記憶體。
librewolf-tabs-unload-warning1 = 開啟後：被休眠的頁面再次開啟時會重新載入，未提交的表單內容、捲動位置或播放進度可能遺失。

# 風險操作確認彈窗（pref-pane）
vantage-confirm-xorigin-title = 開啟「限制跨域參照」？
vantage-confirm-xorigin-body = 跨站跳轉時不再傳送來源資訊，可能導致大量依賴來源驗證的網站（登入跳轉、防盜鏈、付款回跳等）無法正常運作。確定開啟嗎？
vantage-confirm-xorigin-ok = 仍然開啟
vantage-confirm-xorigin-cancel = 取消

vantage-confirm-dohmode-title = 選擇「僅 DoH（不回退）」？
vantage-confirm-dohmode-body = 若 DoH 伺服器不可達或被網路阻斷，將無法解析域名、所有網頁都打不開。除非您確定網路允許，建議保留「優先（回退系統 DNS）」。確定切換嗎？
vantage-confirm-dohmode-ok = 仍然切換
vantage-confirm-dohmode-cancel = 取消

vantage-confirm-rfp-title = 開啟「防指紋追蹤」？
vantage-confirm-rfp-body = 瀏覽器將向所有網站呈現統一的特徵，可能導致很多網站顯示異常或功能失效。確定開啟嗎？
vantage-confirm-rfp-ok = 仍然開啟
vantage-confirm-rfp-cancel = 取消

vantage-confirm-fpp-title = 開啟指紋隨機化？
vantage-confirm-fpp-body = 會對 Canvas、WebGL、音訊、字型、螢幕、時區加入隨機雜訊，地圖、繪圖工具和部分媒體可能渲染異常。確定開啟嗎？
vantage-confirm-fpp-ok = 仍然開啟
vantage-confirm-fpp-cancel = 取消

vantage-confirm-webgl-title = 關閉 WebGL？
vantage-confirm-webgl-body = 網頁將無法渲染 WebGL 內容，3D 地圖、線上遊戲和部分影片效果可能無法顯示。確定關閉嗎？
vantage-confirm-webgl-ok = 仍然關閉
vantage-confirm-webgl-cancel = 取消

vantage-confirm-ipv6-title = 關閉 IPv6？
vantage-confirm-ipv6-body = 僅支援 IPv6 的網路或網站可能無法存取。確定關閉嗎？
vantage-confirm-ipv6-ok = 仍然關閉
vantage-confirm-ipv6-cancel = 取消

vantage-confirm-signatures-title = 關閉「要求擴充套件簽章」？
vantage-confirm-signatures-body = 關閉後將允許安裝未簽章的擴充套件，惡意擴充套件可能竊取資料或控制瀏覽器。確定關閉嗎？
vantage-confirm-signatures-ok = 仍然關閉
vantage-confirm-signatures-cancel = 取消

vantage-confirm-pdfjs-title = 開啟「允許 PDF 檢視器執行指令碼」？
vantage-confirm-pdfjs-body = PDF 檔案將可執行 JavaScript，可能被用於攻擊（指令碼注入、資料外洩）。確定開啟嗎？
vantage-confirm-pdfjs-ok = 仍然開啟
vantage-confirm-pdfjs-cancel = 取消

# Vantage：側欄懸停自動彈出（左側邊緣）
vantage-sidebar-hover-checkbox =
    .label = 滑鼠移到視窗左側自動彈出側欄
vantage-sidebar-hover-description = 滑鼠移到視窗最左側，側欄以浮層彈出、不推擠頁面；點側欄以外或按 Esc 收起。<b data-l10n-name="pinned">啟用後側欄固定在左側，無法再移動到右側。</b>

# Vantage：工作區（設定檔 + 分頁群組）
vantage-workspace-heading = 工作區
vantage-workspace-description = 用「設定檔」隔離不同身分（各自擁有書籤、擴充套件與登入狀態），用「分頁群組」在同一個身分下依專案整理分頁。
vantage-workspace-profiles-button = 管理設定檔…
vantage-workspace-tabgroups-button = 開啟分頁群組
vantage-workspace-note = 工具列上的「工作區」按鈕可快速開啟這些入口。切換設定檔會開啟另一個瀏覽器視窗；不同設定檔之間不共用登入狀態與擴充套件。

# Vantage: taskbar tabs
vantage-taskbar-tabs-checkbox =
    .label = 在網址列顯示「新增至工作列」按鈕
vantage-taskbar-tabs-description = 僅 Windows；Linux 視桌面環境而定。


# Vantage：自訂同步伺服器
vantage-sync-server-heading = 同步
vantage-sync-server-description = 預設使用 Mozilla 的帳號與同步服務。選擇下面的「使用自訂伺服器」可改用自建的 Firefox Accounts 伺服器。
vantage-sync-server-official =
    .label = 使用 Mozilla 官方伺服器
vantage-sync-server-custom =
    .label = 使用自訂伺服器
vantage-sync-server-url-label = 伺服器位址
vantage-sync-server-test = 測試連線
vantage-sync-server-save = 儲存
vantage-sync-server-testing = 正在測試連線…
vantage-sync-server-ok = 連線成功，伺服器提供了所需的帳號與同步設定。
vantage-sync-server-fail = 連線失敗：{ $error }
vantage-sync-server-invalid = 請輸入有效的伺服器位址（以 https:// 開頭）。
vantage-sync-server-saved = 已儲存。請重新啟動瀏覽器並重新登入後生效。
vantage-sync-server-saved-signed-in = 已儲存。請先登出目前帳號再重新登入，否則不會切換到新伺服器。
vantage-sync-server-reset-done = 已切換回 Mozilla 官方伺服器。請重新啟動瀏覽器並重新登入。
vantage-sync-server-locked = 此設定由管理員鎖定，無法修改。
vantage-sync-server-signed-in = 目前已登入：切換伺服器前必須先登出，否則新伺服器不會生效。
vantage-sync-server-sync-disabled = Firefox 同步目前關閉。請先勾選上方的「啟用 Firefox 同步」並重新啟動瀏覽器，否則自訂伺服器不會生效。
vantage-sync-server-note = 伺服器根位址需提供 /.well-known/fxa-client-configuration，例如 https://sync.example.com。只填寫你信任的伺服器：登入資訊會傳送到該伺服器。切換前請先登出。

vantage-profile-location-heading = 設定檔位置
vantage-profile-location-description = 將設定檔儲存到其他資料夾，可選擇同時遷移目前設定。修改後重新啟動 Vantage 生效。
vantage-profile-location-current = 目前設定檔目錄：{ $path }
vantage-profile-location-path-label = 資料夾
vantage-profile-location-browse = 瀏覽…
vantage-profile-location-save = 儲存
vantage-profile-location-reset = 恢復預設
vantage-profile-location-saved = 已儲存。重新啟動 Vantage 後使用新位置。
vantage-profile-location-reset-done = 已恢復預設。重新啟動 Vantage 後回到預設位置。
vantage-profile-location-failed = 儲存失敗：{ $error }
vantage-profile-location-note = 此設定不屬於同步。遷移後舊資料夾會保留，確認不再需要後可自行刪除。

vantage-profile-migration-title = 遷移設定檔
vantage-profile-migration-message = 要將目前設定複製到新資料夾嗎？複製會在下次啟動時進行。
vantage-profile-migration-retention = 舊資料夾會保留，不會自動刪除；確認新設定正常後可自行刪除。
vantage-profile-migration-nonempty = 目標資料夾不是空的，無法自動遷移。你仍然可以僅切換資料夾。
vantage-profile-migration-migrate = 遷移並重新啟動
vantage-profile-migration-switch = 僅切換資料夾，不複製
vantage-profile-migration-cancel = 取消
vantage-profile-switch-warning = 目前設定<b>不會複製</b>到新資料夾。繼續後會切換到新資料夾並重新啟動 Vantage；若新資料夾是空的，會使用全新設定。舊資料夾會保留。
vantage-profile-switch-confirm = 仍然切換並重新啟動
vantage-profile-reset-confirm-title = 恢復預設位置
vantage-profile-reset-confirm = 將不再使用目前資料夾，下次啟動回到預設資料夾。目前設定<b>不會被複製或移動</b>。
vantage-profile-reset-confirm-action = 恢復預設
vantage-profile-target-not-profile = 目標資料夾不是空的，且不像 Vantage 設定檔資料夾。請選擇空資料夾，或包含現有設定的資料夾。
vantage-profile-switch-warning-nonempty = 目標資料夾已有設定。僅切換會直接使用該資料夾中的現有資料，<b>不會複製</b>目前設定。繼續後會重新啟動 Vantage 生效。
vantage-profile-location-warning = 遷移會複製目前設定到新資料夾；選擇「僅切換資料夾」則<b>不會複製</b>任何資料。

vantage-chromium-ext-heading = Chrome 擴充功能相容
vantage-chromium-ext-description = 將 Chrome 擴充功能（.crx 或 .zip）匯入為未簽署擴充功能。實驗功能：相容範圍有限，啟用後會關閉整個瀏覽器的擴充功能簽章檢查。
vantage-chromium-ext-button = 開啟 Chrome 擴充功能相容…
vantage-chromium-ext-note = 只安裝你信任的檔案。Chrome 擴充功能未經 Mozilla 審核。之後關閉此功能會停用透過它安裝的未簽署擴充功能。
performance-allow-hw-accel =
    .label = 可用時開啟硬體加速（重新啟動瀏覽器後生效）
    .accesskey = r
