import { createContextMenuIcon } from "../src/modules/interaction/contextMenuIcons.js";
import { scrollElementHorizontallyWithWheel } from "../src/modules/workspaceHorizontalWheel.js";
const api = globalThis.globalCaptureWindow;
const panel = document.getElementById("capturePanel");
const toolbar = document.getElementById("actionList");
const details = document.getElementById("captureDetails");
const preview = document.getElementById("textPreview");
const more = document.getElementById("moreToggle");
const toggle = document.getElementById("runImmediatelyToggle");
const feedback = document.getElementById("captureFeedback");
const status = document.getElementById("captureStatus");
const hint = document.getElementById("captureHint");
const retry = document.getElementById("retryAction");
const actions = Array.from(panel.querySelectorAll("[data-action-id]"));
const toolbarButtons = Array.from(toolbar.querySelectorAll("button"));
const actionIds = actions.map(_0x5c558 => _0x5c558.dataset.actionId);
const state = {
  captureId: "",
  activeIndex: 0,
  runImmediately: false,
  busy: false,
  phase: "ready",
  expanded: false,
  layoutVersion: 0,
  revision: 0,
  failedAction: null
};
const aiLabels = [["AI 文本", "建文本", "AI 文本节点"], ["AI 生图", "建图像", "AI 图像节点"], ["AI 视频", "建视频", "AI 视频节点"]];
panel.querySelectorAll("[data-icon]").forEach(element_4d5e40 => {
  const contextMenuIcon = createContextMenuIcon(element_4d5e40.dataset.icon, {
    size: 16
  });
  if (contextMenuIcon) {
    element_4d5e40.prepend(contextMenuIcon);
  }
});
function updateRunImmediately(_0x5e18f7) {
  state.runImmediately = _0x5e18f7 === true;
  toggle.setAttribute("aria-checked", String(state.runImmediately));
  actions.slice(1, 4).forEach((element_1ac654, _0x3b6028) => {
    const [_0x444ed9, _0x3063c9, _0x27b596] = aiLabels[_0x3b6028];
    element_1ac654.querySelector("[data-action-label]").textContent = state.runImmediately ? _0x444ed9 : _0x3063c9;
    element_1ac654.setAttribute("aria-label", (state.runImmediately ? "创建并生成" : "仅创建") + _0x27b596);
  });
}
function syncControls() {
  const busy = state.busy || state.phase !== "ready";
  panel.classList.toggle("is-capturing", state.phase === "capturing");
  more.setAttribute("aria-label", state.phase === "capturing" ? "正在读取选中文字…" : "更多操作");
  document.getElementById("closeCapture").hidden = state.phase === "capturing";
  actions.forEach(_0x226105 => {
    _0x226105.disabled = busy;
  });
  toggle.disabled = busy;
  more.disabled = busy;
  panel.setAttribute("aria-busy", String(state.busy || state.phase === "capturing"));
}
function showFeedback(_0x4bbc6a = "", _0x1ee594 = "") {
  status.textContent = _0x4bbc6a;
  hint.textContent = _0x1ee594;
  feedback.hidden = !_0x4bbc6a;
  toolbar.hidden = Boolean(_0x4bbc6a) && state.phase !== "capturing";
  details.hidden = Boolean(_0x4bbc6a) || !state.expanded;
  retry.hidden = !state.failedAction || state.busy;
}
async function setExpanded(_0x12f102, {
  restoreFocus = false
} = {}) {
  state.expanded = _0x12f102 === true;
  details.hidden = !state.expanded;
  more.setAttribute("aria-expanded", String(state.expanded));
  const captureId = state.captureId;
  const _0x55a820 = ++state.layoutVersion;
  if (restoreFocus) {
    more.focus({
      preventScroll: true
    });
  }
  try {
    const _0x26299a = await api?.setExpanded?.({
      captureId: captureId,
      expanded: state.expanded
    });
    if (captureId !== state.captureId || _0x55a820 !== state.layoutVersion) {
      return;
    }
    if (_0x26299a?.ok === false) {
      state.expanded = false;
      details.hidden = true;
      more.setAttribute("aria-expanded", "false");
    }
    panel.classList.toggle("is-above", _0x26299a?.ok === true && _0x26299a.opensUp === true);
  } catch {
    if (captureId !== state.captureId || _0x55a820 !== state.layoutVersion) {
      return;
    }
    state.expanded = false;
    details.hidden = true;
    more.setAttribute("aria-expanded", "false");
  }
}
function setActiveIndex(_0x4cc891, {
  focus = true
} = {}) {
  state.activeIndex = Math.max(0, Math.min(toolbarButtons.length - 1, _0x4cc891));
  toolbarButtons.forEach((_0x3b02d2, _0x4bd6b8) => {
    _0x3b02d2.tabIndex = _0x4bd6b8 === state.activeIndex ? 0 : -1;
  });
  const element_4a0b96 = toolbarButtons[state.activeIndex];
  element_4a0b96.scrollIntoView({
    block: "nearest",
    inline: "nearest"
  });
  if (focus) {
    element_4a0b96.focus({
      preventScroll: true
    });
  }
}
async function choose(_0x203037, _0x38271c = state.runImmediately, _0x24da5b = true) {
  if (state.busy || state.phase !== "ready" || !state.captureId || !actionIds.includes(_0x203037)) {
    return;
  }
  const captureId = state.captureId;
  const revision = state.revision;
  const _0x453295 = {
    actionId: _0x203037,
    runImmediately: _0x38271c,
    ...(_0x24da5b ? {} : {
      rememberRunImmediately: false
    })
  };
  state.busy = true;
  state.failedAction = null;
  setExpanded(false);
  syncControls();
  showFeedback("正在发送到画布…");
  try {
    const _0x57b184 = await api.chooseAction({
      captureId: captureId,
      ..._0x453295
    });
    if (state.captureId !== captureId || state.revision !== revision) {
      return;
    }
    if (_0x57b184?.ok !== true) {
      throw Object.assign(new Error("dispatch-failed"), {
        retryable: _0x57b184?.retryable
      });
    }
    state.busy = false;
    state.captureId = "";
    showFeedback("已发送到画布");
    syncControls();
  } catch (error_4ee4bc) {
    if (state.captureId !== captureId || state.revision !== revision) {
      return;
    }
    state.busy = false;
    state.failedAction = error_4ee4bc?.retryable === true ? _0x453295 : null;
    syncControls();
    showFeedback("发送失败", "选中文字已保留");
    (state.failedAction ? retry : document.getElementById("closeCapture")).focus({
      preventScroll: true
    });
  }
}
async function cancel() {
  if (!state.captureId) {
    return;
  }
  const captureId = state.captureId;
  state.captureId = "";
  state.revision += 1;
  state.busy = false;
  syncControls();
  try {
    await api?.cancel?.({
      captureId: captureId
    });
  } catch {}
}
function captureError(_0x32db10, _0x3e421c) {
  if (_0x32db10 === "shortcut-keys-still-held") {
    return ["请先松开快捷键", "松开后再按 " + _0x3e421c];
  }
  if (_0x32db10 === "copy-command-timeout" || _0x32db10 === "copy-worker-startup-timeout") {
    return ["读取选区超时", "保持文字选中，再按 " + _0x3e421c];
  }
  return ["未能读取选中文字", "重新选中文字，再按 " + _0x3e421c];
}
function present(_0x5e5e41 = {}) {
  state.revision += 1;
  state.layoutVersion += 1;
  state.captureId = String(_0x5e5e41.captureId || "");
  state.phase = _0x5e5e41.phase === "capturing" || _0x5e5e41.phase === "error" ? _0x5e5e41.phase : "ready";
  state.busy = false;
  state.failedAction = null;
  state.expanded = false;
  more.setAttribute("aria-expanded", "false");
  panel.classList.remove("is-above");
  preview.textContent = String(_0x5e5e41.text || "");
  preview.scrollTop = 0;
  details.scrollTop = 0;
  document.getElementById("textCount").textContent = Array.from(preview.textContent).length + " 字";
  document.documentElement.dataset.theme = _0x5e5e41.theme === "light" ? "light" : "dark";
  updateRunImmediately(_0x5e5e41.runImmediately === true);
  syncControls();
  const _0x332e78 = String(_0x5e5e41.shortcutLabel || "Alt+C");
  if (state.phase === "capturing") {
    showFeedback("正在读取选中文字…");
  } else if (state.phase === "error") {
    showFeedback(...captureError(_0x5e5e41.errorReason, _0x332e78));
  } else {
    showFeedback();
  }
  setActiveIndex(Math.max(0, actionIds.indexOf(_0x5e5e41.activeActionId)), {
    focus: false
  });
  const revision = state.revision;
  requestAnimationFrame(() => {
    if (!state.captureId || state.revision !== revision || state.busy) {
      return;
    }
    if (state.phase === "ready") {
      toolbarButtons[state.activeIndex].focus({
        preventScroll: true
      });
    } else if (state.phase === "error") {
      document.getElementById("closeCapture").focus({
        preventScroll: true
      });
    }
  });
  requestAnimationFrame(() => requestAnimationFrame(() => {
    if (!state.captureId || state.revision !== revision) {
      return;
    }
    api?.didPresent?.({
      captureId: state.captureId,
      presentationId: _0x5e5e41.presentationId
    })?.catch?.(() => {});
  }));
}
actions.forEach(element_37707a => {
  element_37707a.addEventListener("click", () => {
    choose(element_37707a.dataset.actionId);
  });
});
toolbarButtons.forEach((element_2b8e2a, _0x48044e) => {
  element_2b8e2a.addEventListener("focus", () => {
    setActiveIndex(_0x48044e, {
      focus: false
    });
  });
});
toolbar.addEventListener("wheel", _0x420fe7 => {
  if (!_0x420fe7.ctrlKey && !_0x420fe7.metaKey) {
    scrollElementHorizontallyWithWheel(_0x420fe7, toolbar);
  }
}, {
  passive: false
});
more.addEventListener("click", () => {
  setExpanded(!state.expanded);
});
toggle.addEventListener("click", () => {
  updateRunImmediately(!state.runImmediately);
});
retry.addEventListener("click", () => {
  if (state.failedAction) {
    choose(state.failedAction.actionId, state.failedAction.runImmediately, state.failedAction.rememberRunImmediately !== false);
  }
});
document.getElementById("closeCapture").addEventListener("click", () => {
  cancel();
});
window.addEventListener("keydown", event => {
  if (event.key === "Escape") {
    event.preventDefault();
    if (state.expanded) {
      setExpanded(false, {
        restoreFocus: true
      });
    } else {
      cancel();
    }
    return;
  }
  if (state.busy || state.phase !== "ready" || state.failedAction || event.altKey || event.ctrlKey || event.metaKey) {
    return;
  }
  const target = event.target;
  if (target === preview || target === toggle || target?.closest?.("#captureFeedback")) {
    return;
  }
  if (/^[1-5]$/.test(event.key)) {
    event.preventDefault();
    choose(actionIds[Number(event.key) - 1]);
    return;
  }
  if (target?.closest?.("#captureDetails")) {
    return;
  }
  if (event.key === "ArrowDown" && target === more) {
    event.preventDefault();
    setExpanded(true).then(() => {
      if (state.expanded && !state.busy) {
        actions[4].focus({
          preventScroll: true
        });
      }
    });
    return;
  }
  if (["ArrowLeft", "ArrowRight", "ArrowDown", "ArrowUp"].includes(event.key)) {
    event.preventDefault();
    const _0xb4668d = event.key === "ArrowLeft" || event.key === "ArrowUp" ? -1 : 1;
    setActiveIndex((state.activeIndex + _0xb4668d + toolbarButtons.length) % toolbarButtons.length);
    return;
  }
  if (event.key === "Enter" && target !== more) {
    event.preventDefault();
    const actionId = target?.closest?.("[data-action-id]")?.dataset.actionId || actionIds[state.activeIndex];
    if (state.activeIndex === 4 && !target?.closest?.("[data-action-id]")) {
      setExpanded(!state.expanded);
      return;
    }
    choose(actionId, event.shiftKey && actionId?.startsWith("ai-") ? !state.runImmediately : state.runImmediately, !event.shiftKey);
  }
});
api?.onPresent?.(present);
globalThis.__presentGlobalCapture = present;
