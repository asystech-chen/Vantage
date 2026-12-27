session-restore-learn-more = What if it does not work?

## Vantage preferences

# Sidebar
pane-librewolf-title = Vantage
category-librewolf =
    .tooltiptext = about:config changes, logically grouped and easily accessible

# Main content
# About Vantage
vantage-about-heading = About Vantage
vantage-about-version = Version { $version }
vantage-about-update-checking = Checking for updates…
vantage-about-update-available = A new version is available — visit the official site to download
vantage-about-up-to-date = You are up to date

vantage-update-heading = Update
vantage-update-checkbox =
    .label = Automatically check for updates
vantage-theme-checkbox =
    .label = Enable Vantage Theme
vantage-theme-description = Applies Vantage's blue-green palette and rounded toolbars and tabs. Takes effect immediately; steps aside when a third-party theme is active and never modifies your userChrome.css.

vantage-update-description = Check for new versions of Vantage on startup. You will be notified when a new version is available, but updates will not be installed automatically.

vantage-ai-heading = AI Sidebar
vantage-ai-checkbox =
    .label = Enable AI chat in the sidebar
vantage-ai-description = Open AI chatbots in the sidebar. Supports DeepSeek, Qwen, Doubao, ChatGPT, Gemini, and Claude. Your conversations go directly to the provider — Vantage does not collect or process any data.
vantage-ai-sidebar-checkbox =
    .label = Show new sidebar
vantage-ai-sidebar-description = When enabled: quickly access bookmarks, tabs from your phone, AI chatbots and more, without getting distracted from your current view. When disabled: the new sidebar is hidden; enabling AI chat in the sidebar will show it again.

librewolf-header = Vantage Preferences
librewolf-warning-title = Heads up!
librewolf-warning-description = We carefully choose default settings to focus on privacy and security. When changing these settings, read the descriptions to understand the implications of those changes.

# Page Layout
librewolf-general-heading = Browser Behaviour
librewolf-extension-update-checkbox =
    .label = Update add-ons automatically
librewolf-sync-checkbox =
    .label = Enable Firefox Sync
librewolf-autocopy-checkbox =
    .label = Enable middle click paste
librewolf-styling-checkbox = 
    .label = Allow userChrome.css customization

librewolf-network-heading = Networking
librewolf-ipv6-checkbox =
    .label = Enable IPv6
vantage-doh-checkbox =
    .label = Enable DNS over HTTPS (DoH)
vantage-doh-mode-label = DoH mode:
vantage-doh-mode-fallback =
    .label = Prefer DoH (fall back to system DNS when unavailable)
vantage-doh-mode-only =
    .label = DoH only (no fallback)
vantage-doh-description = When enabled: DNS queries are encrypted and resolved through the DNS provider selected below (default: AliDNS). Falls back to system DNS when DoH is unavailable, so intranet and VPN access keeps working.
vantage-doh-provider-label = DNS provider:
vantage-doh-provider-custom =
    .label = Custom…
vantage-doh-custom-label = Custom DoH URL:

librewolf-privacy-heading = Privacy
librewolf-webrtc-ip-checkbox =
    .label = Limit WebRTC local IP exposure
librewolf-webrtc-ip-description = Restrict WebRTC to use only the default network interface, preventing local IP address leaks.
librewolf-font-vis-checkbox =
    .label = Limit font visibility
librewolf-font-vis-description = Only expose base system fonts to websites, preventing font fingerprinting. Does not affect how fonts are rendered on pages.
vantage-insecure-field-warning-checkbox =
    .label = Also show “connection is not secure” warning on LAN pages
vantage-insecure-field-warning-description = By default the warning appears only on public HTTP pages. Enable this to show it on LAN pages too, including IP addresses and local hostnames.
vantage-enterprise-roots-checkbox =
    .label = Trust system root certificates (local/enterprise certificates)
