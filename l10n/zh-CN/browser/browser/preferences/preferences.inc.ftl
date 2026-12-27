pane-privacy-title2 = 隐私与安全

librewolf-footer = 有用的链接
pane-librewolf-title = Vantage
category-librewolf =
    .tooltiptext = about:config 更改，逻辑分组且易于访问
librewolf-header = Vantage 首选项
librewolf-warning-title = 注意！
librewolf-warning-description = 我们仔细选择默认设置，专注于隐私和安全。更改这些设置时，请阅读描述以了解这些更改的影响。

vantage-update-heading = 更新
# 关于 Vantage
vantage-about-heading = 关于 Vantage
vantage-about-version = 版本 { $version }
vantage-about-update-checking = 正在检查更新…
vantage-about-update-available = 发现新版本，前往官网下载
vantage-about-up-to-date = 已是最新版本

vantage-update-checkbox =
    .label = 自动检查更新
vantage-theme-checkbox =
    .label = 启用 Vantage 主题
vantage-theme-description = 为浏览器启用 Vantage 的蓝绿配色与圆角工具栏、标签页。切换后立即生效；使用第三方主题时自动让位，不会修改你的 userChrome.css。

vantage-update-description = 在启动时检查 Vantage 新版本。发现新版本时会通知您，但不会自动安装更新。

vantage-ai-heading = AI 侧边栏
vantage-ai-checkbox =
    .label = 启用侧栏的 AI 聊天
vantage-ai-description = 在侧边栏中打开 AI 聊天机器人。支持 DeepSeek、Qwen、豆包、ChatGPT、Gemini 和 Claude。您的对话直接发送给供应商——Vantage 不会收集或处理任何数据。
vantage-ai-sidebar-checkbox =
    .label = 显示新版侧栏
vantage-ai-sidebar-description = 开启后：快捷使用书签、手机上的标签页、AI 聊天机器人等内容，无需分心于其他界面。关闭后：新侧栏不再显示；勾选「启用侧栏的 AI 聊天」时会自动重新显示。

librewolf-general-heading = 浏览器行为
librewolf-extension-update-checkbox =
    .label = 自动更新附加组件
librewolf-sync-checkbox =
    .label = 启用 Firefox 同步
librewolf-autocopy-checkbox =
    .label = 启用中键粘贴
librewolf-styling-checkbox =
    .label = 允许 userChrome.css 自定义
librewolf-network-heading = 网络
librewolf-ipv6-checkbox =
    .label = 启用 IPv6
vantage-doh-checkbox =
    .label = 启用 DNS over HTTPS（DoH）
vantage-doh-mode-label = DoH 模式：
vantage-doh-mode-fallback =
    .label = 优先（DoH 不可用时回退系统 DNS）
vantage-doh-mode-only =
    .label = 仅 DoH（不回退）
vantage-doh-description = 开启后：DNS 查询通过加密的 HTTPS 发送至下方所选的 DNS 供应商解析（默认阿里 AliDNS）。DoH 不可用时自动回退系统 DNS，内网/VPN 访问不受影响。
vantage-doh-provider-label = DNS 供应商：
vantage-doh-provider-custom =
    .label = 自定义…
vantage-doh-custom-label = 自定义 DoH 地址：
librewolf-privacy-heading = 隐私
librewolf-webrtc-ip-checkbox =
    .label = 限制 WebRTC 本地 IP 暴露
librewolf-webrtc-ip-description = 限制 WebRTC 仅使用默认网络接口，防止泄露内网 IP 地址。
librewolf-font-vis-checkbox =
    .label = 限制字体可见性
librewolf-font-vis-description = 仅向网站暴露基础系统字体，防止字体指纹追踪。不影响网页字体渲染效果。
vantage-insecure-field-warning-checkbox =
    .label = 在局域网页面也显示“连接不安全”提示
vantage-insecure-field-warning-description = 默认只在公网 HTTP 页面提示。开启后，用 IP 或主机名访问的内网 HTTP 页面也会显示该提示。
vantage-enterprise-roots-checkbox =
    .label = 信任系统根证书（本地/企业证书）
