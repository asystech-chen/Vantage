/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this file,
 * You can obtain one at http://mozilla.org/MPL/2.0/. */

/* import-globals-from extensionControlled.js */
/* import-globals-from preferences.js */

ChromeUtils.defineLazyGetter(this, "L10n", () => {
  return new Localization([
    "branding/brand.ftl",
    "browser/preferences/preferences.ftl",
  ]);
});

// Note: IOUtils is a native (WebIDL) global in Firefox 153+, no import needed.

  const prefsToAdd = [
  { id: "vantage.updateCheck.enabled", type: "bool" },
  { id: "browser.ml.chat.enabled", type: "bool" },
  { id: "network.dns.disableIPv6", type: "bool" },
  { id: "identity.fxaccounts.enabled", type: "bool" },
  { id: "identity.fxaccounts.autoconfig.uri", type: "string" },
  { id: "webgl.disabled", type: "bool" },
  { id: "extensions.update.enabled", type: "bool" },
  { id: "extensions.update.autoUpdateDefault", type: "bool" },
  { id: "clipboard.autocopy", type: "bool" },
  { id: "middlemouse.paste", type: "bool" },
  { id: "network.http.referer.XOriginPolicy", type: "int" },
  { id: "privacy.resistFingerprinting.letterboxing", type: "bool" },
  { id: "privacy.fingerprintingProtection", type: "bool" },
  { id: "privacy.fingerprintingProtection.pbmode", type: "bool" },
  { id: "privacy.fingerprintingProtection.overrides", type: "string" },
  { id: "browser.safebrowsing.blockedURIs.enabled", type: "bool" },
  { id: "browser.safebrowsing.provider.google4.gethashURL", type: "string" },
  { id: "browser.safebrowsing.provider.google4.updateURL", type: "string" },
  { id: "browser.safebrowsing.provider.google.gethashURL", type: "string" },
  { id: "browser.safebrowsing.provider.google.updateURL", type: "string" },
  { id: "toolkit.legacyUserProfileCustomizations.stylesheets", type: "bool" },
  { id: "toolkit.tabbox.switchByScrolling", type: "bool" },
  { id: "browser.tabs.closeTabByDblclick", type: "bool" },
  { id: "browser.urlbar.openintab", type: "bool" },
  { id: "browser.tabs.loadBookmarksInTabs", type: "bool" },
  { id: "browser.search.openintab", type: "bool" },
  { id: "browser.ctrlTab.sortByRecentlyUsed", type: "bool" },
  { id: "vantage.theme.enabled", type: "bool" },
  { id: "browser.nova.enabled", type: "bool" },
  { id: "vantage.findbar.topright", type: "bool" },
  { id: "vantage.sidebar.hover-autohide.enabled", type: "bool" },
  { id: "vantage.security.insecure-field-warning.show-on-local", type: "bool" },
  { id: "security.enterprise_roots.enabled", type: "bool" },
  { id: "xpinstall.signatures.required", type: "bool" },
  { id: "browser.download.start_downloads_in_tmp_dir", type: "bool" },
  { id: "pdfjs.enableScripting", type: "bool" },
  { id: "media.peerconnection.ice.default_address_only", type: "bool" },
  { id: "layout.css.font-visibility", type: "int" },
  { id: "vantage.download.multithread", type: "bool" },
  { id: "vantage.download.multithread.resume", type: "bool" },
  { id: "vantage.download.multithread.cancelKeepData", type: "bool" },
  { id: "vantage.download.multithread.maxParts", type: "int" },
  { id: "vantage.download.multithread.minSize", type: "int" },
  { id: "vantage.download.multithread.tmpDir", type: "string" },
  { id: "network.trr.mode", type: "int" },
  { id: "network.trr.uri", type: "string" },
  { id: "browser.tabs.unloadOnLowMemory", type: "bool" },
  { id: "browser.taskbarTabs.enabled", type: "bool" },
];
  for (let p of prefsToAdd) {
    try { Preferences.add(p); } catch (e) { /* already registered */ }
  }