vantage-enterprise-roots-description = When enabled, the browser uses the operating system certificate store, so sites signed by locally or internally installed self-signed/proxy root CAs are accepted. Restart the browser for the change to take effect.
vantage-enterprise-roots-warning = Trusting the system certificate store also trusts any root certificate installed there. Enable this only if you know where those certificates come from.

librewolf-xorigin-ref-checkbox =
    .label = Limit cross-origin referrers

librewolf-broken-heading = Fingerprinting
librewolf-webgl-checkbox =
    .label = Enable WebGL
librewolf-rfp-checkbox =
    .label = Enable ResistFingerprinting
librewolf-letterboxing-checkbox =
    .label = Enable letterboxing

librewolf-security-heading = Security
librewolf-goog-safe-checkbox =
    .label = Enable Google Safe Browsing
librewolf-goog-safe-download-checkbox =
    .label = Scan downloads

# In-depth descriptions
librewolf-extension-update-description = Keep extensions up to date without manual intervention. A good choice for your security.
librewolf-extension-update-warning1 = If you don't review the code of your extensions before every update, you should enable this option.

librewolf-ipv6-description = Allow { -brand-short-name } to connect using IPv6.
librewolf-ipv6-warning1 = Instead of blocking IPv6 in the browser, we suggest enabling the IPv6 privacy extension in your OS.
librewolf-sync-description = Sync your data with other browsers. Requires restart.
librewolf-sync-warning1 = Firefox Sync encrypts data locally before transmitting it to the server.

librewolf-autocopy-description = Select some text to copy it, then paste it with a middle-mouse click.

librewolf-download-tmp-checkbox =
    .label = Save downloads to temporary directory
librewolf-download-tmp-description = When enabled: Downloaded files are saved to the system temporary directory and automatically cleaned up when the browser closes, preventing data traces.
librewolf-download-tmp-warning1 = When disabled: Files are saved directly to your download folder for easier access. Note that downloaded files may leave recoverable traces even after deletion.

# Download speedup
vantage-download-speed-heading = Download Speedup
vantage-download-mt-checkbox =
    .label = Enable multi-threaded downloads
vantage-download-mt-description = When enabled: Files from servers that support range requests are downloaded in parallel segments and merged, speeding up large downloads. Disable if downloads fail on certain websites.
vantage-download-maxparts-label = Maximum connections:
vantage-download-maxparts-warning = More than 8 connections may be rate-limited or blocked by some websites.
vantage-download-minsize-label = Minimum file size for multi-threading:
vantage-download-minsize-unit = MB
vantage-download-tmpdir-label = Part cache directory:
vantage-download-tmpdir-browse = Browse…
vantage-download-tmpdir-hint = Leave empty to use the user cache directory. Choose a location with enough free space for large downloads.
vantage-download-tmpdir-picker-title = Choose part cache directory

librewolf-tabs-heading = Tab Behaviour
librewolf-tabs-scroll-checkbox =
    .label = Scroll to switch tabs
librewolf-tabs-dblclick-checkbox =
    .label = Double-click to close tab
librewolf-tabs-urlbar-checkbox =
    .label = Open address bar in new tab
librewolf-tabs-bookmarks-checkbox =
    .label = Open bookmarks in new tab
librewolf-tabs-search-checkbox =
    .label = Open search in new tab
librewolf-tabs-ctrlTab-checkbox =
    .label = Ctrl+Tab by recent use
librewolf-tabs-unload-checkbox =
    .label = Sleep inactive tabs under memory pressure

librewolf-styling-description = When enabled: Customize the browser appearance (toolbar, tabs, etc.) via a userChrome.css file. Ideal for advanced users who want a personalized look.
librewolf-styling-warning1 = When disabled: Uses the default browser appearance. Only load CSS themes from trusted sources — malicious stylesheets could capture your input.

librewolf-xorigin-ref-description = When enabled: Only sends source page info when navigating within the same website. External sites won't know which page you came from.
librewolf-xorigin-ref-warning1 = When enabled: cross-site navigation no longer sends referrer information, which may break sites that rely on referrer checks (login redirects, hotlink protection). When disabled: every site can see which page you came from.