vantage-enterprise-roots-description = 开启后，浏览器使用操作系统证书库：由本机或内网安装的自签/代理根证书签发的站点证书可正常通过验证。更改后需重启浏览器生效。
vantage-enterprise-roots-warning = 信任系统证书库意味着也信任系统里安装的任意根证书，请只在确知来源时开启。

librewolf-xorigin-ref-checkbox =
    .label = 限制跨域引用
librewolf-broken-heading = 指纹追踪
librewolf-webgl-checkbox =
    .label = 启用 WebGL
librewolf-rfp-checkbox =
    .label = 启用防指纹追踪
librewolf-letterboxing-checkbox =
    .label = 启用 letterboxing
librewolf-security-heading = 安全
librewolf-goog-safe-checkbox =
    .label = 启用 Google 安全浏览
librewolf-goog-safe-download-checkbox =
    .label = 扫描下载
librewolf-extension-update-description = 无需手动干预即可保持扩展程序最新。
librewolf-extension-update-warning1 = 如果您不在每次更新前审查扩展程序的代码，应启用此选项。
librewolf-ipv6-description = 允许 { -brand-short-name } 使用 IPv6 连接。
librewolf-ipv6-warning1 = 与其在浏览器中阻止 IPv6，我们建议在您的操作系统中启用 IPv6 隐私扩展。
librewolf-sync-description = 将数据与其它浏览器同步。需要重新启动。
librewolf-sync-warning1 = Firefox 同步在传输到服务器之前在本地加密数据。
librewolf-autocopy-description = 选择文本后自动复制，鼠标中键粘贴。

librewolf-download-tmp-checkbox =
    .label = 下载文件存入临时目录
librewolf-download-tmp-description = 开启后：下载的文件存入系统临时目录，关闭浏览器后自动清理，避免数据残留。
librewolf-download-tmp-warning1 = 关闭后：文件直接存入下载文件夹，方便管理。注意即使手动删除，下载文件仍可能被恢复工具找回。

# 下载提速
vantage-download-speed-heading = 下载提速
vantage-download-mt-checkbox =
    .label = 启用多线程下载
vantage-download-mt-description = 开启后：支持分段请求的服务器会并行下载文件片段再合并，提升大文件下载速度。若某些网站下载失败，可关闭此选项。
vantage-download-maxparts-label = 最大连接数：
vantage-download-maxparts-warning = 超过 8 个连接可能被部分网站限速或封禁。
vantage-download-minsize-label = 多线程最小文件尺寸：
vantage-download-minsize-unit = MB
vantage-download-tmpdir-label = 分片缓存目录：
vantage-download-tmpdir-browse = 浏览…
vantage-download-tmpdir-hint = 留空使用用户缓存目录。大文件下载请选择剩余空间充足的位置。
vantage-download-tmpdir-picker-title = 选择分片缓存目录

librewolf-tabs-heading = 标签页行为
librewolf-tabs-scroll-checkbox =
    .label = 滚轮切换标签页
librewolf-tabs-dblclick-checkbox =
    .label = 双击关闭标签页
librewolf-tabs-urlbar-checkbox =
    .label = 地址栏回车在新标签页打开
librewolf-tabs-bookmarks-checkbox =
    .label = 书签在新标签页打开
librewolf-tabs-search-checkbox =
    .label = 搜索在新标签页打开
librewolf-tabs-ctrlTab-checkbox =
    .label = Ctrl+Tab 按最近使用排序
librewolf-tabs-unload-checkbox =
    .label = 内存不足时休眠不活跃标签页