var gLibrewolfPane = {
  _pane: null,

  // called when the document is first parsed
  init() {
    this._pane = document.getElementById("paneVantage");

    // ---- About Vantage：版本号 + 更新检查 + 链接按钮 ----
    this.initAboutVantage();

    // ---- 工作区：配置文件 + 标签页群组入口 ----
    this.initWorkspace();

    // ---- Chrome 插件兼容（实验功能）----
    this.initChromiumExtensions();

    // ---- 同步服务器：默认 Mozilla，可切换为自建 Firefox Accounts ----
    this.initSyncServer();

    // ---- 配置文件位置（vantage-profile.ini，启动时由源码补丁读取）----
    this.initProfileLocation().catch(() => {});

    // Set all event listeners on checkboxes
    // AI Chat（主开关，browser.ml.chat.enabled）：勾选时若新侧栏未显示（sidebar.revamp=false）
    // 则自动启用——与设置-常规「显示侧栏」同 pref、同 enabledViaSettings 副作用；
    // 同时直接打开 AI 聊天面板（viewGenaiChatSidebar），无需再到侧栏设置里手动添加 AI 机器人。
    // 取消勾选不影响侧栏显示；侧栏由子开关（vantage-ai-sidebar-checkbox）独立控制。
    document.getElementById("vantage-ai-checkbox").addEventListener("command", () => {
      if (!document.getElementById("vantage-ai-checkbox").checked) {
        return;
      }
      // 确保侧栏工具列表里有 "aichat"，否则侧栏设置里 AI 聊天机器人不会被勾上
      // （等价于 SidebarManager.updateToolsPref("aichat", true)）
      const SIDEBAR_TOOLS = "sidebar.main.tools";
      let tools = Services.prefs.getStringPref(SIDEBAR_TOOLS, "");
      let list = tools ? tools.split(",") : [];
      if (!list.includes("aichat")) {
        list.push("aichat");
        Services.prefs.setStringPref(SIDEBAR_TOOLS, list.join());
      }
      // 同步 Firefox 官方「AI 控件」状态：上游语义下开启聊天机器人会把
      // browser.ai.control.sidebarChatbot 置 available，否则官方 AI 设置页
      // （about:preferences#ai）会把它显示成“已阻止”，与这里不一致。
      Services.prefs.setStringPref(
        "browser.ai.control.sidebarChatbot",
        "available"
      );
      const win =
        window.browsingContext?.topChromeWindow ||
        Services.wm.getMostRecentWindow("navigator:browser");
      if (!Services.prefs.getBoolPref("sidebar.revamp", true)) {
        Services.prefs.setBoolPref("sidebar.revamp", true);
        win?.SidebarController?.enabledViaSettings?.(true);
      }
      // 等一帧让 revamp/AI pref 的观察者先跑完，再打开 AI 聊天面板
      setTimeout(() => {
        win?.SidebarController?.show("viewGenaiChatSidebar")?.catch?.(() => {});
      }, 0);
    });

    // 鼠标移到窗口左侧自动弹出侧栏：切换时同步 pref；开启时自动展开下方说明
    const vantageSidebarHoverCb = document.getElementById(
      "vantage-sidebar-hover-checkbox"
    );
    if (vantageSidebarHoverCb) {
      vantageSidebarHoverCb.addEventListener("command", () => {
        Services.prefs.setBoolPref(
          "vantage.sidebar.hover-autohide.enabled",
          vantageSidebarHoverCb.checked
        );
        if (vantageSidebarHoverCb.checked) {
          const collapse = document.getElementById(
            "vantage-sidebar-hover-collapse"
          );
          if (collapse) {
            collapse.checked = true;
          }
        }
      });
    }

    setBoolSyncListeners(
      "vantage-update-checkbox",
      ["vantage.updateCheck.enabled"],
      [true],
    );
    setBoolSyncListeners(
      "librewolf-extension-update-checkbox",
      ["extensions.update.autoUpdateDefault", "extensions.update.enabled"],
      [true,                                  true                       ],
    );
    setBoolSyncListeners(
      "librewolf-ipv6-checkbox",
      ["network.dns.disableIPv6"],
      [false,                   ],
    );
    setBoolSyncListeners(
      "librewolf-sync-checkbox",
      ["identity.fxaccounts.enabled"],
      [true,                   ],
    );
    setBoolSyncListeners(
      "librewolf-autocopy-checkbox",
      ["clipboard.autocopy", "middlemouse.paste"],
      [true,                 true               ],
    );
    setBoolSyncListeners(
      "librewolf-styling-checkbox",
      ["toolkit.legacyUserProfileCustomizations.stylesheets"],
      [true,                                                ],
    );

    setBoolSyncListeners(
      "librewolf-tabs-scroll-checkbox",
      ["toolkit.tabbox.switchByScrolling"],
      [true],
    );
    setBoolSyncListeners(
      "librewolf-tabs-dblclick-checkbox",
      ["browser.tabs.closeTabByDblclick"],
      [true],
    );
    setBoolSyncListeners(
      "librewolf-tabs-urlbar-checkbox",
      ["browser.urlbar.openintab"],
      [true],
    );
    setBoolSyncListeners(
      "librewolf-tabs-bookmarks-checkbox",
      ["browser.tabs.loadBookmarksInTabs"],
      [true],
    );
    setBoolSyncListeners(
      "librewolf-tabs-search-checkbox",
      ["browser.search.openintab"],
      [true],
    );
    setBoolSyncListeners(
      "librewolf-tabs-ctrlTab-checkbox",
      ["browser.ctrlTab.sortByRecentlyUsed"],
      [true],
    );

    // ---- 字体可见性（int pref：1=Base / 2=LangPack / 3=User；勾选=启用限制）----
    // 真正生效的 pref 是 layout.css.font-visibility（由 FontVisibilityProvider 读取），
    // 旧实现错写成 layout.css.font-visibility.level（无人读取 → 开关无效）。
    // 该 checkbox 没有 preference 属性，靠手动同步（含初始化）。
    const fontVisBox = document.getElementById("librewolf-font-vis-checkbox");
    if (fontVisBox) {
      const FONT_VIS_PREF = "layout.css.font-visibility";
      const FONT_VIS_ON = 1; // Base：只用系统基础字体（限制最严）
      const FONT_VIS_OFF = 3; // User：允许用户安装的字体
      const syncFontVis = () => {
        fontVisBox.checked =
          Services.prefs.getIntPref(FONT_VIS_PREF, FONT_VIS_OFF) < FONT_VIS_OFF;
      };
      fontVisBox.addEventListener("command", () => {
        Services.prefs.setIntPref(
          FONT_VIS_PREF,
          fontVisBox.checked ? FONT_VIS_ON : FONT_VIS_OFF
        );
      });
      Preferences.get(FONT_VIS_PREF).on("change", syncFontVis);
      window.addEventListener("load", syncFontVis, { once: true });
      syncFontVis();
    }

    setBoolSyncListeners(
      "vantage-theme-checkbox",
      ["vantage.theme.enabled"],
      [true],
    );

    // Vantage 主题让位由 CSS 的 lwtheme 条件实时处理（第三方主题激活 → 规则自动失效）

    setBoolSyncListeners(
      "librewolf-download-tmp-checkbox",
      ["browser.download.start_downloads_in_tmp_dir"],
      [true],
    );

    setBoolSyncListeners(
      "librewolf-webrtc-ip-checkbox",
      ["media.peerconnection.ice.default_address_only"],
      [true],
    );

    setBoolSyncListeners(
      "librewolf-webgl-checkbox",
      ["webgl.disabled"],
      [false           ],
    );
    setBoolSyncListeners(
      "librewolf-rfp-checkbox",
      ["privacy.resistFingerprinting"],
      [true                          ],
    );

    setBoolSyncListeners(
      "librewolf-letterboxing-checkbox",
      ["privacy.resistFingerprinting.letterboxing"],
      [true                                       ],
    );

    // ---- 指纹随机化（FPP）：主开关 + 预设 + 细项 ----
    // 复用标准 pref：主开关=privacy.fingerprintingProtection，
    // 细项=privacy.fingerprintingProtection.overrides（"+Target,-Target" 逗号串），
    // 隐私窗口=privacy.fingerprintingProtection.pbmode。
    // 默认全部保持现状（关）；启用「抵抗指纹（RFP）」时以其为准。
    const fppCheckbox = document.getElementById("vantage-fpp-checkbox");
    const fppPreset = document.getElementById("vantage-fpp-preset");
    const fppPresetRow = document.getElementById("vantage-fpp-preset-row");
    if (fppCheckbox && fppPreset) {
      const FPP_PREF = "privacy.fingerprintingProtection";
      const FPP_PBMODE_PREF = "privacy.fingerprintingProtection.pbmode";
      const FPP_OVERRIDES_PREF = "privacy.fingerprintingProtection.overrides";

      // 细项 → overrides 目标（顺序固定，便于回显与断言）
      const FPP_FEATURES = {
        canvas: ["CanvasRandomization", "EfficientCanvasRandomization"],
        webgl: ["WebGLRandomization", "WebGLVendorRandomize"],
        audio: ["AudioContext", "AudioSampleRate"],
        font: ["FontVisibilityBaseSystem", "FontVisibilityLangPack"],
        screen: ["ScreenRect", "ScreenAvailRect", "WindowOuterSize"],
        tz: ["JSDateTimeUTC", "JSLocale"],
      };
      const FPP_KEYS = Object.keys(FPP_FEATURES);
      const fppBoxes = FPP_KEYS.map(k =>
        document.getElementById("vantage-fpp-" + k)
      );
      const FPP_ALL_TOKENS = FPP_KEYS.reduce(
        (acc, k) => acc.concat(FPP_FEATURES[k]),
        []
      );

      const readFppEnabled = () =>
        Services.prefs.getBoolPref(FPP_PREF, false);
      const readFppOverrides = () =>
        Services.prefs.getStringPref(FPP_OVERRIDES_PREF, "");
      const featureOn = (key, tokens) =>
        FPP_FEATURES[key].every(t => tokens.includes("+" + t));

      // 细项勾选 → overrides 串
      const buildOverrides = () => {
        let tokens = [];
        FPP_KEYS.forEach((key, i) => {
          const box = fppBoxes[i];
          if (box && box.checked) {
            tokens = tokens.concat(FPP_FEATURES[key].map(t => "+" + t));
          }
        });
        return tokens.join(",");
      };

      // 当前 overrides 命中哪个预设
      const detectPreset = tokens => {
        if (tokens.length === 0) {
          return "basic";
        }
        const allOn = FPP_KEYS.every(k => featureOn(k, tokens));
        const onlyAdditive = tokens.every(t => t.startsWith("+"));
        if (allOn && onlyAdditive && tokens.length === FPP_ALL_TOKENS.length) {
          return "enhanced";
        }
        return "custom";
      };

      // 把 UI 同步为 pref 当前状态
      const syncFpp = () => {
        const enabled = readFppEnabled();
        fppCheckbox.checked = enabled;
        if (fppPresetRow) {
          fppPresetRow.hidden = !enabled;
        }
        if (!enabled) {
          fppPreset.value = "off";
          return;
        }
        const pbmodeBox = document.getElementById(
          "vantage-fpp-pbmode-checkbox"
        );
        if (pbmodeBox) {
          pbmodeBox.checked = Services.prefs.getBoolPref(FPP_PBMODE_PREF, true);
        }
        const tokens = readFppOverrides().split(",").filter(Boolean);
        FPP_KEYS.forEach((key, i) => {
          if (fppBoxes[i]) {
            fppBoxes[i].checked = featureOn(key, tokens);
          }
        });
        fppPreset.value = detectPreset(tokens);
      };

      // 应用预设（写 pref + overrides）
      const applyPreset = preset => {
        if (preset === "off") {
          Services.prefs.setBoolPref(FPP_PREF, false);
          return;
        }
        Services.prefs.setBoolPref(FPP_PREF, true);
        if (preset === "basic") {
          Services.prefs.setStringPref(FPP_OVERRIDES_PREF, "");
        } else if (preset === "enhanced") {
          Services.prefs.setStringPref(
            FPP_OVERRIDES_PREF,
            FPP_ALL_TOKENS.map(t => "+" + t).join(",")
          );
        }
        // custom：不改 overrides，交给细项
      };

      let fppBusy = false;

      // 风险拦截：开启 FPP（指纹随机化）可能影响地图/绘图/媒体渲染，先确认
      fppCheckbox.addEventListener("command", async event => {
        if (fppBusy || !fppCheckbox.checked) {
          return;
        }
        event.stopImmediatePropagation();
        fppBusy = true;
        fppCheckbox.checked = false;
        let confirmed = false;
        try {
          confirmed = await confirmRiskyChange({
            title: "vantage-confirm-fpp-title",
            body: "vantage-confirm-fpp-body",
            ok: "vantage-confirm-fpp-ok",
            cancel: "vantage-confirm-fpp-cancel",
          });
        } catch (e) {
          console.error("Vantage confirm dialog failed", e);
          confirmed = true; // 弹窗不可用时放行，避免开关"点不动"
        }
        if (confirmed) {
          fppCheckbox.checked = true;
          Services.prefs.setBoolPref(FPP_PREF, true);
        } else {
          Services.prefs.setBoolPref(FPP_PREF, false);
        }
        fppBusy = false;
        syncFpp();
      });

      fppCheckbox.addEventListener("command", () => {
        Services.prefs.setBoolPref(FPP_PREF, fppCheckbox.checked);
        syncFpp();
      });

      // 风险拦截：切到「增强」预设时确认（同时开启全部随机化项）
      fppPreset.addEventListener("command", async event => {
        if (fppBusy || fppPreset.value !== "enhanced") {
          return;
        }
        event.stopImmediatePropagation();
        fppBusy = true;
        let confirmed = false;
        try {
          confirmed = await confirmRiskyChange({
            title: "vantage-confirm-fpp-title",
            body: "vantage-confirm-fpp-body",
            ok: "vantage-confirm-fpp-ok",
            cancel: "vantage-confirm-fpp-cancel",
          });
        } catch (e) {
          console.error("Vantage confirm dialog failed", e);
          confirmed = true; // 弹窗不可用时放行，避免开关"点不动"
        }
        if (confirmed) {
          applyPreset("enhanced");
        }
        fppBusy = false;
        syncFpp();
      });

      fppPreset.addEventListener("command", () => {
        if (fppPreset.value === "custom") {
          // 选「自定义」时展开细项区，方便逐项勾选
          const collapse = document.getElementById("vantage-fpp-collapse");
          if (collapse) {
            collapse.checked = true;
          }
        }
        applyPreset(fppPreset.value);
        syncFpp();
      });

      fppBoxes.forEach(box => {
        if (!box) {
          return;
        }
        box.addEventListener("command", () => {
          Services.prefs.setStringPref(FPP_OVERRIDES_PREF, buildOverrides());
          syncFpp();
        });
      });

      const fppPbBox = document.getElementById("vantage-fpp-pbmode-checkbox");
      if (fppPbBox) {
        fppPbBox.addEventListener("command", () => {
          Services.prefs.setBoolPref(FPP_PBMODE_PREF, fppPbBox.checked);
        });
      }

      Preferences.get(FPP_PREF).on("change", syncFpp);
      Preferences.get(FPP_OVERRIDES_PREF).on("change", syncFpp);
      Preferences.get(FPP_PBMODE_PREF).on("change", syncFpp);
      window.addEventListener("load", syncFpp, { once: true });
      syncFpp();
    }

    setBoolSyncListeners(
      "librewolf-signatures-checkbox",
      ["xpinstall.signatures.required"],
      [true],
    );
    setBoolSyncListeners(
      "librewolf-pdfjs-scripting-checkbox",
      ["pdfjs.enableScripting"],
      [true],
    );
    setSyncListeners(
      "librewolf-goog-safe-checkbox",
      [
        "browser.safebrowsing.malware.enabled",
        "browser.safebrowsing.phishing.enabled",
        "browser.safebrowsing.blockedURIs.enabled",
        "browser.safebrowsing.provider.google4.gethashURL",
        "browser.safebrowsing.provider.google4.updateURL",
        "browser.safebrowsing.provider.google.gethashURL",
        "browser.safebrowsing.provider.google.updateURL",
      ],
      [
        true,
        true,
        true,
        "https://safebrowsing.googleapis.com/v4/fullHashes:find?$ct=application/x-protobuf&key=%GOOGLE_SAFEBROWSING_API_KEY%&$httpMethod=POST",
        "https://safebrowsing.googleapis.com/v4/threatListUpdates:fetch?$ct=application/x-protobuf&key=%GOOGLE_SAFEBROWSING_API_KEY%&$httpMethod=POST",
        "https://safebrowsing.google.com/safebrowsing/gethash?client=SAFEBROWSING_ID&appver=%MAJOR_VERSION%&pver=2.2",
        "https://safebrowsing.google.com/safebrowsing/downloads?client=SAFEBROWSING_ID&appver=%MAJOR_VERSION%&pver=2.2&key=%GOOGLE_SAFEBROWSING_API_KEY%",
      ],
      [
        false,
        false,
        false,
        "",
        "",
        "",
        "",
      ]
    );

    setXOriginPolicySyncListeners(
      "librewolf-xorigin-ref-checkbox",
      "network.http.referer.XOriginPolicy",
      [1, 2],
      [0]
    );

    // ---- 下载提速 ----
    setBoolSyncListeners(
      "vantage-download-mt-checkbox",
      ["vantage.download.multithread"],
      [true],
    );

    // 最大线程数 menulist（int pref + >8 警告联动）
    const maxPartsList = document.getElementById("vantage-download-maxparts");
    const maxPartsCollapse = document.getElementById("vantage-download-maxparts-collapse");
    const updateMaxParts = () => {
      const v = Services.prefs.getIntPref("vantage.download.multithread.maxParts", 4);
      if (maxPartsList) {
        maxPartsList.value = String(v);
      }
      // 选 >8 时自动展开警告（用户也可手动点行尾图标展开/收起）
      if (maxPartsCollapse) {
        maxPartsCollapse.checked = v > 8;
      }
    };
    if (maxPartsList) {
      maxPartsList.addEventListener("command", () => {
        const v = parseInt(maxPartsList.value, 10) || 4;
        Services.prefs.setIntPref("vantage.download.multithread.maxParts", v);
        updateMaxParts();
      });
      Preferences.get("vantage.download.multithread.maxParts").on("change", updateMaxParts);
      updateMaxParts();
    }

    // 最小文件尺寸（文本框，单位 MB，允许小数；存 int 字节 pref）
    const minSizeInput = document.getElementById("vantage-download-minsize");
    const kMinSizeMinMB = 0.1;
    const kMinSizeMaxMB = 10240;
    const kBytesPerMB = 1048576;
    const formatMinSizeMB = bytes => {
      // 最多两位小数，去掉末尾多余的 0
      return String(parseFloat((bytes / kBytesPerMB).toFixed(2)));
    };
    const updateMinSize = () => {
      if (minSizeInput) {
        minSizeInput.value = formatMinSizeMB(
          Services.prefs.getIntPref("vantage.download.multithread.minSize", 524288)
        );
      }
    };
    if (minSizeInput) {
      const commitMinSize = () => {
        const v = parseFloat(minSizeInput.value);
        // 非法输入（空、非数字、超出 0.1–10240 MB）回退上次的值
        if (!Number.isFinite(v) || v < kMinSizeMinMB || v > kMinSizeMaxMB) {
          updateMinSize();
          return;
        }
        Services.prefs.setIntPref(
          "vantage.download.multithread.minSize",
          Math.round(v * kBytesPerMB)
        );
        updateMinSize();
      };
      minSizeInput.addEventListener("change", commitMinSize);
      Preferences.get("vantage.download.multithread.minSize").on("change", updateMinSize);
      updateMinSize();
    }

    // 分片缓存目录（文本框 + 浏览按钮，nsIFilePicker 目录选择）
    const tmpdirInput = document.getElementById("vantage-download-tmpdir");
    const tmpdirBrowse = document.getElementById("vantage-download-tmpdir-browse");
    if (tmpdirInput) {
      tmpdirInput.value = Services.prefs.getStringPref("vantage.download.multithread.tmpDir", "");
      tmpdirInput.addEventListener("change", () => {
        Services.prefs.setStringPref("vantage.download.multithread.tmpDir", tmpdirInput.value.trim());
      });
    }
    if (tmpdirBrowse) {
      tmpdirBrowse.addEventListener("command", async () => {
        const fp = Cc["@mozilla.org/filepicker;1"].createInstance(Ci.nsIFilePicker);
        let win = this._getPaneWindow();
        let bc =
          (win && win.browsingContext) ||
          (win && win.docShell && win.docShell.browsingContext);
        if (!bc) {
          return;
        }
        fp.init(
          bc,
          await this._l10n("vantage-download-tmpdir-picker-title"),
          Ci.nsIFilePicker.modeGetFolder
        );
        const rv = await new Promise(resolve => fp.open(resolve));
        if (rv === Ci.nsIFilePicker.returnOK && tmpdirInput) {
          const path = fp.file.path;
          tmpdirInput.value = path;
          Services.prefs.setStringPref("vantage.download.multithread.tmpDir", path);
        }
      });
    }

    // 断点续传开关：checkbox ↔ pref 同步（此前漏注册，勾选从不生效）
    setBoolSyncListeners(
      "vantage-download-resume-checkbox",
      ["vantage.download.multithread.resume"],
      [true],
    );

    // 取消时保留数据（暂停/恢复）：checkbox ↔ pref 同步 + 依赖断点续传开关
    setBoolSyncListeners(
      "vantage-download-cancelkeep-checkbox",
      ["vantage.download.multithread.cancelKeepData"],
      [true],
    );

    // 断点续传开关：仅在总开关（多线程）启用时可用，避免“设了不生效”的困惑。
    // 直接读 pref 而不是 checkbox.checked：XUL checkbox 的 pref 同步可能要到
    // 页面加载后期才完成，早期读 checked 会拿到无效值，导致这里永远置灰。
    const resumeCheckbox = document.getElementById("vantage-download-resume-checkbox");
    const cancelKeepCheckbox = document.getElementById("vantage-download-cancelkeep-checkbox");
    const updateResumeEnabled = () => {
      if (!resumeCheckbox) {
        return;
      }
      const mtEnabled = Services.prefs.getBoolPref(
        "vantage.download.multithread",
        false
      );
      resumeCheckbox.disabled = !mtEnabled;
      // 取消保留依赖断点续传：断点续传关 → 置灰（保留没有意义）
      if (cancelKeepCheckbox) {
        const resumeEnabled =
          mtEnabled &&
          Services.prefs.getBoolPref(
            "vantage.download.multithread.resume",
            false
          );
        cancelKeepCheckbox.disabled = !resumeEnabled;
      }
    };
    const mtCheckbox = document.getElementById("vantage-download-mt-checkbox");
    if (mtCheckbox) {
      mtCheckbox.addEventListener("command", updateResumeEnabled);
    }
    if (resumeCheckbox) {
      resumeCheckbox.addEventListener("command", updateResumeEnabled);
    }
    // pref 变化（页面内勾选总开关或外部改动）都重新评估
    for (let p of [
      "vantage.download.multithread",
      "vantage.download.multithread.resume",
    ]) {
      try {
        Preferences.get(p).on("change", updateResumeEnabled);
      } catch (e) {}
    }
    updateResumeEnabled();
    // 页面完全加载后再兜底评估一次（XUL binding 就绪，双保险）
    window.addEventListener("load", updateResumeEnabled, { once: true });

    // ---- DoH 开关 + DNS 供应商选择 ----
    // 开关复用 network.trr.mode（2/3=开启，0=关闭），供应商复用 network.trr.uri；
    // 不新增自定义 pref。开关本体走通用 helper（下面单独挂）。
    const dohCheckbox = document.getElementById("vantage-doh-checkbox");
    const dohProviderRow = document.getElementById("vantage-doh-provider-row");
    const dohProvider = document.getElementById("vantage-doh-provider");
    const dohProviderPopup = document.getElementById("vantage-doh-provider-popup");
    const dohCustomRow = document.getElementById("vantage-doh-custom-row");
    const dohCustomInput = document.getElementById("vantage-doh-custom-uri");
    const dohModeRow = document.getElementById("vantage-doh-mode-row");
    const dohModeList = document.getElementById("vantage-doh-mode");

    if (dohCheckbox && dohProvider && dohProviderPopup) {
      const DOH_DEFAULT_URI = "https://dns.alidns.com/dns-query";
      const DOH_CUSTOM = "__custom__";

      // 供应商清单：复用 cfg 的 doh-rollout.provider-list，另补 Cloudflare。
      let dohProviders = [];
      try {
        dohProviders = JSON.parse(
          Services.prefs.getStringPref("doh-rollout.provider-list", "[]")
        )
          .filter(p => p && p.uri)
          .map(p => ({ name: p.UIName || p.uri, uri: p.uri }));
      } catch (e) {
        dohProviders = [];
      }
      if (!dohProviders.some(p => p.uri == "https://cloudflare-dns.com/dns-query")) {
        dohProviders.push({
          name: "Cloudflare (No Filtering)",
          uri: "https://cloudflare-dns.com/dns-query",
        });
      }

      // 填充下拉
      while (dohProviderPopup.firstChild) {
        dohProviderPopup.removeChild(dohProviderPopup.firstChild);
      }
      for (let p of dohProviders) {
        let item = document.createXULElement("menuitem");
        item.setAttribute("value", p.uri);
        item.setAttribute("label", p.name);
        dohProviderPopup.appendChild(item);
      }
      let dohCustomItem = document.createXULElement("menuitem");
      dohCustomItem.setAttribute("value", DOH_CUSTOM);
      dohProviderPopup.appendChild(dohCustomItem);
      document.l10n.setAttributes(dohCustomItem, "vantage-doh-provider-custom");

      const dohUri = () => Services.prefs.getStringPref("network.trr.uri", "");
      // 用户是否停留在「自定义」选择态：选到自定义项后不被 pref 反推重置
      let dohCustomMode = false;

      // 依据开关状态 + 当前 uri，刷新下拉选中项 / 自定义框可见性
      const updateDohUi = () => {
        // 直接读 pref，避免依赖 checkbox 回填时机（observer 执行顺序不确定）
        const enabled = [2, 3].includes(
          Services.prefs.getIntPref("network.trr.mode", 0)
        );
        const uri = dohUri();
        // 停留在自定义态时强制选中自定义项；否则按当前 uri 反推
        if (dohCustomMode && enabled) {
          dohProvider.value = DOH_CUSTOM;
        } else {
          const matched = dohProviders.find(p => p.uri == uri);
          dohProvider.value = matched ? matched.uri : uri ? DOH_CUSTOM : "";
        }
        const isCustom = dohProvider.value == DOH_CUSTOM;
        if (dohProviderRow) {
          dohProviderRow.hidden = !enabled;
        }
        if (dohCustomRow) {
          dohCustomRow.hidden = !(enabled && isCustom);
        }
        if (dohCustomInput && isCustom && dohCustomInput.value != uri) {
          dohCustomInput.value = uri;
        }
        // DoH 模式（network.trr.mode）：开启时显示，2=优先回退 / 3=仅 DoH
        if (dohModeRow) {
          dohModeRow.hidden = !enabled;
        }
        if (dohModeList && enabled) {
          const mode = Services.prefs.getIntPref("network.trr.mode", 0);
          dohModeList.value = String([2, 3].includes(mode) ? mode : 2);
        }
      };

      dohProvider.addEventListener("command", () => {
        if (dohProvider.value == DOH_CUSTOM) {
          // 选"自定义"：记住自定义态，不动当前 uri，仅展开输入框
          dohCustomMode = true;
          if (dohCustomRow) {
            dohCustomRow.hidden = !dohCheckbox.checked;
          }
          if (dohCustomInput) {
            dohCustomInput.value = dohUri();
            dohCustomInput.focus();
          }
        } else {
          dohCustomMode = false;
          Services.prefs.setStringPref("network.trr.uri", dohProvider.value);
        }
        updateDohUi();
      });

      let dohModeBusy = false;
      if (dohModeList) {
        // 风险拦截：切到「仅 DoH（不回退）」（3）可能直接断网，先确认
        dohModeList.addEventListener("command", async event => {
          if (dohModeBusy || dohModeList.value !== "3") {
            return;
          }
          event.stopImmediatePropagation();
          dohModeBusy = true;
          dohModeList.value = "2";
          let confirmed = false;
          try {
            confirmed = await confirmRiskyChange({
              title: "vantage-confirm-dohmode-title",
              body: "vantage-confirm-dohmode-body",
              ok: "vantage-confirm-dohmode-ok",
              cancel: "vantage-confirm-dohmode-cancel",
            });
          } catch (e) {
            console.error("Vantage confirm dialog failed", e);
            confirmed = true; // 弹窗不可用时放行，避免开关"点不动"
          }
          if (confirmed) {
            dohModeList.value = "3";
            Services.prefs.setIntPref("network.trr.mode", 3);
          } else {
            Services.prefs.setIntPref("network.trr.mode", 2);
          }
          dohModeBusy = false;
        });
        dohModeList.addEventListener("command", () => {
          const v = parseInt(dohModeList.value, 10);
          if (v === 2 || v === 3) {
            Services.prefs.setIntPref("network.trr.mode", v);
          }
        });
      }

      if (dohCustomInput) {
        dohCustomInput.addEventListener("change", () => {
          Services.prefs.setStringPref(
            "network.trr.uri",
            dohCustomInput.value.trim()
          );
        });
      }

      // 勾选开启但地址为空时，落回默认（阿里）
      dohCheckbox.addEventListener("command", () => {
        if (dohCheckbox.checked && !dohUri()) {
          Services.prefs.setStringPref("network.trr.uri", DOH_DEFAULT_URI);
        }
      });

      Preferences.get("network.trr.uri").on("change", updateDohUi);
      Preferences.get("network.trr.mode").on("change", updateDohUi);
      window.addEventListener("load", updateDohUi, { once: true });
      updateDohUi();
    }

    // 开关：读 network.trr.mode（2/3=开，0/5=关），写 开=2 / 关=0
    setXOriginPolicySyncListeners(
      "vantage-doh-checkbox",
      "network.trr.mode",
      [2, 3],
      [0]
    );

    // ---- 标签休眠（内存不足时卸载不活跃标签）----
    setBoolSyncListeners(
      "librewolf-tabs-unload-checkbox",
      ["browser.tabs.unloadOnLowMemory"],
      [true],
    );

    // Profile backup buttons (CSP forbids inline oncommand handlers)
    let exportBtn = document.getElementById("vantage-backup-export-button");
    if (exportBtn) {
      exportBtn.addEventListener("command", () => this.exportProfile());
    }
    let importBtn = document.getElementById("vantage-backup-import-button");
    if (importBtn) {
      importBtn.addEventListener("command", () => this.importProfile());
    }

    // ---- 风险操作确认（拦截式弹窗）----
    // 仅当用户主动切到「风险方向」时弹出；默认即安全态的项才适用。
    const CONFIRM_XORIGIN = {
      title: "vantage-confirm-xorigin-title",
      body: "vantage-confirm-xorigin-body",
      ok: "vantage-confirm-xorigin-ok",
      cancel: "vantage-confirm-xorigin-cancel",
    };
    const CONFIRM_RFP = {
      title: "vantage-confirm-rfp-title",
      body: "vantage-confirm-rfp-body",
      ok: "vantage-confirm-rfp-ok",
      cancel: "vantage-confirm-rfp-cancel",
    };
    const CONFIRM_WEBGL = {
      title: "vantage-confirm-webgl-title",
      body: "vantage-confirm-webgl-body",
      ok: "vantage-confirm-webgl-ok",
      cancel: "vantage-confirm-webgl-cancel",
    };
    const CONFIRM_IPV6 = {
      title: "vantage-confirm-ipv6-title",
      body: "vantage-confirm-ipv6-body",
      ok: "vantage-confirm-ipv6-ok",
      cancel: "vantage-confirm-ipv6-cancel",
    };
    const CONFIRM_SIGNATURES = {
      title: "vantage-confirm-signatures-title",
      body: "vantage-confirm-signatures-body",
      ok: "vantage-confirm-signatures-ok",
      cancel: "vantage-confirm-signatures-cancel",
    };
    const CONFIRM_PDFJS = {
      title: "vantage-confirm-pdfjs-title",
      body: "vantage-confirm-pdfjs-body",
      ok: "vantage-confirm-pdfjs-ok",
      cancel: "vantage-confirm-pdfjs-cancel",
    };
    guardCheckbox(
      "librewolf-xorigin-ref-checkbox",
      true,
      "network.http.referer.XOriginPolicy",
      2,
      0,
      CONFIRM_XORIGIN
    );
    guardCheckbox(
      "librewolf-rfp-checkbox",
      true,
      "privacy.resistFingerprinting",
      true,
      false,
      CONFIRM_RFP
    );
    guardCheckbox(
      "librewolf-webgl-checkbox",
      false,
      "webgl.disabled",
      true,
      false,
      CONFIRM_WEBGL
    );
    guardCheckbox(
      "librewolf-ipv6-checkbox",
      false,
      "network.dns.disableIPv6",
      true,
      false,
      CONFIRM_IPV6
    );
    // 关闭「要求扩展签名」→ 允许安装未签名扩展（安全降级）
    guardCheckbox(
      "librewolf-signatures-checkbox",
      false,
      "xpinstall.signatures.required",
      false,
      true,
      CONFIRM_SIGNATURES
    );
    // 开启「允许 PDF 查看器执行脚本」→ PDF 可执行 JS（安全风险）
    guardCheckbox(
      "librewolf-pdfjs-scripting-checkbox",
      true,
      "pdfjs.enableScripting",
      true,
      false,
      CONFIRM_PDFJS
    );

    // Notify observers that the UI is now ready
    Services.obs.notifyObservers(window, "librewolf-pane-loaded");
  },

  // ---- 配置文件位置（vantage-profile.ini）----

  async initProfileLocation() {
    const currentEl = document.getElementById(
      "vantage-profile-location-current"
    );
    const input = document.getElementById("vantage-profile-location-path");
    const saveBtn = document.getElementById("vantage-profile-location-save");
    const resetBtn = document.getElementById("vantage-profile-location-reset");
    const statusEl = document.getElementById("vantage-profile-location-status");
    const prompt = document.getElementById(
      "vantage-profile-migration-prompt"
    );
    const migrateBtn = document.getElementById(
      "vantage-profile-migration-migrate"
    );
    const switchBtn = document.getElementById(
      "vantage-profile-migration-switch"
    );
    const cancelBtn = document.getElementById(
      "vantage-profile-migration-cancel"
    );
    const nonEmptyEl = document.getElementById(
      "vantage-profile-migration-nonempty"
    );
    const confirmPrompt = document.getElementById(
      "vantage-profile-confirm-prompt"
    );
    const confirmTitle = document.getElementById(
      "vantage-profile-confirm-title"
    );
    const confirmMessage = document.getElementById(
      "vantage-profile-confirm-message"
    );
    const confirmActionBtn = document.getElementById(
      "vantage-profile-confirm-action"
    );
    const confirmCancelBtn = document.getElementById(
      "vantage-profile-confirm-cancel"
    );
    if (!currentEl || !input || !saveBtn || !resetBtn || !statusEl) {
      return;
    }

    const CONFIG_NAME = "vantage-profile.ini";
    const MIGRATE_NAME = "vantage-profile-migrate.ini";

    // Keep this order in sync with GetVantageConfiguredProfileDir() in
    // toolkit/profile/nsToolkitProfileService.cpp.
    const getConfigFile = () => {
      const greDir = Services.dirsvc.get("GreD", Ci.nsIFile);
      const parent = greDir.parent;
      const dataDir = parent.clone();
      dataDir.append("Data");

      const candidates = [];
      if (dataDir.exists() && dataDir.isDirectory()) {
        let file = dataDir.clone();
        file.append(CONFIG_NAME);
        candidates.push(file);
      }
      let rootFile = parent.clone();
      rootFile.append(CONFIG_NAME);
      candidates.push(rootFile);
      let greFile = greDir.clone();
      greFile.append(CONFIG_NAME);
      candidates.push(greFile);
      let uappFile = Services.dirsvc.get("UAppData", Ci.nsIFile).clone();
      uappFile.append(CONFIG_NAME);
      candidates.push(uappFile);

      for (const file of candidates) {
        if (file.exists()) {
          return file;
        }
      }

      // Creating a new config: portable builds get Data/, installed builds
      // get UAppData/.
      if (dataDir.exists() && dataDir.isDirectory()) {
        let file = dataDir.clone();
        file.append(CONFIG_NAME);
        return file;
      }
      return uappFile;
    };

    const getSibling = (file, name) => {
      const sibling = file.parent.clone();
      sibling.append(name);
      return sibling;
    };

    const getCurrentProfilePath = () => {
      try {
        return Services.dirsvc.get("ProfD", Ci.nsIFile).path;
      } catch (e) {
        return "";
      }
    };

    const readPath = async file => {
      try {
        if (!(await IOUtils.exists(file.path))) {
          return "";
        }
        const text = await IOUtils.readUTF8(file.path);
        let section = "";
        for (const line of text.split(/\r?\n/)) {
          const sec = line.match(/^\s*\[([^\]]+)\]\s*$/);
          if (sec) {
            section = sec[1].toLowerCase();
            continue;
          }
          if (section !== "profile") {
            continue;
          }
          const kv = line.match(/^\s*path\s*=\s*(.*)$/i);
          if (kv) {
            return kv[1].trim();
          }
        }
      } catch (e) {}
      return "";
    };

    const setStatus = (id, args) => {
      document.l10n.setAttributes(statusEl, id, args);
      statusEl.hidden = false;
    };

    const refresh = async () => {
      const file = getConfigFile();
      input.value = await readPath(file);
      document.l10n.setAttributes(
        currentEl,
        "vantage-profile-location-current",
        { path: getCurrentProfilePath() }
      );
    };

    let pending = null;

    const hidePrompt = () => {
      if (prompt) {
        prompt.hidden = true;
      }
      pending = null;
    };

    let confirmCallback = null;

    const hideConfirm = () => {
      if (confirmPrompt) {
        confirmPrompt.hidden = true;
      }
      confirmCallback = null;
    };

    const showConfirm = ({ titleId, messageId, actionId, danger, onConfirm }) => {
      if (
        !confirmPrompt ||
        !confirmTitle ||
        !confirmMessage ||
        !confirmActionBtn
      ) {
        return;
      }
      document.l10n.setAttributes(confirmTitle, titleId);
      document.l10n.setAttributes(confirmMessage, messageId);
      document.l10n.setAttributes(confirmActionBtn, actionId);
      confirmActionBtn.classList.toggle("vantage-danger-button", !!danger);
      confirmCallback = onConfirm;
      confirmPrompt.hidden = false;
      confirmActionBtn.focus();
    };

    const writeConfig = async (file, value) => {
      await IOUtils.writeUTF8(file.path, `[Profile]\nPath=${value}\n`);
    };

    const restart = () => {
      Services.startup.quit(
        Ci.nsIAppStartup.eAttemptQuit | Ci.nsIAppStartup.eRestart
      );
    };

    const requestSave = async rawValue => {
      const value = (rawValue || "").trim();
      const file = getConfigFile();
      try {
        if (!value) {
          await IOUtils.remove(file.path, { ignoreAbsent: true });
          await IOUtils.remove(getSibling(file, MIGRATE_NAME).path, {
            ignoreAbsent: true,
          });
          setStatus("vantage-profile-location-reset-done");
          await refresh();
          return;
        }

        if (value === getCurrentProfilePath()) {
          await writeConfig(file, value);
          setStatus("vantage-profile-location-saved");
          await refresh();
          return;
        }

        const target = Cc["@mozilla.org/file/local;1"].createInstance(
          Ci.nsIFile
        );
        try {
          target.initWithPath(value);
        } catch (e) {
          setStatus("vantage-profile-location-failed", {
            error: String(e),
          });
          return;
        }
        if (target.exists() && !target.isDirectory()) {
          setStatus("vantage-profile-location-failed", { error: value });
          return;
        }

        let nonEmpty = false;
        if (target.exists()) {
          try {
            nonEmpty = (await IOUtils.getChildren(value)).length > 0;
          } catch (e) {
            nonEmpty = true;
          }
        }

        // 非空目录只有在看起来是已有 profile 时才允许「仅切换」，
        // 避免把普通文件夹当成配置目录，在旁边补建一堆 profile 文件。
        if (nonEmpty) {
          let profileLike = false;
          for (const name of ["prefs.js", "times.json", "compatibility.ini"]) {
            const marker = target.clone();
            marker.append(name);
            if (marker.exists()) {
              profileLike = true;
              break;
            }
          }
          if (!profileLike) {
            setStatus("vantage-profile-target-not-profile");
            return;
          }
        }

        if (!prompt || !migrateBtn || !switchBtn || !cancelBtn || !nonEmptyEl) {
          // 弹窗缺失时退化为直接保存，避免功能不可用。
          await writeConfig(file, value);
          setStatus("vantage-profile-location-saved");
          await refresh();
          return;
        }

        pending = { file, value, nonEmpty };
        nonEmptyEl.hidden = !nonEmpty;
        migrateBtn.disabled = nonEmpty;
        prompt.hidden = false;
        migrateBtn.focus();
      } catch (e) {
        setStatus("vantage-profile-location-failed", { error: String(e) });
      }
    };

    await refresh();

    const browseBtn = document.getElementById(
      "vantage-profile-location-browse"
    );
    if (browseBtn) {
      browseBtn.addEventListener("command", async () => {
        const fp = Cc["@mozilla.org/filepicker;1"].createInstance(
          Ci.nsIFilePicker
        );
        const win = this._getPaneWindow();
        const bc =
          (win && win.browsingContext) ||
          (win && win.docShell && win.docShell.browsingContext);
        if (!bc) {
          return;
        }
        fp.init(
          bc,
          await this._l10n("vantage-profile-location-heading"),
          Ci.nsIFilePicker.modeGetFolder
        );
        const current = input.value.trim();
        if (current) {
          try {
            const dir = Cc["@mozilla.org/file/local;1"].createInstance(
              Ci.nsIFile
            );
            dir.initWithPath(current);
            if (dir.exists() && dir.isDirectory()) {
              fp.displayDirectory = dir;
            }
          } catch (e) {}
        }
        const rv = await new Promise(resolve => fp.open(resolve));
        if (rv === Ci.nsIFilePicker.returnOK && fp.file) {
          input.value = fp.file.path;
          await requestSave(fp.file.path);
        }
      });
    }

    saveBtn.addEventListener("command", () => requestSave(input.value));
    input.addEventListener("change", () => requestSave(input.value));
    input.addEventListener("keydown", event => {
      if (event.key === "Enter") {
        event.preventDefault();
        requestSave(input.value);
      }
    });

    if (prompt && migrateBtn && switchBtn && cancelBtn) {
      migrateBtn.addEventListener("command", async () => {
        if (!pending || pending.nonEmpty) {
          return;
        }
        const from = getCurrentProfilePath();
        try {
          await writeConfig(pending.file, pending.value);
          await IOUtils.writeUTF8(
            getSibling(pending.file, MIGRATE_NAME).path,
            `[Migrate]\nFrom=${from}\n`
          );
        } catch (e) {
          setStatus("vantage-profile-location-failed", {
            error: String(e),
          });
          return;
        }
        hidePrompt();
        restart();
      });

      switchBtn.addEventListener("command", async () => {
        if (!pending) {
          return;
        }
        const choice = pending;
        pending = null;
        if (prompt) {
          prompt.hidden = true;
        }
        showConfirm({
          titleId: "vantage-profile-migration-title",
          messageId: choice.nonEmpty
            ? "vantage-profile-switch-warning-nonempty"
            : "vantage-profile-switch-warning",
          actionId: "vantage-profile-switch-confirm",
          danger: true,
          onConfirm: async () => {
            try {
              await writeConfig(choice.file, choice.value);
              await IOUtils.remove(
                getSibling(choice.file, MIGRATE_NAME).path,
                { ignoreAbsent: true }
              );
            } catch (e) {
              setStatus("vantage-profile-location-failed", {
                error: String(e),
              });
              return;
            }
            restart();
          },
        });
      });

      cancelBtn.addEventListener("command", hidePrompt);
    }

    if (confirmPrompt && confirmCancelBtn && confirmActionBtn) {
      confirmCancelBtn.addEventListener("command", hideConfirm);
      confirmActionBtn.addEventListener("command", async () => {
        const callback = confirmCallback;
        hideConfirm();
        if (callback) {
          await callback();
        }
      });
    }

    resetBtn.addEventListener("command", () => {
      showConfirm({
        titleId: "vantage-profile-reset-confirm-title",
        messageId: "vantage-profile-reset-confirm",
        actionId: "vantage-profile-reset-confirm-action",
        danger: false,
        onConfirm: async () => {
          const file = getConfigFile();
          try {
            await IOUtils.remove(file.path, { ignoreAbsent: true });
            await IOUtils.remove(getSibling(file, MIGRATE_NAME).path, {
              ignoreAbsent: true,
            });
            setStatus("vantage-profile-location-reset-done");
            await refresh();
          } catch (e) {
            setStatus("vantage-profile-location-failed", {
              error: String(e),
            });
          }
        },
      });
    });
  },

  // ---- 同步服务器（自定义 Firefox Accounts / Sync）----

  initSyncServer() {
    const mode = document.getElementById("vantage-sync-server-mode");
    const official = document.getElementById("vantage-sync-server-official");
    const custom = document.getElementById("vantage-sync-server-custom");
    const controls = document.getElementById(
      "vantage-sync-server-custom-controls"
    );
    const configEl = document.getElementById("vantage-sync-server-config");
    const input = document.getElementById("vantage-sync-server-url");
    const testBtn = document.getElementById("vantage-sync-server-test");
    const saveBtn = document.getElementById("vantage-sync-server-save");
    const statusEl = document.getElementById("vantage-sync-server-status");
    const signedInEl = document.getElementById("vantage-sync-server-signed-in");
    const syncDisabledEl = document.getElementById(
      "vantage-sync-server-sync-disabled"
    );
    if (!mode || !official || !custom || !controls || !input || !statusEl) {
      return;
    }

    // 一个 pref 就够了：Firefox 会从 <地址>/.well-known/fxa-client-configuration
    // 读取 auth / oauth / profile / tokenserver，并在下次登录前写入其余 pref。
    const PREF = "identity.fxaccounts.autoconfig.uri";
    // 这些是 autoconfig 派生出来的 pref；恢复官方服务器时要一并清掉，
    // 否则已登录过的 profile 可能继续用旧的自定义地址。
    const DERIVED_PREFS = [
      "identity.fxaccounts.remote.root",
      "identity.fxaccounts.auth.uri",
      "identity.fxaccounts.remote.oauth.uri",
      "identity.fxaccounts.remote.profile.uri",
      "identity.fxaccounts.remote.pairing.uri",
      "identity.sync.tokenserver.uri",
    ];

    const currentURL = () => {
      try {
        return Services.prefs.getStringPref(PREF, "").trim();
      } catch (e) {
        return "";
      }
    };

    const isLocked = () => {
      try {
        return Services.prefs.prefIsLocked(PREF);
      } catch (e) {
        return false;
      }
    };

    const isSignedIn = () => {
      try {
        let ui = window.UIState;
        if (!ui) {
          ui = ChromeUtils.importESModule(
            "resource://services-sync/UIState.sys.mjs"
          ).UIState;
        }
        if (
          !ui ||
          typeof ui.get !== "function" ||
          typeof ui.STATUS_SIGNED_IN !== "string"
        ) {
          return false;
        }
        const state = ui.get();
        return (
          !!state &&
          state.status === ui.STATUS_SIGNED_IN &&
          !!state.email
        );
      } catch (e) {
        return false;
      }
    };

    const isSyncEnabled = () => {
      try {
        return Services.prefs.getBoolPref("identity.fxaccounts.enabled", true);
      } catch (e) {
        return true;
      }
    };

    const setStatus = async (id, args) => {
      statusEl.hidden = false;
      statusEl.textContent = await this._l10n(id, args);
    };

    const setHidden = (el, hidden) => {
      if (!el) {
        return;
      }
      if (hidden) {
        el.setAttribute("hidden", "true");
      } else {
        el.removeAttribute("hidden");
      }
    };

    const updateSignedInHint = () => {
      setHidden(signedInEl, !isSignedIn());
    };

    // 已登录时不动派生 pref（避免弄坏当前会话）；退出登录时 Firefox 会自己重置。
    const resetDerivedConfig = () => {
      if (isSignedIn()) {
        return;
      }
      for (const name of DERIVED_PREFS) {
        try {
          if (Services.prefs.prefHasUserValue(name)) {
            Services.prefs.clearUserPref(name);
          }
        } catch (e) {}
      }
    };

    const syncUi = () => {
      const url = currentURL();
      const useCustom = !!url;
      official.checked = !useCustom;
      custom.checked = useCustom;
      mode.value = useCustom ? "custom" : "official";
      controls.hidden = !useCustom;
      if (url && input.value !== url) {
        input.value = url;
      }

      const locked = isLocked();
      const syncEnabled = isSyncEnabled();
      const disabled = locked || !syncEnabled;
      setHidden(configEl, !syncEnabled);
      for (const el of [official, custom, input, testBtn, saveBtn]) {
        if (el) {
          el.disabled = disabled;
        }
      }
      if (syncDisabledEl) {
        setHidden(syncDisabledEl, syncEnabled);
      }
      if (locked) {
        setStatus("vantage-sync-server-locked");
      }
      updateSignedInHint();
    };

    // 自动补 https://、去掉末尾斜杠；非法或非 HTTPS 返回 ""。
    // 本地 http 测试需显式打开 identity.fxaccounts.allowHttp，且仅限本机地址。
    const normalizeURL = raw => {
      let value = (raw || "").trim();
      if (!value) {
        return "";
      }
      // 允许直接粘贴完整的 well-known 地址。
      value = value.replace(
        /\/\.well-known\/fxa-client-configuration\/?$/i,
        ""
      );
      if (!/^[a-z][a-z0-9+.-]*:\/\//i.test(value)) {
        value = "https://" + value;
      }

      let url;
      try {
        url = new URL(value);
      } catch (e) {
        return "";
      }
      if (!url.hostname || url.username || url.password) {
        return "";
      }

      let allowHttp = false;
      try {
        allowHttp = Services.prefs.getBoolPref(
          "identity.fxaccounts.allowHttp",
          false
        );
      } catch (e) {}
      if (url.protocol !== "https:") {
        if (url.protocol !== "http:" || !allowHttp) {
          return "";
        }
        if (!["localhost", "127.0.0.1", "::1", "[::1]"].includes(url.hostname)) {
          return "";
        }
      }

      url.hash = "";
      url.search = "";
      return url.href.replace(/\/+$/, "");
    };

    // 用 NetUtil（系统主体）请求，绕过 about:preferences 的 CSP / CORS。
    const fetchConfig = url => {
      return new Promise(resolve => {
        let NetUtil;
        try {
          ({ NetUtil } = ChromeUtils.importESModule(
            "resource://gre/modules/NetUtil.sys.mjs"
          ));
        } catch (e) {
          resolve({ ok: false, error: "NetUtil unavailable" });
          return;
        }

        let channel;
        try {
          const uri = Services.io.newURI(
            url + "/.well-known/fxa-client-configuration"
          );
          channel = NetUtil.newChannel({ uri, loadUsingSystemPrincipal: true });
        } catch (e) {
          resolve({ ok: false, error: "invalid URL" });
          return;
        }

        let done = false;
        const finish = result => {
          if (done) {
            return;
          }
          done = true;
          clearTimeout(timer);
          resolve(result);
        };
        const timer = setTimeout(() => {
          try {
            channel.cancel(Cr.NS_BINDING_ABORTED);
          } catch (e) {}
          finish({ ok: false, error: "timeout" });
        }, 10000);

        NetUtil.asyncFetch(channel, (stream, statusCode) => {
          if (!Components.isSuccessCode(statusCode)) {
            finish({
              ok: false,
              error: "network error (0x" + (statusCode >>> 0).toString(16) + ")",
            });
            return;
          }

          let text;
          try {
            text = NetUtil.readInputStreamToString(
              stream,
              stream.available(),
              { charset: "UTF-8" }
            );
          } catch (e) {
            finish({ ok: false, error: String(e) });
            return;
          }

          let config;
          try {
            config = JSON.parse(text);
          } catch (e) {
            finish({ ok: false, error: "invalid JSON" });
            return;
          }

          const required = [
            "auth_server_base_url",
            "oauth_server_base_url",
            "profile_server_base_url",
            "sync_tokenserver_base_url",
          ];
          const missing = required.filter(
            key => !config || typeof config[key] !== "string" || !config[key]
          );
          if (missing.length) {
            finish({ ok: false, error: "missing " + missing.join(", ") });
            return;
          }
          const badURLs = required.filter(key => {
            try {
              new URL(config[key]);
              return false;
            } catch (e) {
              return true;
            }
          });
          if (badURLs.length) {
            finish({ ok: false, error: "invalid " + badURLs.join(", ") });
            return;
          }
          finish({ ok: true, config });
        });
      });
    };

    const test = async () => {
      const url = normalizeURL(input.value);
      if (!url) {
        await setStatus("vantage-sync-server-invalid");
        return false;
      }
      input.value = url;
      await setStatus("vantage-sync-server-testing");
      const result = await fetchConfig(url);
      if (result.ok) {
        await setStatus("vantage-sync-server-ok");
      } else {
        await setStatus("vantage-sync-server-fail", { error: result.error });
      }
      return result.ok;
    };

    official.addEventListener("command", async () => {
      if (isLocked()) {
        return;
      }
      try {
        Services.prefs.clearUserPref(PREF);
      } catch (e) {}
      resetDerivedConfig();
      syncUi();
      await setStatus("vantage-sync-server-reset-done");
    });

    custom.addEventListener("command", () => {
      if (isLocked()) {
        return;
      }
      controls.hidden = false;
      input.focus();
    });

    if (testBtn) {
      testBtn.addEventListener("command", test);
    }

    if (saveBtn) {
      saveBtn.addEventListener("command", async () => {
        const url = normalizeURL(input.value);
        if (!url) {
          await setStatus("vantage-sync-server-invalid");
          return;
        }
        input.value = url;
        try {
          Services.prefs.setStringPref(PREF, url);
        } catch (e) {
          await setStatus("vantage-sync-server-fail", { error: String(e) });
          return;
        }
        await setStatus(
          isSignedIn()
            ? "vantage-sync-server-saved-signed-in"
            : "vantage-sync-server-saved"
        );
        updateSignedInHint();
      });
    }

    input.addEventListener("keydown", event => {
      if (event.key === "Enter") {
        event.preventDefault();
        test();
      }
    });

    // about:config 或外部修改后同步界面。
    try {
      Preferences.get(PREF).on("change", syncUi);
      Preferences.get("identity.fxaccounts.enabled").on("change", syncUi);
    } catch (e) {}

    syncUi();
  },

  // ---- About Vantage ----

  initAboutVantage() {
    // 版本号
    let versionEl = document.getElementById("vantage-about-version");
    if (versionEl) {
      document.l10n.setAttributes(versionEl, "vantage-about-version", {
        version: AppConstants.MOZ_APP_VERSION_DISPLAY,
      });
    }

    // 链接按钮 → 新标签页打开（about: 页面需系统权限，否则会被安全策略拦截成空白页）
    let openTab = url => {
      try {
        window.openTrustedLinkIn(url, "tab");
      } catch (e) {
        window.open(url, "_blank");
      }
    };
    let siteBtn = document.getElementById("vantage-about-site-button");
    if (siteBtn) {
      siteBtn.addEventListener("command", () =>
        openTab("https://asystech.cn/vantage/")
      );
    }
    let changelogBtn = document.getElementById("vantage-about-changelog-button");
    if (changelogBtn) {
      changelogBtn.addEventListener("command", () =>
        openTab("https://asystech.cn/vantage/docs.html#changelog")
      );
    }
    let githubBtn = document.getElementById("vantage-about-github-button");
    if (githubBtn) {
      githubBtn.addEventListener("command", () =>
        openTab("https://github.com/asystech-chen/Vantage")
      );
    }
    let onboardingBtn = document.getElementById(
      "vantage-about-onboarding-button"
    );
    if (onboardingBtn) {
      onboardingBtn.addEventListener("command", () => openTab("about:onboarding"));
    }
    let whatsnewBtn = document.getElementById(
      "vantage-about-whatsnew-button"
    );
    if (whatsnewBtn) {
      whatsnewBtn.addEventListener("command", () =>
        openTab("about:whatsnew")
      );
    }

    // 检查更新（与 aboutDialog 一致：拉 releases.json 对比版本）
    let statusEl = document.getElementById("vantage-about-update-status");
    if (!statusEl) {
      return;
    }
    let checkVersion = true;
    try {
      checkVersion = Services.prefs.getBoolPref("vantage.aboutMenu.checkVersion", true);
    } catch (e) {}
    if (!checkVersion) {
      return;
    }
    document.l10n.setAttributes(statusEl, "vantage-about-update-checking");
    let apiUrl = Services.prefs.getStringPref(
      "vantage.aboutMenu.versionCheckUrl",
      "https://asystech.cn/vantage/releases.json"
    );
    let downloadPage = Services.prefs.getStringPref(
      "vantage.aboutMenu.downloadPageUrl",
      "https://asystech.cn/vantage/vdownload.html"
    );
    // 10s 超时：避免网络慢时“正在检查更新”一直转
    let controller = new AbortController();
    let timer = setTimeout(() => controller.abort(), 10000);
    fetch(apiUrl, { signal: controller.signal })
      .then(r => {
        if (!r.ok) throw new Error("HTTP " + r.status);
        return r.json();
      })
      .then(data => {
        if (!data || !data.length) {
          return;
        }
        let latest = data[0].tag_name;
        let current = AppConstants.MOZ_APP_VERSION_DISPLAY;
        if (this.isNewerVersion(latest, current)) {
          let link = document.createElement("a");
          link.classList.add("text-link");
          link.href = downloadPage;
          link.addEventListener("click", e => {
            e.preventDefault();
            openTab(downloadPage);
          });
          document.l10n.setAttributes(link, "vantage-about-update-available");
          statusEl.textContent = "";
          statusEl.appendChild(link);
        } else {
          document.l10n.setAttributes(statusEl, "vantage-about-up-to-date");
        }
      })
      .catch(() => {
        statusEl.textContent = "";
      })
      .finally(() => clearTimeout(timer));
  },

  // 「工作区」区块：把原生配置文件与标签页群组的入口放进设置页
  initWorkspace() {
    let openTab = url => {
      try {
        window.openTrustedLinkIn(url, "tab");
      } catch (e) {
        window.open(url, "_blank");
      }
    };

    let profilesBtn = document.getElementById(
      "vantage-workspace-profiles-button"
    );
    if (profilesBtn) {
      profilesBtn.addEventListener("command", () =>
        openTab("about:profilemanager")
      );
    }

    let groupsBtn = document.getElementById(
      "vantage-workspace-tabgroups-button"
    );
    if (groupsBtn) {
      groupsBtn.addEventListener("command", () => {
        let win = Services.wm.getMostRecentWindow("navigator:browser");
        if (!win) {
          return;
        }
        win.focus();
        win.PanelUI.showSubView(
          "toolbar-tabGroupsListView",
          win.document.getElementById("PanelUI-menu-button")
        );
      });
    }
  },

  initChromiumExtensions() {
    let button = document.getElementById("vantage-chromium-ext-button");
    if (!button) {
      return;
    }
    button.addEventListener("command", () => {
      try {
        window.openTrustedLinkIn("about:chromiumextensions", "tab", {
          relatedToCurrent: true,
        });
      } catch (e) {
        try {
          window.openTrustedLinkIn("about:chromiumextensions", "tab");
        } catch (e2) {
          window.open("about:chromiumextensions", "_blank");
        }
      }
    });
  },

  isNewerVersion(newVer, oldVer) {
    let [oldV, oldR] = String(oldVer).replace(/^v/, "").split("-");
    let [newV, newR] = String(newVer).replace(/^v/, "").split("-");
    if (!oldR) oldR = "0";
    if (!newR) newR = "0";
    let oP = oldV.split(".");
    let nP = newV.split(".");
    for (let i = 0; i < nP.length; i++) {
      let o = Number(oP[i] || "0");
      let n = Number(nP[i]);
      if (n > o) return true;
      if (n < o) return false;
    }
    return Number(newR) > Number(oldR);
  },

  // ---- Profile backup & restore ----

  _backupExcludeDirs: new Set([
    "cache2", "startupCache", "thumbnails", "crashes", "minidumps",
    "datareporting", "safebrowsing", "shader-cache", "OfflineCache",
    "storage", "saved-telemetry-pings", "jumpListCache", "mediacapabilities",
    "security_state", "reporting", "graphics", "webappstore", "kinto", "settings",
  ]),
  _backupExcludeFiles: new Set([
    "lock", "parent.lock", "compatibility.ini", "Cache", "Cache2",
    "logins.db", "logins.json",
  ]),

  async _l10n(id, args) {
    try {
      return await L10n.formatValue(id, args);
    } catch (e) {
      return id;
    }
  },

  async exportProfile() {
    try {
      let win = this._getPaneWindow();
      if (!win) {
        this._showError("No window available");
        return;
      }
      let profDir = Services.dirsvc.get("ProfD", Ci.nsIFile);

      let fp = Cc["@mozilla.org/filepicker;1"].createInstance(Ci.nsIFilePicker);
      let bc = win.browsingContext || (win.docShell && win.docShell.browsingContext);
      fp.init(bc, await this._l10n("vantage-backup-export-title"), Ci.nsIFilePicker.modeSave);
      fp.defaultString = "vantage-profile-" + new Date().toISOString().slice(0, 10) + ".zip";
      fp.appendFilter("ZIP (*.zip)", "*.zip");
      let rv = await new Promise(resolve => fp.open(resolve));
      if (rv !== Ci.nsIFilePicker.returnOK) return;

      let zipFile = fp.file;

      // Warn about sensitive data before packing
      let proceed = Services.prompt.confirm(
        win,
        await this._l10n("vantage-backup-export-confirm-title"),
        await this._l10n("vantage-backup-export-confirm")
      );
      if (!proceed) {
        return;
      }

      try {
        if (zipFile.exists()) {
          zipFile.remove(false);
        }
        zipFile.create(Ci.nsIFile.NORMAL_FILE_TYPE, 0o600);
        let zipWriter = Cc["@mozilla.org/zipwriter;1"].createInstance(Ci.nsIZipWriter);
        zipWriter.open(zipFile, 0x2A); // PR_CREATE_FILE | PR_TRUNCATE | PR_WRONLY
        this._backupCount = 0;
        this._backupErrors = [];
        this._addDirToZip(zipWriter, profDir, "");
        zipWriter.close();
        dump("Vantage backup: exported " + this._backupCount + " files to " + zipFile.path + "\n");
        if (this._backupCount === 0) {
          throw new Error("No files were added to the archive. Errors: " + this._backupErrors.join(" | "));
        }
      } catch (e) {
        Services.prompt.alert(
          win,
          await this._l10n("vantage-backup-export-title"),
          await this._l10n("vantage-backup-export-fail", { error: String(e) })
        );
        return;
      }

      Services.prompt.alert(
        win,
        await this._l10n("vantage-backup-export-title"),
        await this._l10n("vantage-backup-export-success")
      );
    } catch (e) {
      this._showError("exportProfile: " + e + "\n" + (e && e.stack ? e.stack : ""));
    }
  },

  _getPaneWindow() {
    // librewolf.js runs inside the preferences document: the global
    // `window` IS the parent window the file picker needs.
    try {
      if (typeof window !== "undefined" && window) {
        return window;
      }
    } catch (e) {}
    try {
      if (this._pane && this._pane.ownerGlobal) {
        return this._pane.ownerGlobal;
      }
    } catch (e) {}
    try {
      return Services.wm.getMostRecentWindow("navigator:browser");
    } catch (e) {}
    return null;
  },

  _showError(msg) {
    try {
      let win = this._getPaneWindow();
      Services.prompt.alert(win, "Vantage Backup Error", String(msg));
    } catch (e) {
      dump("Vantage backup error: " + msg + "\n");
    }
  },

  _addDirToZip(zipWriter, dir, prefix) {
    let entries = dir.directoryEntries;
    while (entries.hasMoreElements()) {
      let child = entries.getNext().QueryInterface(Ci.nsIFile);
      let name = prefix ? prefix + "/" + child.leafName : child.leafName;
      if (child.isDirectory()) {
        if (this._backupExcludeDirs.has(child.leafName)) {
          continue;
        }
        this._addDirToZip(zipWriter, child, name);
      } else {
        if (this._backupExcludeFiles.has(child.leafName)) {
          continue;
        }
        try {
          zipWriter.addEntryFile(name, Ci.nsIZipWriter.COMPRESSION_DEFAULT, child, false);
          this._backupCount++;
        } catch (e) {
          dump("Vantage backup: addEntryFile FAILED " + name + " -> " + e + "\n");
          if (this._backupErrors.length < 10) {
            this._backupErrors.push(name + " -> " + e);
          }
        }
      }
    }
  },

  async importProfile() {
    try {
    let win = this._getPaneWindow();
    if (!win) {
      this._showError("No window available");
      return;
    }
    let profDir = Services.dirsvc.get("ProfD", Ci.nsIFile);

    let fp = Cc["@mozilla.org/filepicker;1"].createInstance(Ci.nsIFilePicker);
    let bc = win.browsingContext || (win.docShell && win.docShell.browsingContext);
    fp.init(bc, await this._l10n("vantage-backup-import-title"), Ci.nsIFilePicker.modeOpen);
    fp.appendFilter("ZIP (*.zip)", "*.zip");
    let rv = await new Promise(resolve => fp.open(resolve));
    if (rv !== Ci.nsIFilePicker.returnOK) return;

    let zipFile = fp.file;
    let zipReader = Cc["@mozilla.org/libjar/zip-reader;1"].createInstance(Ci.nsIZipReader);
    try {
      zipReader.open(zipFile);
    } catch (e) {
      Services.prompt.alert(win, await this._l10n("vantage-backup-import-title"), await this._l10n("vantage-backup-import-invalid"));
      return;
    }

    // Validate backup structure (must contain prefs.js or places.sqlite)
    if (!zipReader.hasEntry("prefs.js") && !zipReader.hasEntry("places.sqlite")) {
      zipReader.close();
      Services.prompt.alert(win, await this._l10n("vantage-backup-import-title"), await this._l10n("vantage-backup-import-invalid"));
      return;
    }

    // Reject path traversal entries
    let entries = zipReader.findEntries("*");
    while (entries.hasMore()) {
      let entryName = entries.getNext();
      if (entryName.includes("..")) {
        zipReader.close();
        Services.prompt.alert(win, await this._l10n("vantage-backup-import-title"), await this._l10n("vantage-backup-import-invalid-path"));
        return;
      }
    }

    let confirmed = Services.prompt.confirm(
      win,
      await this._l10n("vantage-backup-import-confirm-title"),
      await this._l10n("vantage-backup-import-confirm")
    );
    if (!confirmed) {
      zipReader.close();
      return;
    }

    // Auto-backup current profile before restoring (timestamped, never overwritten)
    let backupFile = profDir.parent.clone();
    let ts = new Date().toISOString().replace(/[T:.]/g, "-").replace("Z", "");
    backupFile.append("vantage-backup-" + ts + ".zip");
    try {
      backupFile.create(Ci.nsIFile.NORMAL_FILE_TYPE, 0o600);
      let backupZip = Cc["@mozilla.org/zipwriter;1"].createInstance(Ci.nsIZipWriter);
      backupZip.open(backupFile, 0x2A); // PR_CREATE_FILE | PR_TRUNCATE | PR_WRONLY
      this._addDirToZip(backupZip, profDir, "");
      backupZip.close();
    } catch (e) {
      zipReader.close();
      Services.prompt.alert(
        win,
        await this._l10n("vantage-backup-import-title"),
        await this._l10n("vantage-backup-import-backup-fail", { error: String(e) })
      );
      return;
    }

    // Flush current prefs to disk BEFORE overwriting files. This clears the
    // dirty flag so Firefox won't write in-memory prefs back over the
    // restored prefs.js when it exits.
    try {
      Services.prefs.savePrefFile(null);
    } catch (e) {
      dump("Vantage restore: savePrefFile failed: " + e + "\n");
    }

    // Extract over current profile, collect locked files
    let locked = [];
    entries = zipReader.findEntries("*");
    while (entries.hasMore()) {
      let entryName = entries.getNext();
      let entry = zipReader.getEntry(entryName);
      if (entry.isDirectory) {
        continue;
      }
      try {
        let target = profDir.clone();
        target.appendRelativePath(entryName);
        this._ensureDir(target.parent);
        zipReader.extract(entryName, target);
      } catch (e) {
        locked.push(entryName);
      }
    }
    zipReader.close();

    if (locked.length) {
      Services.prompt.alert(
        win,
        await this._l10n("vantage-backup-import-title"),
        await this._l10n("vantage-backup-import-locked", { files: locked.slice(0, 5).join(", ") })
      );
      return;
    }

    // Apply the restored prefs.js into memory: Firefox writes in-memory prefs
    // back to disk on exit, so we must load the backup values into memory now,
    // otherwise the restored prefs.js would be overwritten during shutdown.
    let applied = 0;
    try {
      let prefsFile = profDir.clone();
      prefsFile.append("prefs.js");
      let text = await IOUtils.readUTF8(prefsFile.path);
      let re = /user_pref\("([^"]+)",\s*("(?:[^"\\]|\\.)*"|true|false|-?\d+)\);/g;
      let m;
      while ((m = re.exec(text))) {
        try {
          let name = m[1];
          let raw = m[2].trim();
          if (raw === "true") {
            Services.prefs.setBoolPref(name, true);
          } else if (raw === "false") {
            Services.prefs.setBoolPref(name, false);
          } else if (/^-?\d+$/.test(raw)) {
            Services.prefs.setIntPref(name, parseInt(raw, 10));
          } else {
            let s = raw.slice(1, -1);
            s = s.replace(/\\u([0-9a-fA-F]{4})/g, (_, h) => String.fromCharCode(parseInt(h, 16)));
            s = s.replace(/\\n/g, "\n").replace(/\\t/g, "\t").replace(/\\"/g, '"').replace(/\\\\/g, "\\");
            Services.prefs.setStringPref(name, s);
          }
          applied++;
        } catch (e) {
          // locked pref or type mismatch: skip
        }
      }
      dump("Vantage restore: applied " + applied + " prefs into memory\n");
      Services.prefs.savePrefFile(null);
    } catch (e) {
      dump("Vantage restore: apply prefs failed: " + e + "\n");
    }

    let uiState = "";
    let prefsSize = -1;
    try {
      uiState = Services.prefs.getStringPref("browser.uiCustomization.state", "").slice(0, 80);
      let prefsFile = profDir.clone();
      prefsFile.append("prefs.js");
      prefsSize = prefsFile.fileSize;
    } catch (e) {}
    Services.prompt.alert(
      win,
      await this._l10n("vantage-backup-import-title"),
      await this._l10n("vantage-backup-import-done") +
        "\n\n[verify] prefs applied: " + applied +
        " | prefs.js size: " + prefsSize +
        "\nuiCustomization: " + uiState
    );
    Services.startup.quit(Services.startup.eForceQuit | Services.startup.eRestart);
    } catch (e) {
      this._showError("importProfile: " + e + "\n" + (e && e.stack ? e.stack : ""));
    }
  },

  _ensureDir(dir) {
    if (!dir || dir.exists()) {
      return;
    }
    this._ensureDir(dir.parent);
    try {
      dir.create(Ci.nsIFile.DIRECTORY_TYPE, 0o700);
    } catch (e) {}
  },
};

