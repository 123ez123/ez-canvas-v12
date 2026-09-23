import { createCanvasProjectSaveController } from "./canvasProjectSaveController.js";
import { buildCanvasProjectContext, createCanvasProjectOperations } from "./canvasProjectOperations.js";
import { clearElement, setStaticInnerHTML, setText } from "../utils/dom.js";
import { stripCanvasProjectFileExtension } from "../utils/canvasProjectFileNames.js";
import { canUseDesktopProjectApi, exportDesktopProjectPackage, importDesktopProjectPackage, openDesktopProject } from "../services/desktopProjectService.js";
import { deleteV2ProjectFromServer, fetchV2ProjectsFromServer } from "../../api/projectsV2Api.js";
import { showContextMenu } from "./interaction/contextMenuPresenter.js";
import { closeSidebarSubmenu, registerSidebarSubmenu } from "./sidebarSubmenuController.js";
import { t } from "../i18n/index.js";
import { desktopBridge } from "../services/desktopBridge.js";
import { assertCanvasProjectSaveAllowed } from "../services/canvasProjectAccess.js";
import { createCanvasProjectBadge } from "../components/sharedProjectIcon.js";
import { CANVAS_TOOLBAR_PLACEMENT_EVENT, normalizeCanvasToolbarPlacement } from "./canvasToolbarPlacement.js";
function projectDropdownText(_0x27b7e9, _0x20bbf1 = {}) {
  return t("projectDropdown." + _0x27b7e9, _0x20bbf1);
}
function stripProjectFileExtensionFromName(_0x347575) {
  return stripCanvasProjectFileExtension(_0x347575);
}
const CanvasProjectDropdownManager = {
  init(_0x3b58a9 = {}) {
    const _0x934712 = 12;
    const _0x1d2018 = 12;
    const elementById = document.getElementById("btnCanvasLogo");
    const elementById2 = document.getElementById("canvasProjDropdown");
    const element_b03efb = elementById2?.querySelector(".cpd-header");
    const elementById3 = document.getElementById("canvasProjList");
    const elementById4 = document.getElementById("btnCloseProjDropdown");
    const elementById5 = document.getElementById("btnNewCanvas");
    const elementById6 = document.getElementById("saveDialogOverlay");
    const elementById7 = document.getElementById("saveDialogInput");
    const elementById8 = document.getElementById("saveDialogCancel");
    const elementById9 = document.getElementById("saveDialogConfirm");
    const _0x4e6ca3 = typeof _0x3b58a9.getCanvasToolbarPlacement === "function" ? _0x3b58a9.getCanvasToolbarPlacement : () => "left";
    const _0x4ecc71 = typeof _0x3b58a9.onWorkspaceProjectPackageImported === "function" ? _0x3b58a9.onWorkspaceProjectPackageImported : null;
    let _0x5e767b = null;
    const projectWorkspaceSessions = _0x3b58a9.projectWorkspaceSessions || {
      async save() {},
      async load() {
        return null;
      },
      async clear() {},
      async move() {}
    };
    let _0xe6d9e1 = 0;
    let _0x1e9cb9 = false;
    if (!elementById || !elementById2 || !elementById6) {
      return;
    }
    const projectOperations = _0x3b58a9.projectOperations || createCanvasProjectOperations({
      getCanvasManager: () => window.CanvasTabManager,
      getActiveProjectContext: _0x138309,
      onProjectHydrated: _0x3b58a9.onProjectHydrated,
      renameTemporaryProject: _0x3b58a9.renameTemporaryProject,
      projectWorkspaceSessions: projectWorkspaceSessions,
      applySourceNames: _0xc9e12c => window._v2ApplySourceNamesFromFileNameToCanvas?.(_0xc9e12c),
      requestCacheSave: () => window._triggerLocalCacheSave?.()
    });
    document.body.appendChild(elementById2);
    function _0x1b98e7() {
      if (!elementById || !elementById2) {
        return;
      }
      const boundingClientRect = elementById.getBoundingClientRect();
      const _0x5c93f0 = elementById2.classList.contains("open");
      if (!_0x5c93f0) {
        elementById2.classList.add("open");
      }
      const height = elementById2.getBoundingClientRect().height || elementById2.offsetHeight || 0;
      const width = elementById2.getBoundingClientRect().width || elementById2.offsetWidth || 0;
      const canvasToolbarPlacement = normalizeCanvasToolbarPlacement(_0x4e6ca3());
      elementById2.dataset.placement = canvasToolbarPlacement;
      if (canvasToolbarPlacement === "bottom") {
        const _0x387f08 = window.innerWidth - width - _0x1d2018;
        const _0x3d90f3 = boundingClientRect.left + (boundingClientRect.width - width) / 2;
        const _0x18cb6e = _0x387f08 <= _0x1d2018 ? _0x1d2018 : Math.min(Math.max(_0x3d90f3, _0x1d2018), _0x387f08);
        const _0x3d4ce1 = Math.max(_0x1d2018, boundingClientRect.top - _0x934712 - height);
        elementById2.style.left = _0x18cb6e + "px";
        elementById2.style.top = _0x3d4ce1 + "px";
        if (!_0x5c93f0) {
          elementById2.classList.remove("open");
        }
        return;
      }
      const _0x32c4c8 = boundingClientRect.top + (boundingClientRect.height - height) / 2;
      const _0x478aaa = window.innerHeight - height - _0x1d2018;
      const _0x253b70 = _0x478aaa <= _0x1d2018 ? _0x1d2018 : Math.min(Math.max(_0x32c4c8, _0x1d2018), _0x478aaa);
      const _0x2a008e = Math.max(_0x1d2018, window.innerWidth - width - _0x1d2018);
      const _0x59863a = canvasToolbarPlacement === "right" ? boundingClientRect.left - _0x934712 - width : boundingClientRect.right + _0x934712;
      const _0x2da39f = Math.min(Math.max(_0x59863a, _0x1d2018), _0x2a008e);
      elementById2.style.left = _0x2da39f + "px";
      elementById2.style.top = _0x253b70 + "px";
      if (!_0x5c93f0) {
        elementById2.classList.remove("open");
      }
    }
    function _0x1f04da(_0x454aa1) {
      const date = new Date(_0x454aa1 * 1000);
      return date.getFullYear() + "-" + String(date.getMonth() + 1).padStart(2, "0") + "-" + String(date.getDate()).padStart(2, "0") + " " + String(date.getHours()).padStart(2, "0") + ":" + String(date.getMinutes()).padStart(2, "0");
    }
    function _0x16c016() {
      const elementById10 = document.getElementById("projectNameText");
      return String(elementById10?.textContent || "").trim() || projectDropdownText("unnamedCanvas");
    }
    function _0x5e1455() {
      const CanvasTabManager = window.CanvasTabManager;
      const _0x2f651e = String(CanvasTabManager?.getActiveCanvasId?.() || CanvasTabManager?._activeId || "").trim();
      const _0x23fd50 = Array.isArray(CanvasTabManager?._canvases) ? CanvasTabManager._canvases : [];
      const _0x4c9b71 = _0x23fd50.find(_0x1198e7 => String(_0x1198e7?.id || "") === _0x2f651e) || _0x23fd50[0];
      return String(_0x4c9b71?.name || "").trim();
    }
    function _0x223cbf(_0x31f372) {
      const _0x27fb90 = String(_0x31f372 || "").trim();
      if (!_0x27fb90) {
        return true;
      }
      const set = new Set(["新项目", "New project", projectDropdownText("unnamedCanvas"), t("project.newProject"), t("projectManager.newProjectFallback"), t("projectLifecycle.untitledProject"), t("projectLifecycle.untitledCanvas"), t("projectLifecycle.defaultCanvas"), t("canvasTabs.defaultCanvasName"), t("canvasTabs.untitledCanvas")].map(_0x5434cd => String(_0x5434cd || "").trim()).filter(Boolean));
      if (set.has(_0x27fb90)) {
        return true;
      }
      return /^(?:画布|Canvas)\s+\d+$/i.test(_0x27fb90);
    }
    function _0x1c6d4c(_0x3567d6) {
      return stripProjectFileExtensionFromName(_0x3567d6).replace(/\s+/g, " ").trim().toLowerCase();
    }
    function _0x1c19bd(_0x3efc21, _0xef8d5) {
      const _0x4b6ad4 = _0x1c6d4c(_0xef8d5);
      if (!_0x4b6ad4) {
        return false;
      }
      return [_0x3efc21?.name, _0x3efc21?.filename].some(_0x377392 => _0x1c6d4c(_0x377392) === _0x4b6ad4);
    }
    async function _0x5b3e06(_0xb76dd1) {
      const v2ProjectsFromServer = await fetchV2ProjectsFromServer();
      return v2ProjectsFromServer.some(_0x54e501 => _0x1c19bd(_0x54e501, _0xb76dd1));
    }
    function _0x3c6856() {
      const _0x5dafaf = _0x5e1455();
      if (_0x5dafaf) {
        return _0x5dafaf;
      }
      return _0x16c016();
    }
    function _0x1f9d23() {
      return window.CanvasTabManager?.getMultiDataSnapshot?.({
        sanitizeForPersistence: true
      }) || {
        canvases: [],
        activeCanvasId: null
      };
    }
    function _0x192b24() {
      return stripProjectFileExtensionFromName(window.currentProjectId || window._v2CurrentFile || "");
    }
    function _0x138309() {
      return window.CanvasTabManager?.getCanvasProjectContext?.() || {
        projectId: window.currentProjectId || "",
        filename: window._v2CurrentFile || "",
        projectName: _0x16c016(),
        recentId: window._v2CurrentRecentProjectId || "",
        displayPath: window._v2CurrentProjectDisplayPath || "",
        lastModified: Number(window._v2CurrentProjectLastModified || 0) || 0,
        isTemporary: false,
        workspaceProjectScoped: window._v2WorkspaceProjectScoped !== false
      };
    }
    function _0x1b8bd0() {
      const _0x4cdd6c = _0x1f9d23();
      if (window._v2WorkspaceProjectScoped === true) {
        return _0x4cdd6c;
      }
      const _0x57b385 = Array.isArray(_0x4cdd6c?.canvases) ? _0x4cdd6c.canvases : [];
      const _0x147628 = _0x57b385.find(_0x549031 => _0x549031?.id === _0x4cdd6c.activeCanvasId) || _0x57b385[0] || null;
      return {
        ..._0x4cdd6c,
        canvases: _0x147628 ? [_0x147628] : [],
        activeCanvasId: _0x147628?.id || null
      };
    }
    async function _0x4da778(_0xeed53e = "") {
      const _0x3e855e = _0x192b24();
      const set = new Set([_0xeed53e, _0x3e855e].map(stripProjectFileExtensionFromName).filter(Boolean));
      if (window.CanvasTabManager?.hasDirtyCanvases?.() === true) {
        await projectWorkspaceSessions.save({
          projectId: _0x3e855e,
          projectName: _0x16c016(),
          multiData: _0x1b8bd0(),
          hasUnsavedChanges: true
        });
        set.delete(_0x3e855e);
      }
      await Promise.all(Array.from(set, _0x211f08 => projectWorkspaceSessions.clear(_0x211f08)));
    }
    function _0x430910(_0x12e4fa = {}) {
      const _0x18f9c4 = _0x1f9d23();
      const _0x2936d1 = Array.isArray(_0x18f9c4?.canvases) ? _0x18f9c4.canvases : [];
      if (!_0x2936d1.length) {
        return {
          projectName: String(_0x12e4fa.projectName || _0x16c016()).trim(),
          multiData: _0x18f9c4
        };
      }
      const _0x51283c = String(_0x12e4fa.canvasId || window.CanvasTabManager?.getActiveCanvasId?.() || _0x18f9c4.activeCanvasId || "").trim();
      const _0x3020b7 = _0x2936d1.find(_0x37f5b0 => String(_0x37f5b0?.id || "") === _0x51283c) || _0x2936d1.find(_0x243b0d => String(_0x243b0d?.id || "") === String(_0x18f9c4.activeCanvasId || "")) || _0x2936d1[0];
      const _0x59bc06 = String(_0x12e4fa.projectName || _0x3020b7?.name || _0x16c016()).trim();
      const _0x50b65e = _0x3020b7 && _0x12e4fa.renameActiveCanvas ? {
        ..._0x3020b7,
        name: _0x59bc06
      } : _0x3020b7;
      return {
        projectName: _0x59bc06,
        multiData: {
          ..._0x18f9c4,
          canvases: _0x50b65e ? [_0x50b65e] : [],
          activeCanvasId: _0x50b65e?.id || _0x51283c || null
        }
      };
    }
    function _0x5d1ba5(_0x47f406 = [], _0x17abb8 = 3) {
      const _0x3b1a8d = Array.isArray(_0x47f406) ? _0x47f406.map(_0x25da35 => String(_0x25da35?.localPath || _0x25da35?.url || _0x25da35 || "").trim()).filter(Boolean) : [];
      if (!_0x3b1a8d.length) {
        return "";
      }
      const _0x22ec9c = _0x3b1a8d.slice(0, _0x17abb8).join(projectDropdownText("listSeparator"));
      if (_0x3b1a8d.length > _0x17abb8) {
        return projectDropdownText("listMore", {
          items: _0x22ec9c,
          count: _0x3b1a8d.length
        });
      } else {
        return _0x22ec9c;
      }
    }
    function _0x268802(_0x53f49c = {}) {
      if (_0x53f49c.code === "MISSING_LOCAL_ASSETS") {
        const _0x4c7cba = _0x5d1ba5(_0x53f49c.missing);
        if (_0x4c7cba) {
          return projectDropdownText("packageExport.missingLocalWithSummary", {
            summary: _0x4c7cba
          });
        } else {
          return projectDropdownText("packageExport.missingLocal");
        }
      }
      if (_0x53f49c.code === "REMOTE_MEDIA_NOT_LOCALIZED") {
        const _0x3bc518 = _0x5d1ba5(_0x53f49c.remoteMedia);
        if (_0x3bc518) {
          return projectDropdownText("packageExport.remoteNotLocalizedWithSummary", {
            summary: _0x3bc518
          });
        } else {
          return projectDropdownText("packageExport.remoteNotLocalized");
        }
      }
      return _0x53f49c.message || projectDropdownText("packageExport.failed");
    }
    function _0x5c3fa9(_0x4dd9da = []) {
      const _0x4e5379 = Array.isArray(_0x4dd9da) ? _0x4dd9da : [];
      const _0x3d31eb = _0x4e5379.filter(_0x1042e7 => _0x1042e7?.type === "missing-original-video-fallback").length;
      if (_0x3d31eb <= 0) {
        return "";
      }
      return projectDropdownText("packageExport.missingOriginalVideos", {
        count: _0x3d31eb
      });
    }
    function _0x146544(_0x33ad4c = "pkg") {
      return _0x33ad4c + "-" + Date.now() + "-" + Math.random().toString(36).slice(2, 8);
    }
    let _0xc9032a = null;
    function _0x5b332e(_0x2f60c9) {
      const _0x3582c9 = Math.max(0, Math.floor((Date.now() - _0x2f60c9) / 1000));
      if (_0x3582c9 < 60) {
        return projectDropdownText("elapsedSeconds", {
          seconds: _0x3582c9
        });
      }
      const _0x3b9cc5 = Math.floor(_0x3582c9 / 60);
      const _0x3c99ae = String(_0x3582c9 % 60).padStart(2, "0");
      return projectDropdownText("elapsedMinutesSeconds", {
        minutes: _0x3b9cc5,
        seconds: _0x3c99ae
      });
    }
    function _0x25170e(_0x36fa42 = {}) {
      const _0x1dd228 = String(_0x36fa42?.message || projectDropdownText("packageProcessing")).trim();
      const _0xbd9929 = Number(_0x36fa42?.progress);
      if (!Number.isFinite(_0xbd9929) || _0xbd9929 < 0) {
        return _0x1dd228;
      }
      return _0x1dd228 + " · " + Math.round(Math.max(0, Math.min(1, _0xbd9929)) * 100) + "%";
    }
    function _0x4a4537(_0x8f0f6d = {}) {
      if (!_0xc9032a) {
        return;
      }
      const {
        root: root,
        titleEl: titleEl,
        messageEl: messageEl,
        elapsedEl: elapsedEl,
        progressEl: progressEl,
        startedAt: startedAt
      } = _0xc9032a;
      const _0x5096ba = String(_0x8f0f6d?.title || projectDropdownText("collectingCurrentProject")).trim();
      const _0x808b85 = _0x25170e(_0x8f0f6d);
      const _0x4fd30b = _0x5b332e(startedAt);
      const _0x4b8552 = Number(_0x8f0f6d?.progress);
      const isFinite = Number.isFinite(_0x4b8552) && _0x4b8552 >= 0;
      setText(titleEl, _0x5096ba);
      setText(messageEl, _0x808b85);
      setText(elapsedEl, _0x4fd30b);
      root.setAttribute("aria-label", _0x5096ba + "，" + _0x808b85 + "，" + _0x4fd30b);
      if (isFinite) {
        root.classList.add("has-progress");
      } else {
        root.classList.remove("has-progress");
      }
      progressEl.hidden = !isFinite;
      if (isFinite) {
        progressEl.value = Math.max(0, Math.min(1, _0x4b8552));
      }
      _0xc9032a.lastPayload = _0x8f0f6d;
    }
    function _0x1789c6(_0x2096ff = {}) {
      if (typeof document === "undefined" || !document.body) {
        return;
      }
      if (_0xc9032a?.root) {
        _0x4a4537(_0x2096ff);
        return;
      }
      document.getElementById?.("project-package-loading")?.remove?.();
      const element = document.createElement("div");
      element.id = "project-package-loading";
      element.className = "project-package-loading is-visible";
      element.setAttribute("role", "status");
      element.setAttribute("aria-live", "polite");
      const element2 = document.createElement("div");
      element2.className = "project-package-loading-panel";
      const element3 = document.createElement("div");
      element3.className = "project-package-loading-spinner";
      element3.setAttribute("aria-hidden", "true");
      const element4 = document.createElement("div");
      element4.className = "project-package-loading-body";
      const element5 = document.createElement("div");
      element5.className = "project-package-loading-title";
      const element6 = document.createElement("div");
      element6.className = "project-package-loading-message";
      const element7 = document.createElement("div");
      element7.className = "project-package-loading-meta";
      const element8 = document.createElement("span");
      element8.className = "project-package-loading-elapsed";
      element7.appendChild(element8);
      const element9 = document.createElement("progress");
      element9.className = "project-package-loading-progress";
      element9.max = 1;
      element9.value = 0;
      element9.hidden = true;
      element4.appendChild(element5);
      element4.appendChild(element6);
      element4.appendChild(element7);
      element4.appendChild(element9);
      element2.appendChild(element3);
      element2.appendChild(element4);
      element.appendChild(element2);
      document.body.appendChild(element);
      const _0x4ae755 = typeof window.setInterval === "function" ? window.setInterval.bind(window) : setInterval;
      _0xc9032a = {
        root: element,
        titleEl: element5,
        messageEl: element6,
        elapsedEl: element8,
        progressEl: element9,
        startedAt: Date.now(),
        lastPayload: _0x2096ff,
        timerId: _0x4ae755(() => {
          _0x4a4537(_0xc9032a?.lastPayload || {});
        }, 1000)
      };
      _0x4a4537(_0x2096ff);
    }
    function _0x43fee8(_0x1f805b = {}) {
      if (!_0xc9032a) {
        _0x1789c6(_0x1f805b);
      }
      _0x4a4537(_0x1f805b);
    }
    async function _0x3cdf1a() {
      if (typeof window.requestAnimationFrame === "function") {
        await new Promise(_0x27abe5 => {
          window.requestAnimationFrame(() => {
            window.requestAnimationFrame(_0x27abe5);
          });
        });
        return;
      }
      const _0x268e7e = typeof window.setTimeout === "function" ? window.setTimeout.bind(window) : setTimeout;
      await new Promise(_0x5762c1 => _0x268e7e(_0x5762c1, 0));
    }
    async function _0x2a5a34(_0x18bb0d = projectDropdownText("loadingProjectDefault")) {
      _0x1789c6({
        title: projectDropdownText("loadingProjectTitle"),
        message: _0x18bb0d
      });
      await _0x3cdf1a();
    }
    function _0x42fd4c() {
      if (!_0xc9032a) {
        return;
      }
      const _0x2acd58 = _0xc9032a;
      _0xc9032a = null;
      const _0xd9b3f7 = typeof window.clearInterval === "function" ? window.clearInterval.bind(window) : clearInterval;
      const _0x53ccc3 = typeof window.setTimeout === "function" ? window.setTimeout.bind(window) : setTimeout;
      _0xd9b3f7(_0x2acd58.timerId);
      _0x2acd58.root.classList.remove("is-visible");
      _0x2acd58.root.classList.add("is-hiding");
      _0x53ccc3(() => _0x2acd58.root.remove?.(), 180);
    }
    function _0x17e126(_0x2ae620, {
      title = projectDropdownText("collectingCurrentProject")
    } = {}) {
      if (!desktopBridge.project.isAvailable()) {
        return () => {};
      }
      const _0x4871f5 = desktopBridge.project.onPackageProgress((_0x428510 = {}) => {
        if (String(_0x428510?.operationId || "") !== _0x2ae620) {
          return;
        }
        _0x43fee8({
          title: title,
          ..._0x428510
        });
      });
      if (typeof _0x4871f5 === "function") {
        return _0x4871f5;
      } else {
        return () => {};
      }
    }
    function _0x4ac8c4(element_2cd138) {
      if (!element_2cd138) {
        return;
      }
      element_2cd138.classList.remove("is-shaking");
      element_2cd138.offsetWidth;
      element_2cd138.classList.add("is-shaking");
      window.setTimeout(() => {
        element_2cd138.classList.remove("is-shaking");
      }, 240);
    }
    function _0xd64379(_0xc6c230, _0x7ef6f3, _0x2a65b8) {
      _0x4ac8c4(_0xc6c230);
      window.setTimeout(() => {
        _0x7ef6f3.hidden = true;
        _0x2a65b8.hidden = false;
      }, 180);
    }
    function _0x18119b() {
      _0x5e767b?.close?.();
      _0x5e767b = null;
    }
    function _0x246585(_0x57abdf) {
      return !!_0x57abdf?.closest?.("[data-sidebar-submenu-owner=\"canvas-project\"]");
    }
    async function _0x6cc779(_0x1e9af0, _0x509611, _0xb8c08f = {}) {
      const _0x2c2781 = await projectOperations.renameProject(_0x1e9af0, _0x509611);
      const _0x4f4a85 = _0x2c2781.name;
      _0x1e9af0.name = _0x4f4a85;
      if (_0x2c2781.filename) {
        _0x1e9af0.filename = _0x2c2781.filename;
      }
      if (_0xb8c08f.showSuccessToast !== false) {
        _0x148696(projectDropdownText("renamed", {
          name: _0x4f4a85
        }));
      }
      if (_0xb8c08f.refreshList !== false) {
        await _0x12e59b();
      }
      return {
        ..._0x2c2781,
        name: _0x4f4a85,
        filename: _0x2c2781.filename || _0x1e9af0.filename
      };
    }
    function _0x482d99(_0x95568, _0x1662ca) {
      _0x18119b();
      if (!_0x1662ca || _0x1662ca.parentElement?.querySelector?.(".cpd-item-rename-input")) {
        return;
      }
      const _0x3a99f7 = String(_0x95568?.name || stripProjectFileExtensionFromName(_0x95568?.filename) || "").trim();
      const element = document.createElement("input");
      element.type = "text";
      element.className = "cpd-item-rename-input";
      element.value = _0x3a99f7;
      element.setAttribute("aria-label", projectDropdownText("renameAria", {
        name: _0x3a99f7
      }));
      let _0x53904f = false;
      let _0x4d820f = false;
      const _0x1d6da2 = () => {
        element.remove?.();
        _0x1662ca.hidden = false;
      };
      const _0x4c0727 = () => {
        if (_0x4d820f) {
          return;
        }
        _0x4d820f = true;
        _0x1d6da2();
      };
      const _0x54236b = async () => {
        if (_0x4d820f || _0x53904f) {
          return;
        }
        const _0xc4e9a = String(element.value || "").replace(/\s+/g, " ").trim();
        if (!_0xc4e9a || _0xc4e9a === _0x3a99f7) {
          _0x4c0727();
          return;
        }
        _0x53904f = true;
        element.disabled = true;
        try {
          await _0x6cc779(_0x95568, _0xc4e9a, {
            refreshList: false
          });
          setText(_0x1662ca, _0xc4e9a);
          _0x4d820f = true;
          _0x1d6da2();
          await _0x12e59b();
        } catch (error_457cb3) {
          _0x53904f = false;
          element.disabled = false;
          _0x148696(error_457cb3?.message || projectDropdownText("renameFailed"), "error");
          element.focus?.();
          element.select?.();
        }
      };
      element.addEventListener("keydown", event => {
        if (event.key === "Enter") {
          event.preventDefault();
          _0x54236b();
          return;
        }
        if (event.key === "Escape") {
          event.preventDefault();
          _0x4c0727();
        }
      });
      element.addEventListener("blur", () => {
        _0x54236b();
      });
      _0x1662ca.hidden = true;
      _0x1662ca.parentElement?.appendChild(element);
      element.focus?.();
      element.select?.();
    }
    function _0x6996cc() {
      return elementById3?.querySelector?.(".cpd-item-rename-input") || null;
    }
    function _0x54a939(_0x4f1d12, _0x42ce90) {
      return !!_0x4f1d12 && (_0x42ce90 === _0x4f1d12 || _0x4f1d12.contains?.(_0x42ce90));
    }
    function _0x2517b9(event_3f7356) {
      event_3f7356.preventDefault?.();
      event_3f7356.stopPropagation?.();
      event_3f7356.stopImmediatePropagation?.();
    }
    elementById3?.addEventListener("pointerdown", _0x533efd => {
      const element_e0715c = _0x6996cc();
      if (!element_e0715c || _0x54a939(element_e0715c, _0x533efd.target)) {
        return;
      }
      _0x1e9cb9 = true;
      setTimeout(() => {
        _0x1e9cb9 = false;
      }, 0);
      _0x2517b9(_0x533efd);
      element_e0715c.blur?.();
    }, true);
    elementById3?.addEventListener("click", _0x21b46f => {
      const _0x2e705a = _0x6996cc();
      if (_0x2e705a && _0x54a939(_0x2e705a, _0x21b46f.target)) {
        return;
      }
      if (!_0x2e705a && !_0x1e9cb9) {
        return;
      }
      _0x1e9cb9 = false;
      _0x2517b9(_0x21b46f);
      _0x2e705a?.blur?.();
    }, true);
    function _0x40d5dd(event, _0x4cfb6b, _0x5ef886) {
      event.preventDefault();
      event.stopPropagation();
      _0x18119b();
      _0x5e767b = showContextMenu(Number(event.clientX || event.pageX || 0), Number(event.clientY || event.pageY || 0), [{
        label: projectDropdownText("contextMenu.rename"),
        icon: "edit",
        shortcutActionId: "context-project-rename",
        action: () => _0x482d99(_0x4cfb6b, _0x5ef886.nameEl)
      }, {
        label: projectDropdownText("contextMenu.delete"),
        icon: "delete",
        danger: true,
        shortcutActionId: "context-project-delete",
        action: () => _0xd64379(_0x5ef886.item, _0x5ef886.deleteButton, _0x5ef886.confirmPanel)
      }], {
        ensureItemIcons: true,
        ownerElement: _0x5ef886.item,
        ownerRoot: _0x5ef886.item?.parentElement || _0x5ef886.item,
        sidebarSubmenuOwner: "canvas-project"
      });
    }
    function _0x577dbf(_0x38dc68) {
      const _0x456913 = _0x38dc68?.getBoundingClientRect?.();
      if (!_0x456913) {
        return null;
      }
      const _0x187ffe = Number(_0x456913.left ?? 0);
      const _0x49932d = Number(_0x456913.top ?? 0);
      const _0x452535 = Number(_0x456913.width);
      const _0x481255 = Number(_0x456913.height);
      const _0x4ba20d = Number(_0x456913.right);
      const _0x1d63a4 = Number(_0x456913.bottom);
      const _0x56743f = Number.isFinite(_0x452535) && _0x452535 > 0 ? _0x452535 : Number.isFinite(_0x4ba20d) ? _0x4ba20d - _0x187ffe : 0;
      const _0x21edd3 = Number.isFinite(_0x481255) && _0x481255 > 0 ? _0x481255 : Number.isFinite(_0x1d63a4) ? _0x1d63a4 - _0x49932d : 0;
      if (!Number.isFinite(_0x187ffe) || !Number.isFinite(_0x49932d) || !Number.isFinite(_0x56743f) || !Number.isFinite(_0x21edd3) || _0x56743f <= 0 || _0x21edd3 <= 0) {
        return null;
      }
      return {
        left: _0x187ffe,
        top: _0x49932d,
        width: _0x56743f,
        height: _0x21edd3,
        right: _0x187ffe + _0x56743f,
        bottom: _0x49932d + _0x21edd3
      };
    }
    function _0xfc7452(_0x399d6d) {
      if (!_0x399d6d) {
        return null;
      }
      const _0x14b3ca = Number(window.innerWidth || 0);
      const _0xd8e278 = Number(window.innerHeight || 0);
      if (_0x14b3ca <= 0 || _0xd8e278 <= 0) {
        return _0x399d6d;
      }
      const _0x342482 = Math.max(0, _0x399d6d.left);
      const _0x273a3c = Math.max(0, _0x399d6d.top);
      const _0x46a287 = Math.min(_0x14b3ca, _0x399d6d.right);
      const _0x28dccd = Math.min(_0xd8e278, _0x399d6d.bottom);
      const _0x475103 = _0x46a287 - _0x342482;
      const _0x15b259 = _0x28dccd - _0x273a3c;
      if (_0x475103 <= 0 || _0x15b259 <= 0) {
        return _0x399d6d;
      }
      return {
        left: _0x342482,
        top: _0x273a3c,
        width: _0x475103,
        height: _0x15b259,
        right: _0x46a287,
        bottom: _0x28dccd
      };
    }
    function _0x247f43() {
      const matches = window.matchMedia?.("(prefers-reduced-motion: reduce)")?.matches;
      if (matches) {
        return;
      }
      const _0x20ee5a = _0x577dbf(document.getElementById("v2-canvas")) || _0x577dbf(document.getElementById("v2-wrap"));
      const _0x55cf61 = _0xfc7452(_0x20ee5a);
      const _0x4f957f = _0x577dbf(elementById || document.getElementById("btnCanvasLogo"));
      if (!_0x55cf61 || !_0x4f957f) {
        return;
      }
      const _0xf8b4a2 = _0x55cf61.width / _0x55cf61.height || 4 / 3;
      let _0x2f248a = Math.min(_0x55cf61.width, Math.max(140, Math.min(360, _0x55cf61.width * 0.42)));
      let _0x56e9f2 = _0x2f248a / _0xf8b4a2;
      const _0x407472 = Math.min(_0x55cf61.height, Math.max(96, Math.min(240, _0x55cf61.height * 0.42)));
      if (_0x56e9f2 > _0x407472) {
        _0x56e9f2 = _0x407472;
        _0x2f248a = _0x56e9f2 * _0xf8b4a2;
      }
      _0x2f248a = Math.max(1, Math.round(_0x2f248a));
      _0x56e9f2 = Math.max(1, Math.round(_0x56e9f2));
      const _0x39d91a = _0x55cf61.left + _0x55cf61.width / 2;
      const _0x4fe2df = _0x55cf61.top + _0x55cf61.height / 2;
      const _0x135ec0 = _0x4f957f.left + _0x4f957f.width / 2;
      const _0xd1b7e0 = _0x4f957f.top + _0x4f957f.height / 2;
      const _0x38510b = Math.round(_0x39d91a - _0x2f248a / 2);
      const _0x41c00f = Math.round(_0x4fe2df - _0x56e9f2 / 2);
      const _0x239102 = _0x135ec0 - _0x39d91a;
      const _0x5bfe51 = _0xd1b7e0 - _0x4fe2df;
      const element = document.createElement("div");
      element.className = "v2-project-save-fly";
      element.style.left = _0x38510b + "px";
      element.style.top = _0x41c00f + "px";
      element.style.width = _0x2f248a + "px";
      element.style.height = _0x56e9f2 + "px";
      document.body.appendChild(element);
      const _0x4a7321 = (() => {
        let _0x56c930 = false;
        return () => {
          if (_0x56c930) {
            return;
          }
          _0x56c930 = true;
          element.remove?.();
          if (elementById?.animate) {
            elementById.animate([{
              transform: "scale(1)",
              filter: "brightness(1)"
            }, {
              transform: "scale(1.08)",
              filter: "brightness(1.2)"
            }, {
              transform: "scale(1)",
              filter: "brightness(1)"
            }], {
              duration: 260,
              easing: "cubic-bezier(0.2, 0, 0, 1)"
            });
          }
        };
      })();
      if (typeof element.animate === "function") {
        const _0x4b78b6 = element.animate([{
          transform: "translate(0,0) scale(1)",
          opacity: 1
        }, {
          transform: "translate(" + _0x239102 + "px," + _0x5bfe51 + "px) scale(0.12)",
          opacity: 0.18
        }], {
          duration: 560,
          easing: "cubic-bezier(0.2, 0, 0, 1)"
        });
        _0x4b78b6.onfinish = _0x4a7321;
        _0x4b78b6.oncancel = _0x4a7321;
        return;
      }
      window.setTimeout(_0x4a7321, 560);
    }
    async function _0xcba5ac(_0x34e076) {
      return !!(await projectOperations.appendProject(_0x34e076, {
        applySourceNames: true
      }));
    }
    async function _0x5dc2d9(_0x1e47d9) {
      return !!(await projectOperations.appendProject(_0x1e47d9));
    }
    async function _0x351497(_0x1bb02b = "") {
      let _0x200ec2 = false;
      try {
        if (_0x1bb02b) {
          await _0x2a5a34(projectDropdownText("readingLocalProject"));
          _0x200ec2 = true;
        }
        const _0x1c222d = await openDesktopProject({
          recentId: _0x1bb02b
        });
        if (!_0x1c222d || _0x1c222d.canceled) {
          return;
        }
        if (!_0x200ec2) {
          await _0x2a5a34(projectDropdownText("renderingCanvas"));
          _0x200ec2 = true;
        } else {
          _0x43fee8({
            title: projectDropdownText("loadingProjectTitle"),
            message: projectDropdownText("renderingCanvas")
          });
          await _0x3cdf1a();
        }
        if (await _0xcba5ac(_0x1c222d)) {
          closeSidebarSubmenu("canvas-project");
          _0x148696(projectDropdownText("opened", {
            name: _0x1c222d.projectName || _0x1c222d.filename
          }));
        }
      } catch (error_386035) {
        console.error("[desktopProject] open failed:", error_386035);
        _0x148696(error_386035?.message || projectDropdownText("openLocalFailed"), "error");
      } finally {
        _0x42fd4c();
      }
    }
    const {
      saveProject: saveProject,
      saveProjectAsLocal: saveProjectAsLocal,
      saveCurrentProjectFromShortcut: saveCurrentProjectFromShortcut
    } = createCanvasProjectSaveController({
      windowObject: window,
      getRoot: () => document.getElementById("v2-wrap"),
      getProjectPackageExportSource: _0x430910,
      getActiveCanvasProjectContext: _0x138309,
      getCurrentProjectName: _0x16c016,
      buildProjectContextFromLoadResult: buildCanvasProjectContext,
      reconcileProjectSessionAfterSave: _0x4da778,
      playProjectSaveAbsorb: _0x247f43,
      fetchProjects: _0x12e59b,
      openSaveDialog: _0x13a5dd,
      getShortcutSaveProjectName: _0x3c6856,
      isAutoGeneratedProjectName: _0x223cbf,
      projectNameExistsInProjectList: _0x5b3e06,
      showToast: _0x148696
    });
    async function _0x166ce5(_0x5d9626 = {}) {
      const _0x1e2439 = _0x146544("export-package");
      const _0x375049 = _0x17e126(_0x1e2439, {
        title: projectDropdownText("collectingCurrentProject")
      });
      try {
        const _0x23426b = _0x430910(_0x5d9626);
        const _0x4405d9 = _0x138309();
        const _0x2e533c = await exportDesktopProjectPackage(_0x23426b.projectName || _0x16c016(), _0x23426b.multiData, {
          projectId: _0x4405d9.projectId,
          recentId: _0x4405d9.recentId,
          displayPath: _0x4405d9.displayPath,
          operationId: _0x1e2439
        });
        if (!_0x2e533c || _0x2e533c.canceled) {
          return;
        }
        if (_0x2e533c.blocked) {
          console.warn("[desktopProject] export package blocked:", _0x2e533c);
          _0x148696(_0x268802(_0x2e533c), "error");
          return;
        }
        if (!_0x2e533c.success) {
          _0x148696(_0x2e533c.message || projectDropdownText("packageExport.failed"), "error");
          return;
        }
        const _0x515293 = _0x5c3fa9(_0x2e533c.warnings);
        if (_0x515293) {
          console.warn("[desktopProject] export package warnings:", _0x2e533c.warnings);
          _0x148696(projectDropdownText("packageExport.collectedWithWarning", {
            filename: _0x2e533c.filename || projectDropdownText("packageFallback"),
            warning: _0x515293
          }), "warn");
          return;
        }
        _0x148696(projectDropdownText("packageExport.collected", {
          filename: _0x2e533c.filename || projectDropdownText("packageFallback")
        }));
      } catch (error_5e3c32) {
        console.error("[desktopProject] export package failed:", error_5e3c32);
        _0x148696(error_5e3c32?.message || projectDropdownText("packageExport.failed"), "error");
      } finally {
        _0x375049();
        _0x42fd4c();
      }
    }
    async function _0x36961f({
      path = "",
      file = null
    } = {}) {
      const _0x5b3aa7 = _0x146544("import-package");
      const _0x4108b8 = _0x17e126(_0x5b3aa7, {
        title: projectDropdownText("loadingProjectTitle")
      });
      try {
        if (path || file) {
          await _0x2a5a34(projectDropdownText("readingProjectPackage"));
        }
        const _0x4d0e50 = await importDesktopProjectPackage({
          path: path,
          file: file,
          operationId: _0x5b3aa7
        });
        if (!_0x4d0e50 || _0x4d0e50.canceled) {
          return _0x4d0e50;
        }
        if (_0x4d0e50.projectType && _0x4d0e50.projectType !== "canvas") {
          if (!_0x4ecc71) {
            throw new Error("当前版本无法打开此类型的项目包。");
          }
          await _0x4ecc71(_0x4d0e50);
          closeSidebarSubmenu("canvas-project");
          _0x148696("“" + (_0x4d0e50.projectName || "项目") + "”已导入。");
          return _0x4d0e50;
        }
        if (!_0xc9032a) {
          await _0x2a5a34(projectDropdownText("renderingProjectPackage"));
        } else {
          _0x43fee8({
            title: projectDropdownText("loadingProjectTitle"),
            message: projectDropdownText("renderingProjectPackage")
          });
          await _0x3cdf1a();
        }
        if (await _0x5dc2d9(_0x4d0e50)) {
          closeSidebarSubmenu("canvas-project");
          _0x148696(projectDropdownText("packageImport.loaded", {
            name: _0x4d0e50.projectName || _0x4d0e50.filename
          }));
        }
        return _0x4d0e50;
      } catch (error_1e881a) {
        console.error("[desktopProject] import package failed:", error_1e881a);
        _0x148696(error_1e881a?.message || projectDropdownText("packageImport.failed"), "error");
        return null;
      } finally {
        _0x4108b8();
        _0x42fd4c();
      }
    }
    function _0x69adb1(_0x346912 = "") {
      return _0x36961f({
        path: _0x346912
      });
    }
    function _0x333a1d(_0x3987ae) {
      return _0x36961f({
        file: _0x3987ae
      });
    }
    async function _0x20fe7e(_0x6a9172) {
      if (!_0x6a9172 || typeof _0x6a9172 !== "object") {
        return;
      }
      if (_0x6a9172.success === false) {
        _0x148696(_0x6a9172.error || projectDropdownText("externalOpenFailed"), "error");
        return;
      }
      if (_0x6a9172.kind === "projectPackage") {
        await _0x69adb1(_0x6a9172.path || _0x6a9172.filePath || "");
        return;
      }
      try {
        await _0x2a5a34(projectDropdownText("renderingCanvas"));
        if (await _0xcba5ac(_0x6a9172)) {
          closeSidebarSubmenu("canvas-project");
          _0x148696(projectDropdownText("opened", {
            name: _0x6a9172.projectName || _0x6a9172.filename
          }));
        }
      } catch (error_595431) {
        console.error("[desktopProject] external open failed:", error_595431);
        _0x148696(error_595431?.message || projectDropdownText("externalOpenFailed"), "error");
      } finally {
        _0x42fd4c();
      }
    }
    async function _0x1f7908(_0x41031e) {
      const _0x44e62c = Array.isArray(_0x41031e) ? _0x41031e : [];
      for (const _0x2b0050 of _0x44e62c) {
        await _0x20fe7e(_0x2b0050);
      }
    }
    async function _0x13a61b() {
      if (!desktopBridge.project.isAvailable()) {
        return;
      }
      try {
        await _0x1f7908(await desktopBridge.project.consumeExternalOpenRequests());
      } catch (error_94ee61) {
        console.error("[desktopProject] consume external open failed:", error_94ee61);
        _0x148696(error_94ee61?.message || projectDropdownText("externalOpenFailed"), "error");
      }
    }
    function _0x5d1324() {
      if (!desktopBridge.project.isAvailable()) {
        return;
      }
      if (window.__aiCanvasExternalProjectOpenInstalled) {
        return;
      }
      window.__aiCanvasExternalProjectOpenInstalled = true;
      desktopBridge.project.onExternalOpen(_0x3142f2 => {
        _0x1f7908(_0x3142f2);
      });
      _0x13a61b();
    }
    function _0x4871d2({
      iconId: _0xf8a250,
      title: _0x2e4427,
      onClick: _0x281910
    }) {
      const element = document.createElement("button");
      element.type = "button";
      element.className = "cpd-local-action-btn";
      element.dataset.tooltip = _0x2e4427;
      element.setAttribute("aria-label", _0x2e4427);
      setStaticInnerHTML(element, _0xf8a250);
      element.addEventListener("click", event_5d5133 => {
        event_5d5133.preventDefault();
        event_5d5133.stopPropagation();
        _0x281910?.();
      });
      return element;
    }
    function _0x338a8a() {
      if (!canUseDesktopProjectApi() || !element_b03efb) {
        return;
      }
      let element_22eb62 = element_b03efb.querySelector(".cpd-local-actions");
      if (element_22eb62) {
        return;
      }
      element_22eb62 = document.createElement("div");
      element_22eb62.className = "cpd-local-actions";
      element_22eb62.appendChild(_0x4871d2({
        iconId: "iconFolderOpen18",
        title: projectDropdownText("actions.openLocal"),
        onClick: () => _0x351497()
      }));
      element_22eb62.appendChild(_0x4871d2({
        iconId: "iconSaveAs18",
        title: projectDropdownText("actions.saveAsLocal"),
        onClick: () => saveProjectAsLocal()
      }));
      element_22eb62.appendChild(_0x4871d2({
        iconId: "iconPackageExport18",
        title: projectDropdownText("actions.collectCurrent"),
        onClick: () => _0x166ce5()
      }));
      element_22eb62.appendChild(_0x4871d2({
        iconId: "iconPackageImport18",
        title: projectDropdownText("actions.loadPackage"),
        onClick: () => _0x69adb1()
      }));
      const _0x68ebc0 = element_b03efb.querySelector(".cpd-close");
      element_b03efb.insertBefore(element_22eb62, _0x68ebc0 || null);
    }
    async function _0x12e59b() {
      const _0x5e3848 = ++_0xe6d9e1;
      _0x338a8a();
      clearElement(elementById3);
      const element = document.createElement("div");
      element.className = "cpd-loading";
      element.setAttribute("role", "status");
      element.setAttribute("aria-live", "polite");
      element.setAttribute("aria-busy", "true");
      const element2 = document.createElement("span");
      element2.className = "project-package-loading-spinner";
      element2.setAttribute("aria-hidden", "true");
      const element3 = document.createElement("span");
      setText(element3, projectDropdownText("loading"));
      element.appendChild(element2);
      element.appendChild(element3);
      elementById3.appendChild(element);
      requestAnimationFrame(_0x1b98e7);
      try {
        const v2ProjectsFromServer = await fetchV2ProjectsFromServer();
        if (_0x5e3848 !== _0xe6d9e1) {
          return;
        }
        if (!v2ProjectsFromServer.length) {
          clearElement(elementById3);
          const element4 = document.createElement("div");
          element4.className = "cpd-empty";
          setText(element4, projectDropdownText("emptyProjects"));
          elementById3.appendChild(element4);
          requestAnimationFrame(_0x1b98e7);
          return;
        }
        clearElement(elementById3);
        v2ProjectsFromServer.forEach(_0x29c5d4 => {
          const element4 = document.createElement("div");
          element4.className = "cpd-item";
          element4.dataset.filename = _0x29c5d4.filename;
          element4.dataset.name = _0x29c5d4.name;
          const element5 = document.createElement("div");
          element5.className = "cpd-item-left";
          const element6 = document.createElement("div");
          element6.className = "cpd-item-icon";
          setStaticInnerHTML(element6, "cpdProjectItemIcon16");
          const _0x5794ae = window.CanvasTabManager?.findCanvasIdByProjectIdentity?.({
            filename: _0x29c5d4.filename,
            projectName: _0x29c5d4.name
          });
          const canvasProjectBadge = _0x5794ae && createCanvasProjectBadge(window.CanvasTabManager?.getCanvasProjectAccess?.(_0x5794ae));
          if (canvasProjectBadge) {
            element6.replaceChildren(canvasProjectBadge);
          }
          const element7 = document.createElement("div");
          element7.className = "cpd-item-info";
          const element8 = document.createElement("div");
          element8.className = "cpd-item-name";
          setText(element8, _0x29c5d4.name);
          element7.appendChild(element8);
          element5.appendChild(element6);
          element5.appendChild(element7);
          const element9 = document.createElement("div");
          element9.className = "cpd-item-actions";
          element4.appendChild(element5);
          element4.appendChild(element9);
          const element10 = document.createElement("div");
          element10.className = "cpd-item-delete";
          setStaticInnerHTML(element10, "iconTrash18");
          const element11 = document.createElement("div");
          element11.className = "cpd-confirm-panel";
          element11.hidden = true;
          const element12 = document.createElement("button");
          element12.type = "button";
          element12.className = "cpd-confirm-btn cpd-confirm-btn--danger";
          element12.textContent = "✔";
          element12.setAttribute("aria-label", projectDropdownText("confirm"));
          const element13 = document.createElement("button");
          element13.type = "button";
          element13.className = "cpd-confirm-btn cpd-confirm-btn--neutral";
          element13.textContent = "×";
          element13.setAttribute("aria-label", projectDropdownText("cancel"));
          element11.appendChild(element12);
          element11.appendChild(element13);
          element9.appendChild(element10);
          element9.appendChild(element11);
          element5.addEventListener("click", event_2708cc => {
            event_2708cc.stopPropagation();
            const element_32b513 = _0x6996cc();
            if (element_32b513) {
              if (!_0x54a939(element_32b513, event_2708cc.target)) {
                element_32b513.blur?.();
              }
              return;
            }
            if (_0x1e9cb9) {
              _0x1e9cb9 = false;
              return;
            }
            _0x33c7f2(_0x29c5d4.filename, _0x29c5d4.name);
          });
          element10.addEventListener("click", event_33527d => {
            event_33527d.stopPropagation();
            _0xd64379(element4, element10, element11);
          });
          element13.addEventListener("click", event_3876ae => {
            event_3876ae.stopPropagation();
            element11.hidden = true;
            element10.hidden = false;
          });
          element12.addEventListener("click", async event_8fa9d5 => {
            event_8fa9d5.stopPropagation();
            element12.textContent = "...";
            const _0x307014 = await deleteV2ProjectFromServer(_0x29c5d4.filename);
            if (_0x307014) {
              await projectWorkspaceSessions.clear(_0x29c5d4.filename);
              _0x148696(projectDropdownText("deleted"));
              _0x12e59b();
            } else {
              _0x148696(projectDropdownText("deleteFailed"));
              element12.textContent = "✔";
            }
          });
          element4.addEventListener("contextmenu", _0x3fe703 => {
            _0x40d5dd(_0x3fe703, _0x29c5d4, {
              item: element4,
              nameEl: element8,
              deleteButton: element10,
              confirmPanel: element11
            });
          });
          elementById3.appendChild(element4);
        });
        requestAnimationFrame(_0x1b98e7);
      } catch (error_31816d) {
        if (_0x5e3848 !== _0xe6d9e1) {
          return;
        }
        clearElement(elementById3);
        const element4 = document.createElement("div");
        element4.className = "cpd-empty";
        setText(element4, projectDropdownText("listLoadFailed"));
        elementById3.appendChild(element4);
        requestAnimationFrame(_0x1b98e7);
      }
    }
    async function _0x33c7f2(_0x426065, _0x14dfd7) {
      try {
        const _0x5bd6c5 = await projectOperations.openProject(_0x426065, _0x14dfd7, {
          onProgress: async _0x487b1a => {
            if (_0x487b1a === "reading") {
              await _0x2a5a34(projectDropdownText("readingProjectData"));
            } else {
              _0x43fee8({
                title: projectDropdownText("loadingProjectTitle"),
                message: projectDropdownText("renderingCanvas")
              });
              await _0x3cdf1a();
            }
          }
        });
        if (!_0x5bd6c5) {
          return false;
        }
        closeSidebarSubmenu("canvas-project");
        _0x148696(projectDropdownText("loaded", {
          name: _0x5bd6c5.canvasName
        }));
        return _0x5bd6c5;
      } catch (error_a8ce64) {
        console.error("load project error:", error_a8ce64);
        _0x148696(error_a8ce64?.message || projectDropdownText("loadFailed"), "error");
      } finally {
        _0x42fd4c();
      }
    }
    window._v2SaveProject = saveProject;
    window._v2OpenProjectInCanvasTab = _0x33c7f2;
    window._v2SaveProjectAsLocal = saveProjectAsLocal;
    window._v2ExportCurrentProjectPackage = _0x166ce5;
    window._v2ImportProjectPackageByPath = _0x69adb1;
    window._v2ImportProjectPackageFile = _0x333a1d;
    window._v2LoadImportedCanvasProjectPackage = _0x5dc2d9;
    function _0x148696(_0x124a23, _0x3212d7 = "ok") {
      window.showToast(_0x124a23, _0x3212d7);
    }
    function _0x1242df() {
      if (!elementById || !elementById2) {
        return;
      }
      _0x1b98e7();
      elementById2.classList.add("open");
      requestAnimationFrame(_0x1b98e7);
      _0x12e59b();
    }
    function _0x1f0510() {
      _0xe6d9e1 += 1;
      _0x18119b();
      elementById2.classList.remove("open");
    }
    registerSidebarSubmenu({
      key: "canvas-project",
      button: elementById,
      panel: elementById2,
      open: _0x1242df,
      close: _0x1f0510,
      isOpen: () => elementById2.classList.contains("open"),
      ignorePointerDown: _0x2269b4 => _0x246585(_0x2269b4?.target),
      openClass: "open"
    });
    elementById4?.addEventListener("click", event_4e4b7c => {
      event_4e4b7c.preventDefault();
      event_4e4b7c.stopPropagation();
      closeSidebarSubmenu("canvas-project");
    });
    elementById5?.addEventListener("click", () => {
      closeSidebarSubmenu("canvas-project");
      window.CanvasTabManager?.addCanvas?.();
      _0x148696(projectDropdownText("newCanvasCreated"));
    });
    let _0x556f9f = null;
    let _0x4a0937 = "";
    function _0x13a5dd(_0x77d628 = {}) {
      _0x556f9f?.(false);
      _0x556f9f = null;
      try {
        assertCanvasProjectSaveAllowed(_0x430910(_0x77d628).multiData, window.CanvasTabManager);
      } catch (error_19cdce) {
        _0x148696(error_19cdce.message, "warn");
        return;
      }
      const _0x58e811 = window.CanvasTabManager._canvases.find(_0x277b43 => _0x277b43.id === window.CanvasTabManager._activeId);
      _0x4a0937 = window.CanvasTabManager.getActiveCanvasId();
      elementById7.value = String(_0x77d628.defaultName || _0x58e811?.name || projectDropdownText("unnamedCanvas")).trim();
      elementById6.classList.add("open");
      setTimeout(() => {
        elementById7.focus();
        elementById7.select();
      }, 80);
      return new Promise(_0x13b5e8 => {
        _0x556f9f = _0x13b5e8;
      });
    }
    window._openSaveDialog = _0x13a5dd;
    window._v2SaveProjectFromShortcut = saveCurrentProjectFromShortcut;
    CanvasProjectDropdownManager.renameCurrentProject = async _0x1d2f9c => {
      const _0x53ca8c = _0x138309();
      const _0xb73ba1 = _0x53ca8c?.isTemporary !== true && (!!_0x53ca8c?.filename || !!_0x53ca8c?.projectId);
      const _0xfc2489 = await projectOperations.renameCurrentProject(_0x1d2f9c);
      if (_0xfc2489 && _0xb73ba1) {
        _0x148696(projectDropdownText("renamed", {
          name: _0xfc2489
        }));
        await _0x12e59b();
      }
      return _0xfc2489;
    };
    function _0x558a6f() {
      elementById6.classList.remove("open");
      _0x556f9f?.(false);
      _0x556f9f = null;
    }
    elementById8?.addEventListener("click", _0x558a6f);
    elementById9?.addEventListener("click", () => {
      if (window.CanvasTabManager.getActiveCanvasId() !== _0x4a0937) {
        _0x558a6f();
        return;
      }
      const _0x2717dd = elementById7.value.trim() || projectDropdownText("unnamedCanvas");
      const _0x142c51 = _0x556f9f;
      _0x556f9f = null;
      _0x558a6f();
      saveProject(_0x2717dd, {
        renameActiveCanvas: true,
        saveAs: true
      }).then(_0x9ceed0 => _0x142c51?.(_0x9ceed0 === true), () => _0x142c51?.(false));
    });
    elementById7?.addEventListener("keydown", event => {
      if (event.key === "Enter") {
        event.preventDefault();
        elementById9.click();
      }
      if (event.key === "Escape") {
        event.preventDefault();
        _0x558a6f();
      }
    });
    _0x5d1324();
    window.addEventListener("resize", () => {
      if (elementById2.classList.contains("open")) {
        _0x1b98e7();
      }
    });
    window.addEventListener(CANVAS_TOOLBAR_PLACEMENT_EVENT, () => {
      if (elementById2.classList.contains("open")) {
        _0x1b98e7();
      }
    });
  }
};
export default CanvasProjectDropdownManager;
export { CanvasProjectDropdownManager };