librewolf-styling-description = 开启后：可通过 userChrome.css 文件自定义浏览器外观（如修改工具栏、标签页样式等）。适合喜欢高度自定义的用户。
librewolf-styling-warning1 = 关闭后：使用默认浏览器外观。建议只加载信任来源的 CSS 主题，恶意样式可能窃取输入内容。
librewolf-xorigin-ref-description = 开启后：只在同一网站内跳转时才发送来源信息，访问外部网站时不暴露您从哪个页面而来。
librewolf-xorigin-ref-warning1 = 开启后：跨站跳转不再发送来源信息，可能使依赖来源校验的网站（登录跳转、防盗链等）无法正常工作；关闭后，所有网站都能看到您从哪个页面跳转而来。
librewolf-webgl-description = 开启后：网页可以使用 WebGL 渲染 3D 图形，但可能被用来识别您的设备（指纹追踪）。
librewolf-webgl-warning1 = 关闭后：增强隐私，但使用 WebGL 的网页（如 3D 地图、在线游戏）可能无法正常显示。
librewolf-rfp-description = 开启后：统一隐藏浏览器特征（屏幕分辨率、时区、字体、语言等），使您看起来与其他用户相同，极大增强隐私。
librewolf-rfp-warning1 = 关闭后：浏览器特性完全暴露，网站可轻松识别和追踪您。部分网站可能依赖这些特性正常工作。
librewolf-letterboxing-description = 开启后：浏览器窗口尺寸将被限制为几个标准值，防止网站通过窗口大小识别和追踪您。窗口两侧可能出现黑边。
librewolf-letterboxing-warning1 = 关闭后：网站可以通过您的窗口尺寸辅助识别您的身份。此功能需要先开启「防指纹追踪」才会生效。
librewolf-goog-safe-description = 如果您担心恶意软件和网络钓鱼，请考虑启用。
librewolf-goog-safe-warning1 = 因审查顾虑而默认禁用，但推荐普通用户开启。所有检查在本地进行。
librewolf-goog-safe-download-description = 允许安全浏览扫描下载文件以识别可疑内容。
librewolf-goog-safe-download-warning1 = 所有检查在本地进行。

librewolf-signatures-checkbox =
    .label = 要求扩展签名
librewolf-signatures-description = 开启后：仅允许安装经 Mozilla 签名的扩展，防止恶意扩展侵害浏览器安全。
librewolf-signatures-warning1 = 关闭后：允许安装未签名扩展，方便开发者测试自编扩展。请谨慎安装来源不明的扩展。

librewolf-pdfjs-scripting-checkbox =
    .label = 允许 PDF 查看器执行脚本
librewolf-pdfjs-scripting-description = 开启后：PDF 文件可执行 JavaScript，支持交互式表单和动态内容。部分 PDF 表单依赖此功能。
librewolf-pdfjs-scripting-warning1 = 关闭后：禁止 PDF 文件执行脚本，防止基于 PDF 的安全攻击。绝大多数 PDF 文档仍可正常查看。
librewolf-config-link = 所有高级设置 (about:config)
librewolf-open-profile = 故障排除信息 (about:support)
librewolf-debug = 调试附加组件
vantage-privacy-dashboard-link = 隐私保护仪表板

content-blocking-section-top-level-description = Vantage 默认支持并启用严格模式下的增强跟踪保护。这是浏览器中最重要的设置之一，因为它提供状态分区、严格的阻止列表和其他精妙的隐私功能。我们不建议更改为其他模式。

vantage-nova-checkbox =
    .label = 启用 Nova 新界面
vantage-nova-description = Nova 是 Firefox 153 引入的新外观（圆润标签、浮动工具栏）。开启后 Vantage 主题会自动切换为 Nova 适配配色（蓝绿渐变标题栏）。切换即时生效。

vantage-findbar-position-checkbox =
    .label = 查找栏显示在右上角

# 配置备份与恢复
vantage-backup-heading = 配置备份与恢复
vantage-backup-description = 将浏览器配置（书签、历史、扩展、设置）导出为压缩包，或从备份恢复。恢复会覆盖当前配置并重启浏览器。
vantage-backup-export-button = 导出备份…
vantage-backup-export-title = 导出配置备份
vantage-backup-export-success = 配置已成功导出。
vantage-backup-export-fail = 导出失败：{ $error }
vantage-backup-import-button = 从备份恢复…
vantage-backup-import-title = 从备份恢复配置
vantage-backup-import-invalid = 所选文件不是有效的 Vantage 配置备份。
vantage-backup-import-invalid-path = 备份包含非法路径，已拒绝恢复。
vantage-backup-import-confirm-title = 恢复配置
vantage-backup-import-confirm = 这将覆盖当前所有配置（书签、历史、设置、扩展）并重启浏览器。恢复前会自动备份当前配置。确定继续吗？
vantage-backup-import-backup-fail = 自动备份当前配置失败：{ $error }
vantage-backup-import-locked = 部分文件被占用，无法替换（{ $files }…）。请关闭浏览器后重新恢复。您原有的配置备份是安全的。
vantage-backup-import-done = 配置已恢复，浏览器即将重启。