// ---- 风险操作确认弹窗（拦截式）----
// 复用 Firefox 原生 asyncConfirmEx（同 ETP「关闭修复严重网站问题」的实现，详见
// browser/components/preferences/config/privacy.mjs 的 _confirmBaselineAllowListDisable）。
// 返回 true = 用户确认继续。
async function confirmRiskyChange({ title, body, ok, cancel }) {
  let t, b, okText, cancelText;
  try {
    [t, b, okText, cancelText] = await document.l10n.formatValues([
      { id: title },
      { id: body },
      { id: ok },
      { id: cancel },
    ]);
  } catch (e) {
    // 文案缺失（例如语言包未同步）时也要让弹窗出现，否则拦截会变成"点不动"
    console.error("Vantage: confirm dialog strings missing", title, e);
    t = "Vantage";
    b = "This setting can affect browsing or security. Continue?";
    okText = "Continue";
    cancelText = "Cancel";
  }
  const flags =
    Services.prompt.BUTTON_TITLE_IS_STRING * Services.prompt.BUTTON_POS_1 +
    Services.prompt.BUTTON_TITLE_IS_STRING * Services.prompt.BUTTON_POS_0 +
    Services.prompt.BUTTON_POS_0_DEFAULT;
  const result = await Services.prompt.asyncConfirmEx(
    window.browsingContext,
    Services.prompt.MODAL_TYPE_CONTENT,
    t,
    b,
    flags,
    cancelText,
    okText,
    null,
    null,
    false,
    { useTitle: true }
  );
  return result.QueryInterface(Ci.nsIPropertyBag2).get("buttonNumClicked") == 1;
}