librewolf-webgl-description = When enabled: Websites can use WebGL for 3D graphics, but it may also be used to identify your device (fingerprinting).
librewolf-webgl-warning1 = When disabled: Better privacy, but websites using WebGL (3D maps, browser games) may not work correctly.

librewolf-rfp-description = When enabled: Hides browser characteristics (screen resolution, time zone, fonts, language, etc.), making you look identical to other users. Greatly enhances privacy.
librewolf-rfp-warning1 = When disabled: Your browser characteristics are fully exposed, making you easily trackable. Some websites rely on these for normal operation.

librewolf-letterboxing-description = When enabled: Window size is rounded to standard values, preventing websites from tracking you by your window dimensions. Black bars may appear on the sides.
librewolf-letterboxing-warning1 = When disabled: Websites can use your window size to help identify you. Requires ResistFingerprinting to be enabled first.

librewolf-goog-safe-description = If you are worried about malware and phishing, consider enabling it.
librewolf-goog-safe-warning1 = Disabled over censorship concerns but recommended for less advanced users. All the checks happen locally.

librewolf-goog-safe-download-description = Allow Safe Browsing to scan your downloads to identify suspicious files.
librewolf-goog-safe-download-warning1 = All the checks happen locally.

librewolf-signatures-checkbox =
    .label = Require signed add-ons
librewolf-signatures-description = When enabled: Only add-ons signed by Mozilla can be installed, protecting you from potentially malicious extensions.
librewolf-signatures-warning1 = When disabled: Unsigned add-ons can be installed, which is useful for developers testing their own extensions. Exercise caution with add-ons from unknown sources.

librewolf-pdfjs-scripting-checkbox =
    .label = Allow JavaScript in PDF viewer
librewolf-pdfjs-scripting-description = When enabled: PDF files can execute JavaScript, enabling interactive forms and dynamic content. Some PDF forms require this to function correctly.
librewolf-pdfjs-scripting-warning1 = When disabled: JavaScript execution in PDF files is blocked, protecting you from PDF-based attacks. Most PDF documents will still display correctly.

# Footer
librewolf-footer = Useful links
librewolf-config-link = All advanced settings (about:config)
librewolf-open-profile = Troubleshooting Information (about:support)

librewolf-debug = Debug Add-ons
vantage-privacy-dashboard-link = Privacy Dashboard

content-blocking-section-top-level-description = Vantage supports and enables Enhanced Tracking Protection in strict mode by default. This is one of the most important settings in the browser, as it provides state partitioning, strict blocklists, and other nuanced privacy features. We do not recommend changing to a different mode.

vantage-nova-checkbox =
    .label = Enable Nova interface
vantage-nova-description = Nova is the new Firefox 153 appearance (rounded tabs, floating toolbar). When enabled, the Vantage theme switches to its Nova-adapted colours (blue-green gradient title bar). Takes effect immediately.

vantage-findbar-position-checkbox =
    .label = Find bar in the top-right corner

# Profile backup & restore
vantage-backup-heading = Profile Backup & Restore
vantage-backup-description = Export your profile (bookmarks, history, extensions, settings) as a ZIP archive, or restore from a backup. Restoring overwrites the current configuration and restarts the browser.
vantage-backup-export-button = Export Backup…
vantage-backup-export-title = Export Profile Backup
vantage-backup-export-success = Profile exported successfully.
vantage-backup-export-fail = Export failed: { $error }
vantage-backup-import-button = Restore from Backup…
vantage-backup-import-title = Restore Profile from Backup
vantage-backup-import-invalid = The selected file is not a valid Vantage profile backup.
vantage-backup-import-invalid-path = The backup contains illegal paths and was rejected.
vantage-backup-import-confirm-title = Restore Profile
vantage-backup-import-confirm = This will overwrite your current configuration (bookmarks, history, settings, extensions) and restart the browser. A backup of your current profile is created automatically. Continue?
vantage-backup-import-backup-fail = Failed to automatically back up the current profile: { $error }
vantage-backup-import-locked = Some files are locked and could not be replaced ({ $files }...). Please close the browser and restore again. Your previous profile backup is safe.
vantage-backup-import-done = Profile restored. The browser will restart now.