vantage-backup-export-confirm-title = 导出配置备份
vantage-backup-export-confirm = 备份将包含敏感数据：Cookie（网站登录状态）、浏览历史、表单记录和网站数据。登录密码已排除，以保障安全。请妥善保管备份文件，切勿分享给他人。继续吗？

vantage-download-resume-checkbox =
    .label = 断点续传
vantage-download-resume-description = 启用后：下载中断时（例如浏览器被关闭），点击“重试”可从断点继续，无需重新下载整个文件。仅在启用多线程下载时生效。


vantage-download-cancelkeep-checkbox =
    .label = 取消时保留数据（可暂停并恢复）
vantage-download-cancelkeep-description = 启用后，取消正在进行的下载会将其暂停并保留已下载的数据，可随时从断点继续。停用后，取消会清除已下载的数据（与标准下载管理器一致；因关闭浏览器或崩溃而中断的下载仍可在重启后恢复）。仅在启用断点续传时生效。
vantage-download-minsize-description = 小于此尺寸的文件使用单线程下载（强行分片只会更慢）；更大的文件才会拆分为多份并行下载，最多不超过上方设置的最大连接数。

# ---- 指纹随机化（FPP）----
vantage-fpp-heading = 指纹随机化
vantage-fpp-checkbox =
    .label = 启用指纹随机化（FPP）
vantage-fpp-preset-label = 预设：
vantage-fpp-preset-off =
    .label = 关闭
vantage-fpp-preset-basic =
    .label = 基础
vantage-fpp-preset-enhanced =
    .label = 增强
vantage-fpp-preset-custom =
    .label = 自定义
vantage-fpp-canvas =
    .label = Canvas
vantage-fpp-webgl =
    .label = WebGL
vantage-fpp-audio =
    .label = 音频
vantage-fpp-font =
    .label = 字体
vantage-fpp-screen =
    .label = 屏幕/窗口
vantage-fpp-tz =
    .label = 时区/语言
vantage-fpp-pbmode-checkbox =
    .label = 隐私窗口也启用
vantage-fpp-description = 对可被指纹化的表面（Canvas、WebGL、音频、字体、屏幕、时区）加入随机噪声，降低跨站追踪。“基础”使用 Firefox 自带默认项，“增强”打开全部随机化项，“自定义”可逐项勾选。注意：启用「抵抗指纹」（上方）时以其为准。
vantage-fpp-warning1 = 随机化可能影响少数网站（地图、绘图、部分媒体）。如遇问题可关闭。

librewolf-webrtc-ip-warning1 = 关闭后：WebRTC 可能向网页暴露您的内网 IP 地址。

librewolf-tabs-unload-description = 开启后：内存紧张时浏览器会自动休眠不活跃的标签页以释放内存。
librewolf-tabs-unload-warning1 = 开启后：被休眠的页面再次打开时会重新加载，未提交的表单内容、滚动位置或播放进度可能丢失。

# 风险操作确认弹窗（pref-pane）
vantage-confirm-xorigin-title = 开启「限制跨域引用」？
vantage-confirm-xorigin-body = 跨站跳转时不再发送来源信息，可能导致大量依赖来源校验的网站（登录跳转、防盗链、支付回跳等）无法正常工作。确定开启吗？
vantage-confirm-xorigin-ok = 仍然开启
vantage-confirm-xorigin-cancel = 取消

vantage-confirm-dohmode-title = 选择「仅 DoH（不回退）」？
vantage-confirm-dohmode-body = 若 DoH 服务器不可达或被网络阻断，将无法解析域名、所有网页都打不开。除非您确定网络允许，建议保留「优先（回退系统 DNS）」。确定切换吗？
vantage-confirm-dohmode-ok = 仍然切换
vantage-confirm-dohmode-cancel = 取消