// 拦截 checkbox：用户勾选/取消而进入「风险态」时先弹窗确认。
// 取消 → 回滚 UI 与 pref；同意 → 写入风险值。
//   riskyChecked：哪个方向算「进入风险态」
//   onVal/offVal：风险态 / 安全态 对应的 pref 值
function guardCheckbox(id, riskyChecked, pref, onVal, offVal, messages) {
  const box = document.getElementById(id);
  if (!box) {
    return;
  }
  let busy = false;
  box.addEventListener("command", async event => {
    if (busy || box.checked !== riskyChecked) {
      return;
    }
    // 阻止 window 级 Preferences 监听写入 pref（否则会先写、再回滚）
    event.stopImmediatePropagation();
    busy = true;
    box.checked = !riskyChecked;
    let confirmed = false;
    try {
      confirmed = await confirmRiskyChange(messages);
    } catch (e) {
      console.error("Vantage confirm dialog failed", e);
      confirmed = true; // 弹窗不可用时放行，避免开关"点不动"
    }
    if (confirmed) {
      box.checked = riskyChecked;
      Preferences.get(pref).value = onVal;
    } else {
      Preferences.get(pref).value = offVal;
    }
    busy = false;
  });
}

function setXOriginPolicySyncListeners(checkboxid, pref, onVals, offVals) {
  setSyncFromPrefListener(checkboxid, () => onVals.includes(getPref(pref)));
  setSyncToPrefListener(checkboxid, () =>
    writeGenericPrefs([pref], [2], [0], document.getElementById(checkboxid).checked)
  );
  Preferences.get(pref).on("change", () =>
    makeMasterCheckboxesReactive(checkboxid, () =>
      onVals.includes(getPref(pref))
    )
  );
}


