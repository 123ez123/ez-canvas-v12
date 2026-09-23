import { REPLACEMENT_STUDIO_MODE_ID, REPLACEMENT_STUDIO_NAME } from "./workspaceStudioModes.js";
import { runCircularRevealTransition } from "../utils/circularRevealTransition.js";
import { resolveRendererVirtualizationTier } from "../core/rendererVirtualization.js";
export const WORKSPACE_MODE_CHANGED_EVENT = "workspaceMode:changed";
const CANVAS_MODE_ID = "canvas";
const STORY_MODE_ID = "story";
const REPLICATION_MODE_ID = "replication";
const STORYBOARD_3D_MODE_ID = "storyboard3d";
const CANVAS_MODE_VIEW_TRANSITION_BYPASS_MAX_ZOOM = 0.32;
const WORKSPACE_MODE_IDS = new Set([CANVAS_MODE_ID, STORY_MODE_ID, REPLICATION_MODE_ID, STORYBOARD_3D_MODE_ID, REPLACEMENT_STUDIO_MODE_ID]);
const MODE_BODY_CLASSES = Object.freeze({
  [STORY_MODE_ID]: ["story-workspace-active"],
  [REPLICATION_MODE_ID]: ["story-workspace-active", "replication-workspace-active"],
  [STORYBOARD_3D_MODE_ID]: ["storyboard-3d-workspace-active"],
  [REPLACEMENT_STUDIO_MODE_ID]: ["person-replacement-workspace-active", "replacement-studio-workspace-active"]
});
function normalizeWorkspaceMode(_0x3e186b) {
  if (WORKSPACE_MODE_IDS.has(_0x3e186b)) {
    return _0x3e186b;
  } else {
    return CANVAS_MODE_ID;
  }
}
export function shouldBypassCanvasModeViewTransition({
  currentMode: _0x610cab,
  nextMode: _0x356faf,
  canvasPresentationContext = null
} = {}) {
  if (_0x610cab !== CANVAS_MODE_ID && _0x356faf !== CANVAS_MODE_ID) {
    return false;
  }
  const _0x3bbca1 = Number(canvasPresentationContext?.viewport?.zoom);
  if (!Number.isFinite(_0x3bbca1) || _0x3bbca1 > CANVAS_MODE_VIEW_TRANSITION_BYPASS_MAX_ZOOM) {
    return false;
  }
  return resolveRendererVirtualizationTier({
    viewport: canvasPresentationContext?.viewport,
    nodeCount: canvasPresentationContext?.nodeCount
  }) === "very-dense-low-zoom";
}
export function isStoryboard3DWorkspaceAvailable(_0x3988b7 = globalThis.window) {
  return _0x3988b7?.AI_CANVAS_IS_DEV_BUILD === true && _0x3988b7?.DEV_MODE === true;
}
function renderWorkspaceModeIcon(_0x270302) {
  if (_0x270302 === REPLICATION_MODE_ID) {
    return "<span class=\"workspace-mode-icon workspace-mode-icon--replication\" aria-hidden=\"true\"><svg viewBox=\"0 0 24 24\" fill=\"none\"><rect x=\"3\" y=\"5\" width=\"13\" height=\"14\" rx=\"2\"/><path d=\"m16 9 5-3v12l-5-3M7 9l5 3-5 3z\"/></svg></span>";
  }
  if (_0x270302 === REPLACEMENT_STUDIO_MODE_ID) {
    return "<span class=\"workspace-mode-icon workspace-mode-icon--person-replacement\" aria-hidden=\"true\"><svg viewBox=\"0 0 24 24\" fill=\"none\"><path d=\"M7.5 10.25a3.25 3.25 0 1 0 0-6.5 3.25 3.25 0 0 0 0 6.5Z\"/><path d=\"M2.75 18.75v-1.5a4.75 4.75 0 0 1 4.75-4.75h1.25\"/><path d=\"M16.5 13.75a3 3 0 1 0 0-6 3 3 0 0 0 0 6Z\"/><path d=\"M12.25 20.25v-1.5A3.75 3.75 0 0 1 16 15h1a4.25 4.25 0 0 1 4.25 4.25v1\"/><path d=\"m10.5 8.25 2-2 2 2M12.5 6.25v5\"/></svg></span>";
  }
  if (_0x270302 === STORYBOARD_3D_MODE_ID) {
    return "<span class=\"workspace-mode-icon workspace-mode-icon--storyboard3d\" aria-hidden=\"true\"><svg viewBox=\"0 0 24 24\" fill=\"none\"><path d=\"m12 3 8 4.5v9L12 21l-8-4.5v-9z\"/><path d=\"m4 7.5 8 4.5 8-4.5M12 12v9\"/><circle cx=\"12\" cy=\"8\" r=\"1.5\"/></svg></span>";
  }
  if (_0x270302 === STORY_MODE_ID) {
    return "<span class=\"workspace-mode-icon workspace-mode-icon--story\" aria-hidden=\"true\"><svg viewBox=\"0 0 24 24\" fill=\"none\"><path d=\"M7 3.75h8.5L19 7.25v13H7z\"/><path d=\"M15.5 3.75v3.5H19M10 11h6M10 14.5h6M10 18h4\"/></svg></span>";
  }
  return "<span class=\"workspace-mode-icon workspace-mode-icon--canvas\" aria-hidden=\"true\"><svg viewBox=\"0 0 24 24\" fill=\"none\"><rect x=\"3.75\" y=\"3.75\" width=\"6.5\" height=\"6.5\" rx=\"1.25\"/><rect x=\"13.75\" y=\"3.75\" width=\"6.5\" height=\"6.5\" rx=\"1.25\"/><rect x=\"3.75\" y=\"13.75\" width=\"6.5\" height=\"6.5\" rx=\"1.25\"/><path d=\"M14 17h6M17 14v6\"/></svg></span>";
}
export function renderWorkspaceModeSwitcher(_0x284e79, {
  storyboard3DAvailable = false,
  replicationAvailable = false,
  menuOpen = false
} = {}) {
  const workspaceMode = normalizeWorkspaceMode(_0x284e79);
  const _0x1f20fd = workspaceMode === REPLICATION_MODE_ID ? "复刻工作室" : workspaceMode === STORY_MODE_ID ? "剧本工作室模式" : workspaceMode === REPLACEMENT_STUDIO_MODE_ID ? REPLACEMENT_STUDIO_NAME : workspaceMode === STORYBOARD_3D_MODE_ID ? "3D场景预演模式" : "画布模式";
  const _0x17a722 = storyboard3DAvailable ? "" : "disabled aria-disabled=\"true\"";
  const _0x33eb7b = replicationAvailable ? "" : "disabled aria-disabled=\"true\"";
  const _0x3560d1 = ["workspace-mode-switcher", menuOpen ? "is-open" : ""].filter(Boolean).join(" ");
  return "<div class=\"" + _0x3560d1 + "\" data-story-mode-switcher>\n    <button type=\"button\" class=\"workspace-mode-current\" aria-haspopup=\"menu\" aria-controls=\"workspaceModeMenu\" aria-expanded=\"" + menuOpen + "\">\n      " + renderWorkspaceModeIcon(workspaceMode) + "\n      <span data-story-mode-current>" + _0x1f20fd + "</span>\n      <span class=\"workspace-mode-chevron\" aria-hidden=\"true\"><svg viewBox=\"0 0 24 24\" fill=\"none\"><path d=\"m6 9 6 6 6-6\"/></svg></span>\n    </button>\n    <div class=\"workspace-mode-menu\" id=\"workspaceModeMenu\" role=\"menu\" aria-label=\"工作区模式\" aria-hidden=\"" + !menuOpen + "\">\n      <button type=\"button\" class=\"workspace-mode-option workspace-mode-option--canvas " + (workspaceMode === CANVAS_MODE_ID ? "is-active" : "") + "\" data-story-workspace-mode=\"" + CANVAS_MODE_ID + "\" role=\"menuitem\">\n        " + renderWorkspaceModeIcon(CANVAS_MODE_ID) + "\n        <span class=\"workspace-mode-option-copy\"><span class=\"workspace-mode-option-title\"><strong>画布模式</strong></span><small>节点创作与生成</small></span>\n      </button>\n      <button type=\"button\" class=\"workspace-mode-option workspace-mode-option--story " + (workspaceMode === STORY_MODE_ID ? "is-active" : "") + "\" data-story-workspace-mode=\"" + STORY_MODE_ID + "\" role=\"menuitem\">\n        " + renderWorkspaceModeIcon(STORY_MODE_ID) + "\n        <span class=\"workspace-mode-option-copy\"><span class=\"workspace-mode-option-title\"><strong>剧本工作室</strong><span class=\"workspace-mode-beta-badge\">beta 限免</span></span><small>剧本、素材与分集</small></span>\n      </button>\n      <button type=\"button\" class=\"workspace-mode-option workspace-mode-option--person-replacement " + (workspaceMode === REPLACEMENT_STUDIO_MODE_ID ? "is-active" : "") + "\" data-story-workspace-mode=\"" + REPLACEMENT_STUDIO_MODE_ID + "\" role=\"menuitem\">\n        " + renderWorkspaceModeIcon(REPLACEMENT_STUDIO_MODE_ID) + "\n        <span class=\"workspace-mode-option-copy\"><span class=\"workspace-mode-option-title\"><strong>" + REPLACEMENT_STUDIO_NAME + "</strong><span class=\"workspace-mode-beta-badge\">beta</span><span class=\"workspace-mode-vip-badge\">VIP</span></span><small>角色、镜头与声音替换</small></span>\n      </button>\n      <button type=\"button\" class=\"workspace-mode-option workspace-mode-option--storyboard3d " + (workspaceMode === STORYBOARD_3D_MODE_ID ? "is-active" : "") + "\" data-story-workspace-mode=\"" + STORYBOARD_3D_MODE_ID + "\" role=\"menuitem\" " + _0x17a722 + ">\n        " + renderWorkspaceModeIcon(STORYBOARD_3D_MODE_ID) + "\n        <span class=\"workspace-mode-option-copy\"><span class=\"workspace-mode-option-title\"><strong>3D场景预演</strong></span><small>场景、机位与镜头预演</small></span>\n      </button>\n      <button type=\"button\" class=\"workspace-mode-option workspace-mode-option--replication " + (workspaceMode === REPLICATION_MODE_ID ? "is-active" : "") + "\" data-story-workspace-mode=\"" + REPLICATION_MODE_ID + "\" role=\"menuitem\" " + _0x33eb7b + ">\n        " + renderWorkspaceModeIcon(REPLICATION_MODE_ID) + "\n        <span class=\"workspace-mode-option-copy\"><span class=\"workspace-mode-option-title\"><strong>复刻工作室</strong><span class=\"workspace-mode-beta-badge\">beta 限免</span></span><small>" + (replicationAvailable ? "原片分析与视频复刻" : "仅开发者模式可用") + "</small></span>\n      </button>\n    </div>\n  </div>";
}
function resolveMountTarget(_0x4927d3, _0x43f056) {
  if (typeof _0x43f056 === "string") {
    return _0x4927d3?.querySelector?.(_0x43f056) || null;
  }
  return _0x43f056 || null;
}
export function createWorkspaceModeCoordinator({
  documentObject = globalThis.document,
  windowObject = globalThis.window,
  mountTarget = ".header",
  initialMode = CANVAS_MODE_ID,
  canvasWorkspace = null,
  storyWorkspace = null,
  replicationWorkspace = null,
  storyboard3DWorkspace = null,
  replacementStudio = null,
  getCanvasPresentationContext = null
} = {}) {
  if (!documentObject?.body) {
    return null;
  }
  const mountTarget2 = resolveMountTarget(documentObject, mountTarget);
  if (!mountTarget2) {
    return null;
  }
  const _0x2cb164 = mountTarget2.querySelector?.(".workspace-mode-switcher-wrap");
  if (_0x2cb164?._workspaceModeCoordinator) {
    return _0x2cb164._workspaceModeCoordinator;
  }
  const _0x3b3b14 = Object.freeze({
    [CANVAS_MODE_ID]: canvasWorkspace,
    [STORY_MODE_ID]: storyWorkspace,
    [REPLICATION_MODE_ID]: replicationWorkspace,
    [STORYBOARD_3D_MODE_ID]: storyboard3DWorkspace,
    [REPLACEMENT_STUDIO_MODE_ID]: replacementStudio
  });
  const _0x2f9cf3 = _0x4de4ec => {
    if (_0x4de4ec === REPLICATION_MODE_ID && windowObject?.DEV_MODE !== true) {
      return false;
    }
    const _0xc54380 = _0x3b3b14[_0x4de4ec];
    if (typeof _0xc54380?.isAvailable === "function") {
      try {
        return _0xc54380.isAvailable() !== false;
      } catch {
        return false;
      }
    }
    if (_0x4de4ec === STORYBOARD_3D_MODE_ID) {
      return isStoryboard3DWorkspaceAvailable(windowObject);
    }
    return true;
  };
  const workspaceMode = normalizeWorkspaceMode(initialMode);
  const _0x10dfa7 = {
    mode: _0x2f9cf3(workspaceMode) ? workspaceMode : CANVAS_MODE_ID,
    storyboard3DAvailable: _0x2f9cf3(STORYBOARD_3D_MODE_ID),
    replicationAvailable: _0x2f9cf3(REPLICATION_MODE_ID)
  };
  let _0x5ff1e3 = false;
  let _0x4f2ae7 = 0;
  let mode = _0x10dfa7.mode;
  let _0x522b11 = false;
  let _0x5f15f5 = false;
  let _0xa503f6 = false;
  const element = documentObject.createElement("div");
  element.className = "workspace-mode-switcher-wrap";
  mountTarget2.appendChild(element);
  const _0xebe20 = () => {
    _0xa503f6 = _0x522b11 || _0x5f15f5;
    element.innerHTML = renderWorkspaceModeSwitcher(_0x10dfa7.mode, {
      storyboard3DAvailable: _0x10dfa7.storyboard3DAvailable,
      replicationAvailable: _0x10dfa7.replicationAvailable,
      menuOpen: _0xa503f6
    });
  };
  const _0x1dcd3a = () => {
    canvasWorkspace?.setPresentationActive?.(_0x10dfa7.mode === CANVAS_MODE_ID);
    const set = new Set(MODE_BODY_CLASSES[_0x10dfa7.mode] || []);
    new Set(Object.values(MODE_BODY_CLASSES).flat()).forEach(_0x3544e9 => {
      documentObject.body.classList.toggle(_0x3544e9, set.has(_0x3544e9));
    });
    documentObject.getElementById("v2-canvas")?.setAttribute("aria-hidden", String(_0x10dfa7.mode !== CANVAS_MODE_ID));
    _0xebe20();
  };
  const _0xff0431 = ({
    focus = ""
  } = {}) => {
    const _0x52f21b = _0x522b11 || _0x5f15f5;
    _0xa503f6 = _0x52f21b;
    const _0x122db0 = element.querySelector("[data-story-mode-switcher]");
    const _0x50373e = _0x122db0?.querySelector(".workspace-mode-current");
    const _0x597392 = _0x122db0?.querySelector(".workspace-mode-menu");
    _0x122db0?.classList.toggle("is-open", _0x52f21b);
    _0x50373e?.setAttribute("aria-expanded", String(_0x52f21b));
    _0x597392?.setAttribute("aria-hidden", String(!_0x52f21b));
    if (!_0x52f21b || !focus) {
      return;
    }
    const _0xf100ec = Array.from(_0x597392?.querySelectorAll(".workspace-mode-option:not(:disabled)") || []).filter(_0x4b4301 => _0x4b4301.getAttribute("aria-disabled") !== "true");
    const _0x2a35ba = focus === "last" ? _0xf100ec.at(-1) : _0xf100ec[0];
    const _0x562edc = () => {
      if (!_0xa503f6 || !element.contains(_0x2a35ba)) {
        return;
      }
      _0x2a35ba?.focus?.();
    };
    if (typeof windowObject?.requestAnimationFrame === "function") {
      windowObject.requestAnimationFrame(_0x562edc);
    } else {
      _0x562edc();
    }
  };
  const _0x18d7e3 = (_0x559c90, _0x4e66ea) => {
    const CustomEvent = windowObject?.CustomEvent || globalThis.CustomEvent;
    if (typeof CustomEvent !== "function") {
      return;
    }
    windowObject?.dispatchEvent?.(new CustomEvent(WORKSPACE_MODE_CHANGED_EVENT, {
      detail: {
        mode: _0x559c90,
        previousMode: _0x4e66ea
      }
    }));
  };
  const _0x7fc602 = (_0x15712f, {
    activate = true
  } = {}, _0x4acc64) => {
    if (_0x5ff1e3) {
      return false;
    }
    const workspaceMode2 = normalizeWorkspaceMode(_0x15712f);
    if (!_0x2f9cf3(workspaceMode2)) {
      return false;
    }
    const _0x2aabfd = _0x3b3b14[workspaceMode2];
    let _0x12b503 = true;
    try {
      _0x12b503 = _0x2aabfd?.canActivate?.() !== false;
    } catch {
      _0x12b503 = false;
    }
    if (!_0x12b503) {
      _0x2aabfd?.requestActivation?.({
        retry: () => {
          if (_0x5ff1e3 || _0x4acc64 !== _0x4f2ae7 || mode !== workspaceMode2) {
            return false;
          }
          return _0x7fc602(workspaceMode2, {
            activate: activate
          }, _0x4acc64);
        }
      });
      return false;
    }
    const mode2 = _0x10dfa7.mode;
    const _0x18742f = _0x3b3b14[mode2];
    if (mode2 !== workspaceMode2) {
      let _0x5d9a99 = true;
      try {
        _0x5d9a99 = _0x18742f?.canDeactivate?.({
          nextMode: workspaceMode2
        }) !== false;
      } catch {
        _0x5d9a99 = true;
      }
      if (!_0x5d9a99) {
        _0x18742f?.onNavigationBlocked?.({
          nextMode: workspaceMode2
        });
        return false;
      }
    }
    if (mode2 === workspaceMode2) {
      if (activate && [STORYBOARD_3D_MODE_ID, REPLACEMENT_STUDIO_MODE_ID].includes(workspaceMode2)) {
        const _0xa578c2 = _0x2aabfd?.activate?.({
          previousMode: mode2,
          reactivating: true
        });
        if (!_0xa578c2) {
          return false;
        }
        _0x2aabfd?.onActivated?.({
          previousMode: mode2,
          reactivating: true
        });
      }
      return true;
    }
    let _0x4fa53b = true;
    if (activate && workspaceMode2 !== CANVAS_MODE_ID) {
      _0x4fa53b = _0x2aabfd?.activate?.({
        previousMode: mode2
      });
      if (!_0x4fa53b) {
        return false;
      }
    }
    _0x10dfa7.mode = workspaceMode2;
    _0x1dcd3a();
    const _0x59305a = _0x18742f?.deactivate?.({
      nextMode: workspaceMode2
    });
    if (_0x59305a === false) {
      _0x10dfa7.mode = mode2;
      _0x1dcd3a();
      _0x2aabfd?.deactivate?.({
        nextMode: mode2,
        rollback: true
      });
      _0x18742f?.onNavigationBlocked?.({
        nextMode: workspaceMode2
      });
      return false;
    }
    _0x18d7e3(workspaceMode2, mode2);
    if (activate && _0x4fa53b) {
      _0x2aabfd?.onActivated?.({
        previousMode: mode2
      });
    }
    return true;
  };
  const _0x187e7b = (_0x2bc12e, _0x128e1e = {}) => {
    const workspaceMode2 = normalizeWorkspaceMode(_0x2bc12e);
    mode = workspaceMode2;
    _0x4f2ae7 += 1;
    return _0x7fc602(workspaceMode2, _0x128e1e, _0x4f2ae7);
  };
  const _0x1ca271 = _0x40b004 => {
    const workspaceMode2 = normalizeWorkspaceMode(_0x40b004);
    if (_0x5ff1e3 || mode !== workspaceMode2) {
      return false;
    }
    return _0x7fc602(workspaceMode2, {}, _0x4f2ae7);
  };
  const _0x283d43 = () => {
    if (_0x5ff1e3) {
      return false;
    }
    const _0x51b1e3 = _0x2f9cf3(STORYBOARD_3D_MODE_ID);
    const _0x35cc9d = _0x2f9cf3(REPLICATION_MODE_ID);
    const _0x132407 = _0x10dfa7.storyboard3DAvailable !== _0x51b1e3 || _0x10dfa7.replicationAvailable !== _0x35cc9d;
    if (!_0x132407) {
      return false;
    }
    _0x10dfa7.storyboard3DAvailable = _0x51b1e3;
    _0x10dfa7.replicationAvailable = _0x35cc9d;
    if (!_0x2f9cf3(_0x10dfa7.mode)) {
      _0x187e7b(CANVAS_MODE_ID);
    } else {
      _0xebe20();
    }
    return true;
  };
  const _0x3a3cda = () => {
    _0x522b11 = true;
    _0xff0431();
  };
  const _0x57931b = () => {
    _0x522b11 = false;
    _0xff0431();
  };
  const _0x405503 = _0x2a1b0d => {
    if (element.contains(_0x2a1b0d.target)) {
      if (_0x2a1b0d.target.matches?.(":focus-visible")) {
        _0x5f15f5 = true;
        _0xff0431();
      }
      return;
    }
    if (!_0x5f15f5) {
      return;
    }
    _0x5f15f5 = false;
    _0xff0431();
  };
  const _0x3b3540 = event => {
    const _0x5a2773 = event.target.closest?.(".workspace-mode-current");
    const _0x3b7522 = event.target.closest?.(".workspace-mode-option");
    if (event.key === "Escape" && _0xa503f6) {
      event.preventDefault();
      element.querySelector(".workspace-mode-current")?.focus?.();
      _0x5f15f5 = false;
      _0x522b11 = false;
      _0xff0431();
      return;
    }
    if (_0x5a2773 && (event.key === "ArrowDown" || event.key === "ArrowUp")) {
      event.preventDefault();
      _0x5f15f5 = true;
      _0xff0431({
        focus: event.key === "ArrowUp" ? "last" : "first"
      });
      return;
    }
    if (!_0x3b7522 || !_0xa503f6) {
      return;
    }
    const _0x3dff4a = Array.from(element.querySelectorAll(".workspace-mode-option:not(:disabled)")).filter(_0x32d610 => _0x32d610.getAttribute("aria-disabled") !== "true");
    const _0x4868dc = _0x3dff4a.indexOf(_0x3b7522);
    let _0x10ebc1 = _0x4868dc;
    if (event.key === "ArrowDown") {
      _0x10ebc1 = (_0x4868dc + 1) % _0x3dff4a.length;
    } else if (event.key === "ArrowUp") {
      _0x10ebc1 = (_0x4868dc - 1 + _0x3dff4a.length) % _0x3dff4a.length;
    } else if (event.key === "Home") {
      _0x10ebc1 = 0;
    } else if (event.key === "End") {
      _0x10ebc1 = _0x3dff4a.length - 1;
    } else {
      return;
    }
    event.preventDefault();
    _0x3dff4a[_0x10ebc1]?.focus?.();
  };
  const _0x42b46d = event => {
    const _0x163093 = event.target.closest?.(".workspace-mode-current");
    if (_0x163093 && element.contains(_0x163093)) {
      return;
    }
    const _0x5db2cc = event.target.closest?.("[data-story-workspace-mode]");
    if (!_0x5db2cc || !element.contains(_0x5db2cc)) {
      return;
    }
    if (_0x5db2cc.disabled || _0x5db2cc.getAttribute("aria-disabled") === "true") {
      event.preventDefault();
      return;
    }
    const storyWorkspaceMode = _0x5db2cc.dataset.storyWorkspaceMode;
    if (storyWorkspaceMode === _0x10dfa7.mode && storyWorkspaceMode !== STORYBOARD_3D_MODE_ID) {
      _0x522b11 = false;
      _0x5f15f5 = false;
      _0xff0431();
      _0x187e7b(storyWorkspaceMode);
      return;
    }
    const _0x23cf88 = element.querySelector(".workspace-mode-current");
    const _0x11df4e = () => {
      _0x522b11 = false;
      _0x5f15f5 = false;
      _0xff0431();
      _0x187e7b(storyWorkspaceMode);
    };
    let _0x5d2ecb = null;
    try {
      _0x5d2ecb = getCanvasPresentationContext?.() || null;
    } catch {
      _0x5d2ecb = null;
    }
    if (shouldBypassCanvasModeViewTransition({
      currentMode: _0x10dfa7.mode,
      nextMode: storyWorkspaceMode,
      canvasPresentationContext: _0x5d2ecb
    })) {
      _0x11df4e();
      return;
    }
    runCircularRevealTransition({
      sourceElement: _0x23cf88,
      apply: _0x11df4e,
      documentObject: documentObject,
      windowObject: windowObject,
      rootClassName: "workspace-mode-reveal-transitioning",
      duration: 760
    });
  };
  const _0x87a13 = Object.freeze({
    setMode: _0x187e7b,
    getMode: () => _0x10dfa7.mode,
    resumePendingMode: _0x1ca271,
    refreshAvailability: _0x283d43,
    destroy() {
      if (_0x5ff1e3) {
        return;
      }
      _0x5ff1e3 = true;
      element.removeEventListener("click", _0x42b46d);
      element.removeEventListener("pointerenter", _0x3a3cda);
      element.removeEventListener("pointerleave", _0x57931b);
      element.removeEventListener("keydown", _0x3b3540);
      documentObject.removeEventListener("focusin", _0x405503);
      windowObject?.removeEventListener?.("aicanvas:runtime-info", _0x283d43);
      windowObject?.removeEventListener?.("dev-mode-changed", _0x283d43);
      Object.values(MODE_BODY_CLASSES).flat().forEach(_0x1064a2 => {
        documentObject.body.classList.remove(_0x1064a2);
      });
      documentObject.getElementById("v2-canvas")?.setAttribute("aria-hidden", "false");
      element.remove();
    }
  });
  element._workspaceModeCoordinator = _0x87a13;
  element.addEventListener("click", _0x42b46d);
  element.addEventListener("pointerenter", _0x3a3cda);
  element.addEventListener("pointerleave", _0x57931b);
  element.addEventListener("keydown", _0x3b3540);
  documentObject.addEventListener("focusin", _0x405503);
  windowObject?.addEventListener?.("aicanvas:runtime-info", _0x283d43);
  windowObject?.addEventListener?.("dev-mode-changed", _0x283d43);
  _0x1dcd3a();
  return _0x87a13;
}