vantage-backup-export-confirm-title = Export Profile Backup
vantage-backup-export-confirm = The backup will contain sensitive data: cookies (website login sessions), browsing history, saved form data and website data. Login passwords are excluded for your safety. Please store the backup file securely and never share it. Continue?

vantage-download-resume-checkbox =
    .label = Resume interrupted downloads
vantage-download-resume-description = When enabled: if a download is interrupted before it finishes (for example, the browser is closed), clicking “Retry” continues it from where it left off instead of downloading the whole file again. Only applies when multi-connection download is enabled.


vantage-download-cancelkeep-checkbox =
    .label = Keep data when canceling (pause/resume)
vantage-download-cancelkeep-description = When enabled, canceling an active download pauses it and keeps the data already downloaded, so you can resume it from the interruption point at any time. When disabled, canceling removes the partial data, like the standard download manager (downloads interrupted by closing the browser or a crash can still be resumed after restarting). Only applies when resuming interrupted downloads is enabled.
vantage-download-minsize-description = Files smaller than this size are downloaded with a single connection (splitting them would only make them slower). Larger files are split into multiple parts, up to the maximum connections set above.

# ---- Fingerprint Randomization (FPP) ----
vantage-fpp-heading = Fingerprint Randomization
vantage-fpp-checkbox =
    .label = Enable fingerprint randomization (FPP)
vantage-fpp-preset-label = Preset:
vantage-fpp-preset-off =
    .label = Off
vantage-fpp-preset-basic =
    .label = Basic
vantage-fpp-preset-enhanced =
    .label = Enhanced
vantage-fpp-preset-custom =
    .label = Custom
vantage-fpp-canvas =
    .label = Canvas
vantage-fpp-webgl =
    .label = WebGL
vantage-fpp-audio =
    .label = Audio
vantage-fpp-font =
    .label = Fonts
vantage-fpp-screen =
    .label = Screen / window
vantage-fpp-tz =
    .label = Time zone / locale
vantage-fpp-pbmode-checkbox =
    .label = Also in private windows
vantage-fpp-description = Adds randomized noise to fingerprintable surfaces (Canvas, WebGL, audio, fonts, screen, time zone), making it harder to track you across sites. “Basic” uses Firefox’s built-in defaults; “Enhanced” turns on every randomization target; “Custom” lets you pick each one. Note: Resist Fingerprinting (above) takes precedence when it is enabled.
vantage-fpp-warning1 = Randomization can affect a few sites (maps, drawing, some media). Turn it off if you run into trouble.

librewolf-webrtc-ip-warning1 = When disabled: WebRTC may expose your local network IP address to websites.

librewolf-tabs-unload-description = When enabled: the browser unloads inactive tabs to free memory under memory pressure.
librewolf-tabs-unload-warning1 = When enabled: unloaded pages reload when you open them again; unsaved form input, scroll position or playback progress may be lost.

# Confirm dialogs for risky changes (pref-pane)
vantage-confirm-xorigin-title = Enable “Restrict cross-origin referrers”?
vantage-confirm-xorigin-body = Cross-site navigation will no longer send referrer information. Many sites that rely on referrer checks (login redirects, hotlink protection, payment returns) may stop working. Enable anyway?
vantage-confirm-xorigin-ok = Enable anyway
vantage-confirm-xorigin-cancel = Cancel