vantage-confirm-rfp-title = 开启「防指纹追踪」？
vantage-confirm-rfp-body = 浏览器将向所有网站呈现统一的特征，可能导致很多网站显示异常或功能失效。确定开启吗？
vantage-confirm-rfp-ok = 仍然开启
vantage-confirm-rfp-cancel = 取消

vantage-confirm-fpp-title = 开启指纹随机化？
vantage-confirm-fpp-body = 会对 Canvas、WebGL、音频、字体、屏幕、时区加入随机噪声，地图、绘图工具和部分媒体可能渲染异常。确定开启吗？
vantage-confirm-fpp-ok = 仍然开启
vantage-confirm-fpp-cancel = 取消

vantage-confirm-webgl-title = 关闭 WebGL？
vantage-confirm-webgl-body = 网页将无法渲染 WebGL 内容，3D 地图、在线游戏和部分视频效果可能无法显示。确定关闭吗？
vantage-confirm-webgl-ok = 仍然关闭
vantage-confirm-webgl-cancel = 取消

vantage-confirm-ipv6-title = 关闭 IPv6？
vantage-confirm-ipv6-body = 仅支持 IPv6 的网络或网站可能无法访问。确定关闭吗？
vantage-confirm-ipv6-ok = 仍然关闭
vantage-confirm-ipv6-cancel = 取消

vantage-confirm-signatures-title = 关闭「要求扩展签名」？
vantage-confirm-signatures-body = 关闭后将允许安装未签名的扩展，恶意扩展可能窃取数据或控制浏览器。确定关闭吗？
vantage-confirm-signatures-ok = 仍然关闭
vantage-confirm-signatures-cancel = 取消

vantage-confirm-pdfjs-title = 开启「允许 PDF 查看器执行脚本」？
vantage-confirm-pdfjs-body = PDF 文件将可以执行 JavaScript，可能被用于攻击（脚本注入、数据外泄）。确定开启吗？
vantage-confirm-pdfjs-ok = 仍然开启
vantage-confirm-pdfjs-cancel = 取消

# Vantage：侧栏悬停自动弹出（左侧边缘）
vantage-sidebar-hover-checkbox =
    .label = 鼠标移到窗口左侧自动弹出侧栏
vantage-sidebar-hover-description = 鼠标移到窗口最左侧，侧栏以浮层弹出、不推挤页面；点侧栏以外或按 Esc 收起。<b data-l10n-name="pinned">开启后侧栏固定在左侧，无法再移动到右侧。</b>

# Vantage：工作区（配置文件 + 标签页群组）
vantage-workspace-heading = 工作区
vantage-workspace-description = 用「配置文件」隔离不同身份（各自拥有书签、扩展和登录状态），用「标签页群组」在同一个身份下按项目整理标签页。
vantage-workspace-profiles-button = 管理配置文件…
vantage-workspace-tabgroups-button = 打开标签页群组
vantage-workspace-note = 工具栏上的「工作区」按钮可快速打开这些入口。切换配置文件会打开另一个浏览器窗口；不同配置文件之间不共享登录状态和扩展。

# Vantage: taskbar tabs
vantage-taskbar-tabs-checkbox =
    .label = 在地址栏显示「添加到任务栏」按钮
vantage-taskbar-tabs-description = 仅 Windows；Linux 视桌面环境而定。


# Vantage：自定义同步服务器
vantage-sync-server-heading = 同步
vantage-sync-server-description = 默认使用 Mozilla 的账号与同步服务。选择下面的「使用自定义服务器」可改用自建的 Firefox Accounts 服务器。
vantage-sync-server-official =
    .label = 使用 Mozilla 官方服务器
vantage-sync-server-custom =
    .label = 使用自定义服务器
