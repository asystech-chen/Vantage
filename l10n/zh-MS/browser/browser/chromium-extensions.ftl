# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

chromium-ext-window-title = Chrome 插件兼容
chromium-ext-brand = Vantage
chromium-ext-brand-sub = Chrome 插件兼容（实验功能）

chromium-ext-heading = Chrome 插件兼容
chromium-ext-intro = 导入 Chrome 插件（.crx 或 .zip），转换成未签名的 Firefox 扩展。这是实验功能：只覆盖部分 Chrome API，很多插件无法完整工作。
chromium-ext-warning-title = 启用前请阅读
chromium-ext-warning-signatures = 启用后会关闭整个浏览器的扩展签名校验，不只是 Chrome 插件。
chromium-ext-warning-trust = 只安装你信任的文件。Chrome 插件未经 Mozilla 审核。
chromium-ext-warning-experimental = 兼容性有限，部分功能可能无提示地失效或表现不同。
chromium-ext-warning-disable = 之后关闭此功能时，通过它安装的未签名扩展会被禁用。
chromium-ext-enable = 启用 Chrome 插件兼容（实验功能）
chromium-ext-sign-on = 扩展签名校验仍开启，无法安装未签名扩展。
chromium-ext-sign-off = 扩展签名校验已关闭，可以安装未签名的转换扩展。

chromium-ext-import-heading = 导入插件
chromium-ext-import-desc = 选择从 Chrome 插件来源下载的 .crx 文件，或解包后的 .zip。Vantage 会先检查再安装。
chromium-ext-pick = 选择文件…
chromium-ext-drop-hint = 也可以把 .crx 或 .zip 文件拖到此页面。
chromium-ext-drop-overlay = 松开以检查插件
chromium-ext-drop-unsupported = 只支持 .crx 和 .zip 文件。

chromium-ext-installed-heading = 已转换的扩展
chromium-ext-installed-desc = 在 about:addons 中管理或移除。这些扩展不会自动更新。
chromium-ext-installed-empty = 还没有通过此功能安装扩展。

chromium-ext-tier-almost = 几乎兼容
chromium-ext-tier-possible = 有可能不兼容
chromium-ext-tier-likely = 极可能不兼容
chromium-ext-tier-refused = 无法转换
chromium-ext-item-clean = 清单和脚本中没有检测到 Chrome 独有 API。
chromium-ext-item-permission-hard = 使用 Chrome 独有权限：{ $permission }
chromium-ext-item-permission-soft = 使用的权限只被部分支持：{ $permission }
chromium-ext-item-api-hard = 使用 Firefox 不提供的 API：{ $api }
chromium-ext-item-api-soft = 使用的 API 只被部分支持：{ $api }
chromium-ext-item-api-unknown = 使用无法识别的 API 命名空间：{ $api }
chromium-ext-item-sidepanel = sidePanel 已映射到 Firefox 侧栏，行为可能不同。
chromium-ext-note-sw = background.service_worker 已转换为后台脚本。
chromium-ext-note-version = 扩展版本号已规范化为 Firefox 可接受的形式。

chromium-ext-install = 安装
chromium-ext-install-anyway = 仍然安装
chromium-ext-force-install = 强制安装
chromium-ext-installing = 正在安装…
chromium-ext-cancel = 取消
chromium-ext-failed-heading = 这个文件无法转换
chromium-ext-installed-ok = 已安装 { $name }。可在 about:addons 中管理。
chromium-ext-error-signatures-on = 扩展签名校验仍开启。请关闭再重新启用此功能，或把 xpinstall.signatures.required 设为 false。
chromium-ext-error-conflict = 已安装同 ID 的扩展（版本 { $version }）。请先在 about:addons 中卸载，再重新安装此文件。
chromium-ext-error-install = 安装失败：{ $error }

chromium-ext-status-enabled = 已启用
chromium-ext-status-disabled = 未启用
chromium-ext-status-sign-on = 签名校验开启
chromium-ext-status-parsing = 正在读取文件…
chromium-ext-status-analyzed = 分析完成
chromium-ext-status-failed = 无法读取文件

chromium-ext-enable-confirm-title = 启用 Chrome 插件兼容？
chromium-ext-enable-confirm-body = 这会关闭整个浏览器的扩展签名校验，之后任何未签名扩展都能安装，不只 Chrome 插件。只安装你信任的文件。Chrome 插件未经 Mozilla 审核。以后关闭此功能时，通过它安装的未签名扩展会被禁用。
chromium-ext-enable-confirm-ok = 关闭签名校验并启用

chromium-ext-disable-confirm-title = 关闭 Chrome 插件兼容？
chromium-ext-disable-confirm-body = 扩展签名校验将恢复。当前记录了 { $count } 个转换扩展；其中的未签名扩展会被禁用，直到再次关闭签名校验。你仍可在 about:addons 中管理它们。
chromium-ext-disable-confirm-ok = 关闭

chromium-ext-confirm-possible-title = 这个插件可能无法完整工作
chromium-ext-confirm-possible-body = 它使用的一些 Chrome API 在 Firefox 中缺失或只被部分支持。安装后可能无法工作，或行为不同。仍然安装吗？
chromium-ext-confirm-likely-title = 这个插件极可能不兼容
chromium-ext-confirm-likely-body = 它依赖 Firefox 不提供的 Chrome 独有 API。安装后大概率无法正常使用，还会留下一个无法工作的扩展。仍要强制安装吗？

chromium-ext-item-importscripts = 使用 importScripts，Vantage 会用兼容 shim 模拟。
chromium-ext-item-sw-lifecycle = 使用 service worker 生命周期 API（skipWaiting/clients.claim），行为可能不同。