vantage-confirm-dohmode-title = Use “DoH only (no fallback)”?
vantage-confirm-dohmode-body = If the DNS-over-HTTPS server is unreachable or DoH is blocked by the network, domain names cannot be resolved and pages will not load. Unless you are sure the network allows it, keep “Prefer (fall back to system DNS)”. Switch anyway?
vantage-confirm-dohmode-ok = Switch anyway
vantage-confirm-dohmode-cancel = Cancel

vantage-confirm-rfp-title = Enable “Resist fingerprinting”?
vantage-confirm-rfp-body = The browser will present uniform characteristics to every website. Many sites may display incorrectly or lose features. Enable anyway?
vantage-confirm-rfp-ok = Enable anyway
vantage-confirm-rfp-cancel = Cancel

vantage-confirm-fpp-title = Enable fingerprint randomization?
vantage-confirm-fpp-body = Randomized noise is added to Canvas, WebGL, audio, fonts, screen and time zone. Maps, drawing tools and some media may render incorrectly. Enable anyway?
vantage-confirm-fpp-ok = Enable anyway
vantage-confirm-fpp-cancel = Cancel

vantage-confirm-webgl-title = Turn off WebGL?
vantage-confirm-webgl-body = Web pages will no longer render WebGL content. 3D maps, online games and some video effects may not display. Turn off anyway?
vantage-confirm-webgl-ok = Turn off anyway
vantage-confirm-webgl-cancel = Cancel

vantage-confirm-ipv6-title = Turn off IPv6?
vantage-confirm-ipv6-body = Sites and networks reachable only over IPv6 may become inaccessible. Turn off anyway?
vantage-confirm-ipv6-ok = Turn off anyway
vantage-confirm-ipv6-cancel = Cancel

vantage-confirm-signatures-title = Turn off “Require add-on signatures”?
vantage-confirm-signatures-body = Unsigned extensions will be allowed to install. A malicious add-on could steal data or take control of the browser. Turn off anyway?
vantage-confirm-signatures-ok = Turn off anyway
vantage-confirm-signatures-cancel = Cancel

vantage-confirm-pdfjs-title = Allow the PDF viewer to run scripts?
vantage-confirm-pdfjs-body = PDF files will be able to execute JavaScript, which can be used for attacks (script injection, data exfiltration). Enable anyway?
vantage-confirm-pdfjs-ok = Enable anyway
vantage-confirm-pdfjs-cancel = Cancel

# Vantage: sidebar auto-open on hover (left edge)
vantage-sidebar-hover-checkbox =
    .label = Auto-open the sidebar when the mouse reaches the left edge
vantage-sidebar-hover-description = Move the mouse to the left edge to pop the sidebar out as a floating panel (it does not push the page aside); click outside it or press Esc to close. <b data-l10n-name="pinned">When enabled, the sidebar stays on the left and can no longer be moved to the right.</b>

# Vantage: Workspaces (profiles + tab groups)
vantage-workspace-heading = Workspaces
vantage-workspace-description = Use Profiles to separate identities (each keeps its own bookmarks, extensions and sign-ins), and Tab Groups to organize tabs by project within the same profile.
vantage-workspace-profiles-button = Manage Profiles…
vantage-workspace-tabgroups-button = Open Tab Groups
vantage-workspace-note = The Workspaces button on the toolbar opens the same entries. Switching profiles opens another browser window; profiles do not share sign-ins or extensions.

# Vantage: taskbar tabs
vantage-taskbar-tabs-checkbox =
    .label = Show the “Add to taskbar” button in the address bar
vantage-taskbar-tabs-description = Windows only. On Linux it depends on the desktop environment.


# Vantage: custom Sync server
vantage-sync-server-heading = Sync
vantage-sync-server-description = By default Vantage uses Mozilla’s account and Sync services. Select “Use a custom server” below to use a self-hosted Firefox Accounts server instead.
vantage-sync-server-official =
    .label = Use Mozilla’s servers
vantage-sync-server-custom =
    .label = Use a custom server