vantage-sync-server-url-label = 服务器地址
vantage-sync-server-test = 测试连接
vantage-sync-server-save = 保存
vantage-sync-server-testing = 正在测试连接…
vantage-sync-server-ok = 连接成功，服务器提供了所需的账号与同步配置。
vantage-sync-server-fail = 连接失败：{ $error }
vantage-sync-server-invalid = 请输入有效的服务器地址（以 https:// 开头）。
vantage-sync-server-saved = 已保存。请重启浏览器并重新登录后生效。
vantage-sync-server-saved-signed-in = 已保存。请先退出当前账号再重新登录，否则不会切换到新服务器。
vantage-sync-server-reset-done = 已切换回 Mozilla 官方服务器。请重启浏览器并重新登录。
vantage-sync-server-locked = 此设置由管理员锁定，无法修改。
vantage-sync-server-signed-in = 当前已登录：切换服务器前必须先退出登录，否则新服务器不会生效。
vantage-sync-server-sync-disabled = Firefox 同步当前已关闭。请先勾选上方的「启用 Firefox 同步」并重启浏览器，否则自定义服务器不会生效。
vantage-sync-server-note = 服务器根地址需提供 /.well-known/fxa-client-configuration，例如 https://sync.example.com。只填写你信任的服务器：登录信息会发送到该服务器。切换前请先退出登录。

vantage-profile-location-heading = 配置文件位置
vantage-profile-location-description = 把配置文件保存到其他文件夹，可选择同时迁移当前配置。修改后重启 Vantage 生效。
vantage-profile-location-current = 当前配置文件目录：{ $path }
vantage-profile-location-path-label = 文件夹
vantage-profile-location-browse = 浏览…
vantage-profile-location-save = 保存
vantage-profile-location-reset = 恢复默认
vantage-profile-location-saved = 已保存。重启 Vantage 后使用新位置。
vantage-profile-location-reset-done = 已恢复默认。重启 Vantage 后回到默认位置。
vantage-profile-location-failed = 保存失败：{ $error }
vantage-profile-location-note = 此设置不属于同步。迁移后旧目录会保留，确认不再需要后可自行删除。

vantage-profile-migration-title = 迁移配置文件
vantage-profile-migration-message = 要把当前配置复制到新目录吗？复制会在下次启动时进行。
vantage-profile-migration-retention = 旧目录会保留，不会自动删除；确认新配置正常后可自行删除。
vantage-profile-migration-nonempty = 目标目录非空，无法自动迁移。你仍然可以仅切换目录。
vantage-profile-migration-migrate = 迁移并重启
vantage-profile-migration-switch = 仅切换目录，不复制
vantage-profile-migration-cancel = 取消
vantage-profile-switch-warning = 当前配置<b>不会复制</b>到新目录。继续后将切换到新目录并重启 Vantage；若新目录为空，会使用全新配置。旧目录会保留。
vantage-profile-switch-confirm = 仍然切换并重启
vantage-profile-reset-confirm-title = 恢复默认位置
vantage-profile-reset-confirm = 将不再使用当前目录，下次启动回到默认目录。当前配置<b>不会被复制或移动</b>。
vantage-profile-reset-confirm-action = 恢复默认
vantage-profile-target-not-profile = 目标目录非空，且不像 Vantage 配置目录。请选择空目录，或包含已有配置的目录。
vantage-profile-switch-warning-nonempty = 目标目录已有配置。仅切换会直接使用该目录中的现有数据，<b>不会复制</b>当前配置。继续后将重启 Vantage 生效。
vantage-profile-location-warning = 迁移会复制当前配置到新目录；选择「仅切换目录」则<b>不会复制</b>任何数据。

vantage-chromium-ext-heading = Chrome 插件兼容
vantage-chromium-ext-description = 把 Chrome 插件（.crx 或 .zip）导入为未签名扩展。实验功能：兼容范围有限，启用后会关闭整个浏览器的扩展签名校验。
vantage-chromium-ext-button = 打开 Chrome 插件兼容…
vantage-chromium-ext-note = 只安装你信任的文件。Chrome 插件未经 Mozilla 审核。之后关闭此功能会禁用通过它安装的未签名扩展。
performance-allow-hw-accel =
    .label = 自动启用硬件加速（重启浏览器后生效）
    .accesskey = r
