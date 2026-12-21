# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

chromium-ext-window-title = Chrome 扩展兼容

chromium-ext-heading = Chrome 扩展兼容
chromium-ext-intro = 导入 .crx 或 .zip 格式的 Chrome 扩展，以未签名的 Firefox 扩展形式安装。此功能仍在实验阶段，只支持部分 Chrome 扩展，部分扩展安装后可能无法正常工作。
chromium-ext-warning-title = 启用前请阅读
chromium-ext-warning-signatures = 启用后会关闭整个浏览器的扩展签名校验，影响范围不限于 Chrome 扩展。
chromium-ext-warning-trust = 只安装你信任的文件。Chrome 扩展未经 Mozilla 审核。
chromium-ext-warning-experimental = 兼容性有限，部分功能可能失效或表现不同，且不会给出提示。
chromium-ext-warning-disable = 关闭此功能时可以选择是否恢复扩展签名校验；恢复后，此前通过它安装的未签名扩展会被禁用。
chromium-ext-enable = 启用 Chrome 扩展兼容功能（实验功能）
chromium-ext-sign-on = 扩展签名校验仍开启，无法安装未签名扩展。
chromium-ext-sign-off = 扩展签名校验已关闭，可以安装未签名的扩展。

chromium-ext-import-heading = 导入扩展
chromium-ext-import-desc = 选择 .crx 文件，或扩展目录打包成的 .zip 文件。Vantage 会先检查再安装。
chromium-ext-pick = 选择文件…
chromium-ext-drop-hint = 也可以把 .crx 或 .zip 文件拖到此页面。
chromium-ext-drop-overlay = 松开以检查扩展
chromium-ext-drop-unsupported = 只支持 .crx 和 .zip 文件。

chromium-ext-installed-heading = 已安装的 Chrome 扩展
chromium-ext-installed-desc = 在 about:addons 中管理或移除。这些扩展不会自动更新。
chromium-ext-open-addons = 打开扩展管理
chromium-ext-installed-empty = 还没有通过此功能安装扩展。
chromium-ext-addon-enabled = 已启用
chromium-ext-addon-disabled = 已禁用

chromium-ext-tier-almost = 兼容良好
chromium-ext-tier-possible = 部分兼容
chromium-ext-tier-likely = 很可能不兼容
chromium-ext-tier-refused = 无法安装
chromium-ext-item-clean = manifest 和脚本中没有检测到 Chrome 独有 API。
chromium-ext-item-permission-hard = 使用 Chrome 独有权限：{ $permission }
chromium-ext-item-permission-soft = 使用的权限只被部分支持：{ $permission }
chromium-ext-item-api-hard = 使用 Vantage 不提供的 API：{ $api }
chromium-ext-item-api-soft = 使用的 API 只被部分支持：{ $api }
chromium-ext-item-api-unknown = 使用无法识别的 API 命名空间：{ $api }
chromium-ext-item-sidepanel = sidePanel 会显示在 Vantage 侧边栏，行为可能不同。
chromium-ext-note-sw = background.service_worker 已改写为后台脚本。
chromium-ext-note-version = 扩展版本号已调整为 Vantage 支持的格式。

chromium-ext-install = 安装
chromium-ext-install-anyway = 仍然安装
chromium-ext-force-install = 强制安装
chromium-ext-installing = 正在安装…
chromium-ext-cancel = 取消
chromium-ext-failed-heading = 这个文件无法安装
chromium-ext-installed-ok = 已安装 { $name }。可在 about:addons 中管理。
chromium-ext-error-signatures-on = 扩展签名校验仍开启。请先关闭此功能，再重新开启，或在 about:config 中把 xpinstall.signatures.required 设为 false。
chromium-ext-error-conflict = 已安装同一个扩展（版本 { $version }）。请先在 about:addons 中卸载，再重新安装此文件。
chromium-ext-error-install = 安装失败：{ $error }

chromium-ext-status-enabled = 已启用
chromium-ext-status-disabled = 未启用
chromium-ext-status-sign-on = 扩展签名校验开启
chromium-ext-status-parsing = 正在读取文件…
chromium-ext-status-analyzed = 检查完成
chromium-ext-status-failed = 无法读取文件

chromium-ext-enable-confirm-title = 启用 Chrome 扩展兼容功能？
chromium-ext-enable-confirm-body = 这会关闭整个浏览器的扩展签名校验，之后任何未签名扩展都能安装，包括 Chrome 和 Firefox 扩展，因此请只安装你信任的文件。由于 Chrome 扩展没有 Firefox 扩展的签名，关闭此功能并恢复签名校验时，通过它安装的未签名扩展会被禁用。
chromium-ext-enable-confirm-ok = 关闭签名校验并启用

chromium-ext-disable-confirm-title = 关闭 Chrome 扩展兼容功能？
chromium-ext-disable-confirm-body = 当前记录了 { $count } 个已安装的 Chrome 扩展；关闭后，其中的未签名扩展会被禁用。你仍可在 about:addons 中管理它们。
chromium-ext-disable-restore-signatures = 恢复扩展签名校验
chromium-ext-disable-confirm-ok = 关闭

chromium-ext-confirm-update-title = 替换已安装的扩展？
chromium-ext-confirm-update-body = { $name } { $oldVersion } 已安装。安装此文件（{ $newVersion }）将替换它。扩展设置通常保留；如果新版本无法加载，旧版本也会停止工作。
chromium-ext-update = 替换并安装

chromium-ext-confirm-possible-title = 这个扩展可能无法完整工作
chromium-ext-confirm-possible-body = 它使用的一些 Chrome API 在 Vantage 中缺失或只被部分支持。安装后可能无法工作，或行为不同。仍然安装吗？
chromium-ext-confirm-likely-title = 这个扩展很可能不兼容
chromium-ext-confirm-likely-body = 它依赖 Vantage 不提供的 Chrome 独有 API。安装后可能无法正常使用，还会在扩展列表里留下一个无法使用的扩展。仍要强制安装吗？

chromium-ext-item-importscripts = 使用 importScripts，Vantage 会用兼容脚本模拟。
chromium-ext-item-sw-lifecycle = 使用 service worker 生命周期 API（skipWaiting/clients.claim），行为可能不同。
