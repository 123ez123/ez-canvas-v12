import AppStoreDefault from "../../core/stores/appStore.js";
import { getShortcuts } from "../shortcuts.js";
import { applySnapGridEnabled, readSnapGridEnabled, subscribeSnapGridChanges } from "../snapGridState.js";
import { getShortcutLabelByAction } from "./settingsShared.js";
import { normalizeConnectionLineStyle } from "../../core/edgePathGeometry.js";
const SELECTION_RELATED_HIGHLIGHT_COLORS = ["white", "blue", "green", "cyan", "purple", "red", "yellow"];
function normalizeSelectionRelatedHighlightColor(_0x154fa3) {
  const _0x42f45f = String(_0x154fa3 || "").trim();
  if (SELECTION_RELATED_HIGHLIGHT_COLORS.includes(_0x42f45f)) {
    return _0x42f45f;
  } else {
    return "white";
  }
}
function getSelectionRelatedHighlightElements() {
  if (typeof document === "undefined") {
    return {
      btnOn: null,
      btnOff: null,
      colorRow: null,
      colorButtons: []
    };
  }
  return {
    btnOn: document.getElementById("btnSelectionRelatedHighlightOn"),
    btnOff: document.getElementById("btnSelectionRelatedHighlightOff"),
    colorRow: document.getElementById("selectionRelatedHighlightColorRow"),
    colorButtons: Array.from(document.querySelectorAll("[data-highlight-color]"))
  };
}
function syncSelectionRelatedHighlightColorButtons(_0x4a1adc) {
  const selectionRelatedHighlightColor = normalizeSelectionRelatedHighlightColor(_0x4a1adc);
  const {
    colorButtons: colorButtons
  } = getSelectionRelatedHighlightElements();
  colorButtons.forEach(element_2893f5 => {
    element_2893f5.classList.toggle("active", element_2893f5.dataset.highlightColor === selectionRelatedHighlightColor);
    element_2893f5.setAttribute?.("aria-pressed", String(element_2893f5.dataset.highlightColor === selectionRelatedHighlightColor));
  });
}
function syncSelectionRelatedHighlightEnabled(_0x5105dd) {
  const _0x3f72f1 = _0x5105dd !== false;
  const {
    btnOn: btnOn,
    btnOff: btnOff,
    colorRow: colorRow,
    colorButtons: colorButtons
  } = getSelectionRelatedHighlightElements();
  btnOn?.classList.toggle("active", _0x3f72f1);
  btnOff?.classList.toggle("active", !_0x3f72f1);
  btnOn?.setAttribute?.("aria-pressed", String(_0x3f72f1));
  btnOff?.setAttribute?.("aria-pressed", String(!_0x3f72f1));
  colorRow?.classList.toggle("settings-row-disabled", !_0x3f72f1);
  colorButtons.forEach(element_2f2840 => {
    element_2f2840.disabled = !_0x3f72f1;
    element_2f2840.setAttribute("aria-disabled", _0x3f72f1 ? "false" : "true");
  });
}
export function setSelectionRelatedHighlightPref(_0x585718, _0x5ca5fb = AppStoreDefault) {
  const _0x5a252a = _0x585718 !== false;
  _0x5ca5fb.setSelectionRelatedHighlightEnabled(_0x5a252a);
  syncSelectionRelatedHighlightEnabled(_0x5a252a);
  return _0x5a252a;
}
export function setSelectionRelatedHighlightColorPref(_0x4b6cf9, _0x355670 = AppStoreDefault) {
  const selectionRelatedHighlightColor = normalizeSelectionRelatedHighlightColor(_0x4b6cf9);
  _0x355670.setSelectionRelatedHighlightColor(selectionRelatedHighlightColor);
  syncSelectionRelatedHighlightColorButtons(selectionRelatedHighlightColor);
  return selectionRelatedHighlightColor;
}
function initSelectionRelatedHighlight() {
  const elementById = document.getElementById("btnSelectionRelatedHighlightOn");
  const elementById2 = document.getElementById("btnSelectionRelatedHighlightOff");
  const _0x5a6ba6 = Array.from(document.querySelectorAll("[data-highlight-color]"));
  if (!elementById || !elementById2) {
    return;
  }
  const state = AppStoreDefault.getState();
  const _0x45b8d9 = state?.ui?.selectionRelatedHighlightEnabled !== false;
  const selectionRelatedHighlightColor = normalizeSelectionRelatedHighlightColor(state?.ui?.selectionRelatedHighlightColor);
  setSelectionRelatedHighlightPref(_0x45b8d9);
  setSelectionRelatedHighlightColorPref(selectionRelatedHighlightColor);
  elementById.addEventListener("click", () => setSelectionRelatedHighlightPref(true));
  elementById2.addEventListener("click", () => setSelectionRelatedHighlightPref(false));
  _0x5a6ba6.forEach(element_292596 => {
    element_292596.addEventListener("click", () => {
      if (element_292596.disabled) {
        return;
      }
      setSelectionRelatedHighlightColorPref(element_292596.dataset.highlightColor);
    });
  });
}
function initAlignFeature() {
  const elementById = document.getElementById("btnAlignTriggerHold");
  const elementById2 = document.getElementById("btnAlignTriggerClick");
  const elementById3 = document.getElementById("btnAlignTriggerOff");
  const elementById4 = document.getElementById("alignDistributeGapSlider");
  const elementById5 = document.getElementById("alignDistributeGapValue");
  const elementById6 = document.getElementById("alignShortcutLabelMain");
  const elementById7 = document.getElementById("alignShortcutLabelHold");
  const elementById8 = document.getElementById("alignShortcutLabelClick");
  if (!elementById || !elementById2 || !elementById3 || !elementById4 || !elementById5) {
    return;
  }
  const _0x49fcd9 = _0x23302a => {
    const _0x2fdb73 = String(_0x23302a || "").trim();
    if (_0x2fdb73 === "hold" || _0x2fdb73 === "click" || _0x2fdb73 === "off") {
      return _0x2fdb73;
    } else {
      return "click";
    }
  };
  const _0x34e388 = () => {
    try {
      const _0x2ce45d = getShortcuts?.() || {};
      const _0x4c948e = _0x2ce45d?.["align-feature"]?.keys;
      if (Array.isArray(_0x4c948e) && _0x4c948e.length > 0) {
        return _0x4c948e.join("+");
      }
    } catch {}
    return "Tab";
  };
  const _0x5557ed = () => {
    const _0xd3b19 = _0x34e388();
    if (elementById6) {
      elementById6.textContent = _0xd3b19;
    }
    if (elementById7) {
      elementById7.textContent = _0xd3b19;
    }
    if (elementById8) {
      elementById8.textContent = _0xd3b19;
    }
  };
  const _0x2098fe = _0x20a393 => {
    const _0x1ece53 = _0x49fcd9(_0x20a393);
    AppStoreDefault.setAlignFeatureTriggerMode(_0x1ece53);
    const _0x7fcd0a = _0x1ece53 !== "off";
    elementById.classList.toggle("active", _0x1ece53 === "hold");
    elementById2.classList.toggle("active", _0x1ece53 === "click");
    elementById3.classList.toggle("active", _0x1ece53 === "off");
    elementById.setAttribute?.("aria-pressed", String(_0x1ece53 === "hold"));
    elementById2.setAttribute?.("aria-pressed", String(_0x1ece53 === "click"));
    elementById3.setAttribute?.("aria-pressed", String(_0x1ece53 === "off"));
    window.dispatchEvent(new CustomEvent("v2-align-feature-changed", {
      detail: {
        enabled: _0x7fcd0a,
        mode: _0x1ece53
      }
    }));
  };
  const _0x376d03 = _0x39c871 => {
    const _0x15f0e4 = Number(_0x39c871);
    const _0xdc62ad = Number.isFinite(_0x15f0e4) ? Math.max(0, Math.min(200, Math.round(_0x15f0e4 / 5) * 5)) : 40;
    elementById4.value = String(_0xdc62ad);
    elementById5.textContent = String(_0xdc62ad);
    AppStoreDefault.setAlignDistributeGap(_0xdc62ad);
  };
  const ui = AppStoreDefault.getState()?.ui || {};
  const _0x3fe4d0 = _0x49fcd9(ui.alignFeatureTriggerMode);
  const _0x4821cd = Number.isFinite(Number(ui.alignDistributeGap)) ? Number(ui.alignDistributeGap) : 40;
  _0x2098fe(_0x3fe4d0);
  _0x376d03(_0x4821cd);
  _0x5557ed();
  elementById.addEventListener("click", () => _0x2098fe("hold"));
  elementById2.addEventListener("click", () => _0x2098fe("click"));
  elementById3.addEventListener("click", () => _0x2098fe("off"));
  elementById4.addEventListener("input", _0x92b1d4 => _0x376d03(_0x92b1d4.target?.value));
  window.addEventListener("shortcuts-updated", _0x5557ed);
}
function initConnectionLines() {
  const elementById = document.getElementById("btnConnectionLinesOn");
  const elementById2 = document.getElementById("btnConnectionLinesOff");
  const elementById3 = document.getElementById("connectionLinesShortcutLabel");
  if (!elementById || !elementById2) {
    return;
  }
  const _0x5ee1f3 = _0x32e930 => {
    const _0x25539d = _0x32e930 !== false;
    elementById.classList.toggle("active", _0x25539d);
    elementById2.classList.toggle("active", !_0x25539d);
    elementById.setAttribute?.("aria-pressed", String(_0x25539d));
    elementById2.setAttribute?.("aria-pressed", String(!_0x25539d));
  };
  const _0xaa6bb1 = _0x1487b1 => {
    const _0x565132 = _0x1487b1 !== false;
    AppStoreDefault.setConnectionLinesVisible(_0x565132);
    _0x5ee1f3(_0x565132);
    window.dispatchEvent(new CustomEvent("v2-connection-lines-visibility-changed", {
      detail: {
        visible: _0x565132
      }
    }));
  };
  const _0x35f7de = () => {
    if (!elementById3) {
      return;
    }
    elementById3.textContent = getShortcutLabelByAction("toggle-connection-lines", "B");
  };
  _0xaa6bb1(AppStoreDefault.getState()?.ui?.connectionLinesVisible !== false);
  _0x35f7de();
  elementById.addEventListener("click", () => _0xaa6bb1(true));
  elementById2.addEventListener("click", () => _0xaa6bb1(false));
  window.addEventListener("shortcuts-updated", _0x35f7de);
  window.addEventListener("v2-connection-lines-visibility-changed", _0x1631ba => {
    _0x5ee1f3(_0x1631ba?.detail?.visible !== false);
  });
}
function initConnectionLineStyle() {
  const _0x841474 = Array.from(document.querySelectorAll("[data-connection-line-style]"));
  if (_0x841474.length === 0) {
    return;
  }
  const _0x993827 = _0x4db4ec => {
    const connectionLineStyle = normalizeConnectionLineStyle(_0x4db4ec);
    AppStoreDefault.setConnectionLineStyle(connectionLineStyle);
    _0x841474.forEach(element_37e91a => {
      const _0x27fc3d = element_37e91a.dataset.connectionLineStyle === connectionLineStyle;
      element_37e91a.classList.toggle("active", _0x27fc3d);
      element_37e91a.setAttribute("aria-pressed", _0x27fc3d ? "true" : "false");
    });
  };
  _0x993827(AppStoreDefault.getState()?.ui?.connectionLineStyle);
  _0x841474.forEach(element_260ccd => {
    element_260ccd.addEventListener("click", () => {
      _0x993827(element_260ccd.dataset.connectionLineStyle);
    });
  });
}
function ensureSnapGuideOverlay() {
  const _0x1f0cff = document.querySelector(".v2-canvas-stage");
  const body = _0x1f0cff || document.body;
  let elementById = document.getElementById("v2-snap-guide-overlay");
  if (!elementById) {
    elementById = document.createElement("div");
    elementById.id = "v2-snap-guide-overlay";
    elementById.className = "v2-snap-guide-overlay";
  }
  if (elementById.parentElement !== body) {
    body.appendChild(elementById);
  }
  window._showSnapGuideLines = _0xa45654 => {
    if (!elementById) {
      return;
    }
    elementById.replaceChildren();
    if (!Array.isArray(_0xa45654) || _0xa45654.length === 0) {
      return;
    }
    const documentFragment = document.createDocumentFragment();
    _0xa45654.forEach(_0x3a00eb => {
      if (!_0x3a00eb || _0x3a00eb.type !== "v" && _0x3a00eb.type !== "h") {
        return;
      }
      const element = document.createElement("div");
      element.className = _0x3a00eb.type === "v" ? "v2-snap-guide-line is-vertical" : "v2-snap-guide-line is-horizontal";
      if (_0x3a00eb.type === "v") {
        const _0xc2b143 = Number.isFinite(_0x3a00eb.start) ? _0x3a00eb.start : 0;
        const _0x27d60b = Number.isFinite(_0x3a00eb.end) ? _0x3a00eb.end : _0xc2b143;
        const _0x4d0747 = Math.min(_0xc2b143, _0x27d60b);
        const _0xb5e0df = Math.max(1, Math.abs(_0x27d60b - _0xc2b143));
        element.style.left = (Number(_0x3a00eb.pos) || 0) + "px";
        element.style.top = _0x4d0747 + "px";
        element.style.height = _0xb5e0df + "px";
      } else {
        const _0x3dda53 = Number.isFinite(_0x3a00eb.start) ? _0x3a00eb.start : 0;
        const _0x24ea31 = Number.isFinite(_0x3a00eb.end) ? _0x3a00eb.end : _0x3dda53;
        const _0x36138d = Math.min(_0x3dda53, _0x24ea31);
        const _0x3fd8f3 = Math.max(1, Math.abs(_0x24ea31 - _0x3dda53));
        element.style.top = (Number(_0x3a00eb.pos) || 0) + "px";
        element.style.left = _0x36138d + "px";
        element.style.width = _0x3fd8f3 + "px";
      }
      documentFragment.appendChild(element);
    });
    elementById.appendChild(documentFragment);
  };
  window._clearSnapGuideLines = () => {
    elementById?.replaceChildren();
  };
}
function initSnapGuides() {
  const elementById = document.getElementById("btnSnapGuidesOn");
  const elementById2 = document.getElementById("btnSnapGuidesOff");
  const elementById3 = document.getElementById("snapGuidesShortcutLabel");
  if (!elementById || !elementById2) {
    return;
  }
  ensureSnapGuideOverlay();
  const _0x3f0400 = () => {
    const item = localStorage.getItem("v2-snap-guides");
    if (item == null) {
      return true;
    }
    return item === "1" || item === "true";
  };
  const _0x493414 = _0x4cde37 => {
    const _0x50c2e5 = _0x4cde37 !== false;
    elementById.classList.toggle("active", _0x50c2e5);
    elementById2.classList.toggle("active", !_0x50c2e5);
    elementById.setAttribute?.("aria-pressed", String(_0x50c2e5));
    elementById2.setAttribute?.("aria-pressed", String(!_0x50c2e5));
  };
  const _0x3e56ee = _0x4a7fb3 => {
    const _0x3ed9d5 = _0x4a7fb3 !== false;
    AppStoreDefault.setSnapGuidesEnabled(_0x3ed9d5);
    window.v2SnapGuides = _0x3ed9d5;
    _0x493414(_0x3ed9d5);
    if (!_0x3ed9d5) {
      window._clearSnapGuideLines?.();
    }
    window.dispatchEvent(new CustomEvent("v2-snap-guides-changed", {
      detail: {
        enabled: _0x3ed9d5
      }
    }));
  };
  const _0x251c5f = () => {
    if (!elementById3) {
      return;
    }
    elementById3.textContent = getShortcutLabelByAction("snap-guides", "；");
  };
  const snapGuidesEnabled = AppStoreDefault.getState()?.ui?.snapGuidesEnabled;
  const _0x108e4b = typeof snapGuidesEnabled === "boolean" ? snapGuidesEnabled : _0x3f0400();
  _0x3e56ee(_0x108e4b);
  _0x251c5f();
  elementById.addEventListener("click", () => _0x3e56ee(true));
  elementById2.addEventListener("click", () => _0x3e56ee(false));
  window.addEventListener("shortcuts-updated", _0x251c5f);
  window.addEventListener("v2-snap-guides-changed", _0x254d40 => {
    _0x493414(_0x254d40?.detail?.enabled !== false);
  });
}
function initSnapGrid() {
  const elementById = document.getElementById("btnSnapGridOn");
  const elementById2 = document.getElementById("btnSnapGridOff");
  const elementById3 = document.getElementById("snapGridShortcutLabel");
  if (!elementById || !elementById2) {
    return;
  }
  const _0x11032d = () => {
    if (!elementById3) {
      return;
    }
    elementById3.textContent = getShortcutLabelByAction("snap-grid", "L");
  };
  const snapGridEnabled = readSnapGridEnabled();
  applySnapGridEnabled(snapGridEnabled, {
    emitEvent: false
  });
  _0x11032d();
  elementById.addEventListener("click", () => applySnapGridEnabled(true));
  elementById2.addEventListener("click", () => applySnapGridEnabled(false));
  window.addEventListener("shortcuts-updated", _0x11032d);
  subscribeSnapGridChanges(_0x124eca => {
    elementById.classList.toggle("active", _0x124eca === true);
    elementById2.classList.toggle("active", _0x124eca !== true);
    elementById.setAttribute?.("aria-pressed", String(_0x124eca === true));
    elementById2.setAttribute?.("aria-pressed", String(_0x124eca !== true));
  });
}
export function initCanvasAlignmentSettings() {
  initSelectionRelatedHighlight();
  initConnectionLines();
  initConnectionLineStyle();
  initSnapGuides();
  initSnapGrid();
  initAlignFeature();
}