vantage-sync-server-url-label = Server address
vantage-sync-server-test = Test connection
vantage-sync-server-save = Save
vantage-sync-server-testing = Testing connection…
vantage-sync-server-ok = Connection successful. The server provides the required account and Sync configuration.
vantage-sync-server-fail = Connection failed: { $error }
vantage-sync-server-invalid = Enter a valid server address starting with https://.
vantage-sync-server-saved = Saved. Restart the browser and sign in again for the change to take effect.
vantage-sync-server-saved-signed-in = Saved. Sign out of the current account first, then sign in again; otherwise the new server will not be used.
vantage-sync-server-reset-done = Switched back to Mozilla’s default servers. Restart the browser and sign in again.
vantage-sync-server-locked = This setting is managed by an administrator and cannot be changed.
vantage-sync-server-signed-in = You are currently signed in — sign out before switching servers, otherwise the new server will not take effect.
vantage-sync-server-sync-disabled = Firefox Sync is turned off. Enable “Firefox Sync” above and restart the browser first; otherwise the custom server will not be used.
vantage-sync-server-note = The server root must serve /.well-known/fxa-client-configuration, for example https://sync.example.com. Only use a server you trust: your sign-in data will be sent to it. Sign out before switching.

vantage-profile-location-heading = Profile location
vantage-profile-location-description = Store the profile in a different folder, and optionally copy the current profile there. Changes take effect after restarting Vantage.
vantage-profile-location-current = Current profile folder: { $path }
vantage-profile-location-path-label = Folder
vantage-profile-location-browse = Browse…
vantage-profile-location-save = Save
vantage-profile-location-reset = Use default
vantage-profile-location-saved = Saved. Restart Vantage to use the new location.
vantage-profile-location-reset-done = Reset. Restart Vantage to return to the default location.
vantage-profile-location-failed = Could not save the setting: { $error }
vantage-profile-location-note = This setting is not part of Sync. After migration the old folder is kept; delete it yourself when no longer needed.

vantage-profile-migration-title = Migrate profile
vantage-profile-migration-message = Copy the current profile to the new folder? The copy runs on the next start.
vantage-profile-migration-retention = The old folder is kept and will not be deleted automatically. Delete it yourself once the new profile works.
vantage-profile-migration-nonempty = The target folder is not empty, so automatic migration is unavailable. You can still switch without copying.
vantage-profile-migration-migrate = Migrate and restart
vantage-profile-migration-switch = Switch folder only, no copy
vantage-profile-migration-cancel = Cancel
vantage-profile-switch-warning = The current profile <b>will not be copied</b> to the new folder. Continuing switches to the new folder and restarts Vantage; an empty folder starts with a fresh profile. The old folder is kept.
vantage-profile-switch-confirm = Switch and restart
vantage-profile-reset-confirm-title = Restore default location
vantage-profile-reset-confirm = The current folder will no longer be used; the next start uses the default folder. The current profile <b>will not be copied or moved</b>.
vantage-profile-reset-confirm-action = Restore default
vantage-profile-target-not-profile = The target folder is not empty and does not look like a Vantage profile folder. Choose an empty folder or an existing profile folder.
vantage-profile-switch-warning-nonempty = The target folder already contains a profile. Switching uses that existing data directly and <b>will not copy</b> the current profile. Vantage will restart to apply the change.
vantage-profile-location-warning = Migrating copies the current profile to the new folder. Choosing “switch only” <b>does not copy</b> any data.

vantage-chromium-ext-heading = Chrome extension compatibility
vantage-chromium-ext-description = Import Chrome extensions (.crx or .zip) as unsigned add-ons. Experimental: compatibility is limited, and enabling it turns off add-on signature checks for the whole browser.
vantage-chromium-ext-button = Open Chrome extension compatibility…
vantage-chromium-ext-note = Only install files you trust. Chrome extensions are not reviewed by Mozilla. Turning this off later disables unsigned add-ons installed through it.
performance-allow-hw-accel =
    .label = Use hardware acceleration when available (requires browser restart)
    .accesskey = r