function setBoolSyncListeners(checkboxid, opts, vals) {
  setSyncFromPrefListener(checkboxid, () => readGenericBoolPrefs(opts, vals));
  setSyncToPrefListener(checkboxid, () => writeGenericBoolPrefs(opts, vals, document.getElementById(checkboxid).checked));
  for (let i = 0; i < opts.length; i++) {
    Preferences.get(opts[i]).on("change", () => makeMasterCheckboxesReactive(checkboxid, () => readGenericBoolPrefs(opts, vals)));
  }
}
function setSyncListeners(checkboxid, opts, onVals, offVals) {
  setSyncFromPrefListener(checkboxid, () => readGenericPrefs(opts, onVals, offVals));
  setSyncToPrefListener(checkboxid, () => writeGenericPrefs(opts, onVals, offVals, document.getElementById(checkboxid).checked));
  for (let i = 0; i < opts.length; i++) {
    Preferences.get(opts[i]).on("change", () => makeMasterCheckboxesReactive(checkboxid, () => readGenericPrefs(opts, onVals, offVals)));
  }
}

function makeMasterCheckboxesReactive(checkboxid, func) {
  const shouldBeChecked = func();
  document.getElementById(checkboxid).checked = shouldBeChecked;
}

// Wrapper function in case something more is required (as I suspected in the first iteration of this)
function getPref(pref) {
  const retval = Preferences.get(pref);
/*  if (retval === undefined) {
    return defaultValue;
  } */
  return retval._value;
}
// Returns true if all the preferences in prefs are equal to onVals, false otherwise TODO may need a third array for their default values because mozilla is dumb, after testing though pretty sure this was misinformation being spread by comments in default FF code that has long since been fixed
function readGenericBoolPrefs(prefs, onVals) {
  for (let i = 0; i < prefs.length; i++) {
    if (getPref(prefs[i]) != onVals[i]) {
      return false;
    }
  }
  return true;
}
function writeGenericBoolPrefs(opts, vals, changeToOn) {
  valsCopy = [...vals];
  if (!changeToOn) {
    for (let i = 0; i < vals.length; i++) {
      valsCopy[i] = !vals[i];
    }
  }
  // Start at 1 because returning sets the last one
  for (let i = 1; i < vals.length; i++) {
    Services.prefs.setBoolPref(opts[i], valsCopy[i]);
  }
  return valsCopy[0];
}

