# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

chromium-ext-window-title = Chrome 擴充功能相容

chromium-ext-heading = Chrome 擴充功能相容
chromium-ext-intro = 匯入 .crx 或 .zip 格式的 Chrome 擴充功能，以未簽署的 Firefox 擴充功能形式安裝。此功能仍在實驗階段，只支援部分 Chrome 擴充功能，部分擴充功能安裝後可能無法正常運作。
chromium-ext-warning-title = 啟用前請閱讀
chromium-ext-warning-signatures = 啟用後會關閉整個瀏覽器的擴充功能簽章檢查，影響範圍不限於 Chrome 擴充功能。
chromium-ext-warning-trust = 只安裝你信任的檔案。Chrome 擴充功能未經 Mozilla 審核。
chromium-ext-warning-experimental = 相容性有限，部分功能可能失效或表現不同，且不會給出提示。
chromium-ext-warning-disable = 關閉此功能時可以選擇是否恢復擴充功能簽章檢查；恢復後，先前透過它安裝的未簽署擴充功能會被停用。
chromium-ext-enable = 啟用 Chrome 擴充功能相容功能（實驗功能）
chromium-ext-sign-on = 擴充功能簽章檢查仍開啟，無法安裝未簽署擴充功能。
chromium-ext-sign-off = 擴充功能簽章檢查已關閉，可以安裝未簽署的擴充功能。

chromium-ext-import-heading = 匯入擴充功能
chromium-ext-import-desc = 選擇 .crx 檔案，或擴充功能目錄打包成的 .zip 檔案。Vantage 會先檢查再安裝。
chromium-ext-pick = 選擇檔案…
chromium-ext-drop-hint = 也可以將 .crx 或 .zip 檔案拖到此頁面。
chromium-ext-drop-overlay = 放開以檢查擴充功能
chromium-ext-drop-unsupported = 只支援 .crx 和 .zip 檔案。

chromium-ext-installed-heading = 已安裝的 Chrome 擴充功能
chromium-ext-installed-desc = 在 about:addons 中管理或移除。這些擴充功能不會自動更新。
chromium-ext-open-addons = 開啟擴充功能管理
chromium-ext-installed-empty = 還沒有透過此功能安裝擴充功能。
chromium-ext-addon-enabled = 已啟用
chromium-ext-addon-disabled = 已停用

chromium-ext-tier-almost = 相容良好
chromium-ext-tier-possible = 部分相容
chromium-ext-tier-likely = 很可能不相容
chromium-ext-tier-refused = 無法安裝
chromium-ext-item-clean = manifest 和指令碼中沒有偵測到 Chrome 獨有 API。
chromium-ext-item-permission-hard = 使用 Chrome 獨有權限：{ $permission }
chromium-ext-item-permission-soft = 使用的權限只被部分支援：{ $permission }
chromium-ext-item-api-hard = 使用 Vantage 不提供的 API：{ $api }
chromium-ext-item-api-soft = 使用的 API 只被部分支援：{ $api }
chromium-ext-item-api-unknown = 使用無法辨識的 API 命名空間：{ $api }
chromium-ext-item-sidepanel = sidePanel 會顯示在 Vantage 側邊欄，行為可能不同。
chromium-ext-note-sw = background.service_worker 已改寫為背景指令碼。
chromium-ext-note-version = 擴充功能版本號已調整為 Vantage 支援的格式。

chromium-ext-install = 安裝
chromium-ext-install-anyway = 仍然安裝
chromium-ext-force-install = 強制安裝
chromium-ext-installing = 正在安裝…
chromium-ext-cancel = 取消
chromium-ext-failed-heading = 這個檔案無法安裝
chromium-ext-installed-ok = 已安裝 { $name }。可在 about:addons 中管理。
chromium-ext-error-signatures-on = 擴充功能簽章檢查仍開啟。請先關閉此功能，再重新開啟，或在 about:config 中將 xpinstall.signatures.required 設為 false。
chromium-ext-error-conflict = 已安裝同一個擴充功能（版本 { $version }）。請先在 about:addons 中解除安裝，再重新安裝此檔案。
chromium-ext-error-install = 安裝失敗：{ $error }

chromium-ext-status-enabled = 已啟用
chromium-ext-status-disabled = 未啟用
chromium-ext-status-sign-on = 擴充功能簽章檢查開啟
chromium-ext-status-parsing = 正在讀取檔案…
chromium-ext-status-analyzed = 檢查完成
chromium-ext-status-failed = 無法讀取檔案

chromium-ext-enable-confirm-title = 啟用 Chrome 擴充功能相容功能？
chromium-ext-enable-confirm-body = 這會關閉整個瀏覽器的擴充功能簽章檢查，之後任何未簽署擴充功能都能安裝，包括 Chrome 和 Firefox 擴充功能，因此請只安裝你信任的檔案。由於 Chrome 擴充功能沒有 Firefox 擴充功能的簽章，關閉此功能並恢復簽章檢查時，透過它安裝的未簽署擴充功能會被停用。
chromium-ext-enable-confirm-ok = 關閉簽章檢查並啟用

chromium-ext-disable-confirm-title = 關閉 Chrome 擴充功能相容功能？
chromium-ext-disable-confirm-body = 目前記錄了 { $count } 個已安裝的 Chrome 擴充功能；關閉後，其中的未簽署擴充功能會被停用。你仍可在 about:addons 中管理它們。
chromium-ext-disable-restore-signatures = 恢復擴充功能簽章檢查
chromium-ext-disable-confirm-ok = 關閉

chromium-ext-confirm-update-title = 取代已安裝的擴充功能？
chromium-ext-confirm-update-body = { $name } { $oldVersion } 已安裝。安裝此檔案（{ $newVersion }）將會取代它。擴充功能設定通常會保留；若新版本無法載入，舊版本也會停止運作。
chromium-ext-update = 取代並安裝

chromium-ext-confirm-possible-title = 這個擴充功能可能無法完整運作
chromium-ext-confirm-possible-body = 它使用的一些 Chrome API 在 Vantage 中缺失或只被部分支援。安裝後可能無法運作，或行為不同。仍然安裝嗎？
chromium-ext-confirm-likely-title = 這個擴充功能很可能不相容
chromium-ext-confirm-likely-body = 它依賴 Vantage 不提供的 Chrome 獨有 API。安裝後可能無法正常使用，還會在擴充功能清單裡留下一個無法使用的擴充功能。仍要強制安裝嗎？

chromium-ext-item-importscripts = 使用 importScripts，Vantage 會用相容指令碼模擬。
chromium-ext-item-sw-lifecycle = 使用 service worker 生命週期 API（skipWaiting/clients.claim），行為可能不同。