// Returns true if all the preferences in prefs are equal to onVals, false otherwise... currently the same as for Bool as offVals is ignored
function readGenericPrefs(prefs, onVals, offVals) {
  for (let i = 0; i < prefs.length; i ++) {
    let temp = getPref(prefs[i]);
    if (getPref(prefs[i]) != onVals[i]) {
      return false;
    }
  }
  return true;
}
function writeGenericPrefs(opts, onVals, offVals, changeToOn) {
  let writeArr = (changeToOn) ? onVals : offVals;
  for (let i = 1; i < opts.length; i++) {
    let type = typeof(writeArr[i]);
    if (type == "number") {
      Services.prefs.setIntPref(opts[i], writeArr[i]);
    } else if (type == "boolean") {
      Services.prefs.setBoolPref(opts[i], writeArr[i]);
    } else if (type == "string") {
      Services.prefs.setCharPref(opts[i], writeArr[i]);
    } else {
      console.log("BADNESS 10000");
    }
  }
  return writeArr[0];
}

Preferences.get("identity.fxaccounts.enabled").on("change", () => {
  confirmRestartPrompt(
    Services.prefs.getBoolPref("identity.fxaccounts.enabled"), // Restart is required to *enable* / *disable* the pref
    1, // Default Button Index
    true, // Cancel instead of Revert Button
    false // No Restart Later button
  ).then(buttonIndex => {
    if (buttonIndex == CONFIRM_RESTART_PROMPT_RESTART_NOW) {
      Services.startup.quit(
        Ci.nsIAppStartup.eAttemptQuit | Ci.nsIAppStartup.eRestart
      );
      return;
    }
  });
});
