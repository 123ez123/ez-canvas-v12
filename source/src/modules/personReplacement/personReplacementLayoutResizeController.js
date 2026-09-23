import { normalizePersonReplacementAssetDetailSplitRatio, normalizePersonReplacementCompositeSidebarWidth, normalizePersonReplacementLayout } from "./personReplacementProjectSession.js";
function normalizeText(_0x182798) {
  return String(_0x182798 ?? "").trim();
}
export function renderPersonReplacementLayoutSplitter(_0x25490c, _0x32c2d6, _0x1f3f59 = {}) {
  const _0x5e2f2b = _0x25490c === "asset-detail";
  const _0x27d40f = _0x25490c === "center" || _0x5e2f2b;
  const _0x7b43ac = _0x5e2f2b ? normalizePersonReplacementAssetDetailSplitRatio(_0x32c2d6.assetDetailSplitRatio) : _0x25490c === "center" ? _0x32c2d6.centerTop : _0x32c2d6[_0x25490c];
  const _0x4c80a0 = _0x5e2f2b ? 32 : _0x25490c === "center" ? 38 : _0x25490c === "left" ? 18 : 24;
  const _0x51d385 = _0x5e2f2b ? 68 : _0x25490c === "center" ? 82 : _0x25490c === "left" ? 38 : 42;
  const label = _0x1f3f59.label || (_0x5e2f2b ? "调整形象预览与提示词区域高度" : _0x25490c === "center" ? "调整中间上下区域高度" : _0x25490c === "left" ? "调整左侧素材栏宽度" : "调整右侧生成栏宽度");
  const _0x29a2b5 = _0x5e2f2b ? " data-person-replacement-asset-detail-splitter" : "";
  return "<div class=\"person-replacement-layout-splitter panel-resize-handle panel-resize-handle--transient " + (_0x27d40f ? "panel-resize-handle--horizontal is-horizontal" : "is-vertical") + " is-" + _0x25490c + "\" data-person-replacement-layout-splitter=\"" + _0x25490c + "\"" + _0x29a2b5 + " role=\"separator\" aria-orientation=\"" + (_0x27d40f ? "horizontal" : "vertical") + "\" aria-label=\"" + label + "\" aria-valuemin=\"" + _0x4c80a0 + "\" aria-valuemax=\"" + _0x51d385 + "\" aria-valuenow=\"" + Math.round(_0x7b43ac) + "\" tabindex=\"0\"></div>";
}
export function applyPersonReplacementCompositeSidebarWidthToLayout(_0x4b10ac, _0x19e005, _0x32f336) {
  const personReplacementCompositeSidebarWidth = normalizePersonReplacementCompositeSidebarWidth(_0x32f336);
  _0x4b10ac?.style?.setProperty?.("--person-replacement-composite-sidebar-width", personReplacementCompositeSidebarWidth + "px");
  _0x19e005?.setAttribute?.("aria-valuenow", String(Math.round(personReplacementCompositeSidebarWidth)));
  return personReplacementCompositeSidebarWidth;
}
export function createPersonReplacementLayoutResizeController({
  documentObject = globalThis.document,
  windowObject = globalThis.window || globalThis,
  getProject: _0x4f87aa,
  commitLayoutChange: _0x2f59c8
} = {}) {
  if (typeof _0x4f87aa !== "function" || typeof _0x2f59c8 !== "function") {
    throw new TypeError("Person replacement layout resize requires project and commit adapters.");
  }
  let _0xb7beb2 = null;
  const _0x4863e6 = () => {
    _0xb7beb2?.();
    _0xb7beb2 = null;
  };
  const _0x5613ee = (event_82760b, element_204c95) => {
    if (!event_82760b || !element_204c95) {
      return false;
    }
    if (event_82760b.isPrimary === false || Number.isFinite(event_82760b.button) && event_82760b.button !== 0) {
      return false;
    }
    const text = normalizeText(element_204c95.dataset?.personReplacementLayoutSplitter);
    if (!["left", "center", "right", "asset-detail"].includes(text)) {
      return false;
    }
    const _0xb3a36e = text === "asset-detail";
    const _0x4b04c5 = text === "center";
    const _0xed5bd3 = _0x4b04c5 || _0xb3a36e;
    const _0x402091 = _0xb3a36e ? element_204c95.closest?.("[data-person-replacement-asset-detail-layout]") : _0x4b04c5 ? element_204c95.closest?.(".person-replacement-middle-layout") || element_204c95.closest?.(".person-replacement-generation-panel") : element_204c95.closest?.("[data-person-replacement-layout]");
    const _0x10ef26 = element_204c95.closest?.("[data-person-replacement-layout]");
    const _0x57d5a0 = _0x402091?.getBoundingClientRect?.();
    const _0x31fd3d = _0xed5bd3 ? Number(_0x57d5a0?.height) : Number(_0x57d5a0?.width);
    if (!(_0x31fd3d > 0)) {
      return false;
    }
    event_82760b.preventDefault?.();
    event_82760b.stopPropagation?.();
    _0x4863e6();
    const pointerId = event_82760b.pointerId;
    try {
      element_204c95.setPointerCapture?.(pointerId);
    } catch {}
    element_204c95.classList?.add?.("is-active");
    documentObject?.body?.classList?.add?.("person-replacement-layout-resizing");
    const _0x293df7 = event_4eaed2 => !Number.isFinite(Number(pointerId)) || !Number.isFinite(Number(event_4eaed2?.pointerId)) || Number(event_4eaed2.pointerId) === Number(pointerId);
    let _0x2560ab = null;
    let _0x481fd6 = 0;
    const _0x51a512 = event => {
      if (!event) {
        return;
      }
      const _0x13cafd = _0xed5bd3 ? event.clientY : event.clientX;
      const _0x49a344 = _0xed5bd3 ? _0x57d5a0.top : _0x57d5a0.left;
      const _0x2a6324 = (Number(_0x13cafd) - Number(_0x49a344 || 0)) / _0x31fd3d * 100;
      const _0x25afc9 = Math.round((text === "right" ? 100 - _0x2a6324 : _0x2a6324) * 100) / 100;
      const _0x2a6783 = _0x4f87aa();
      if (_0xb3a36e) {
        const personReplacementAssetDetailSplitRatio = normalizePersonReplacementAssetDetailSplitRatio(_0x25afc9);
        _0x2a6783.workspace.assetDetailSplitRatio = personReplacementAssetDetailSplitRatio;
        _0x402091.style?.setProperty?.("--person-replacement-asset-detail-top", personReplacementAssetDetailSplitRatio + "%");
        element_204c95.setAttribute?.("aria-valuenow", String(Math.round(personReplacementAssetDetailSplitRatio)));
        return;
      }
      const replacementLayout = _0x2a6783.workspace.replacementLayout;
      const personReplacementLayout = normalizePersonReplacementLayout({
        ...replacementLayout,
        ...(text === "center" ? {
          centerTop: _0x25afc9
        } : {
          [text]: _0x25afc9
        })
      });
      _0x2a6783.workspace.replacementLayout = personReplacementLayout;
      if (text === "center") {
        _0x10ef26?.style?.setProperty?.("--person-replacement-center-top", personReplacementLayout.centerTop + "%");
      } else {
        _0x402091.style?.setProperty?.("--person-replacement-" + text + "-width", personReplacementLayout[text] + "%");
      }
      element_204c95.setAttribute?.("aria-valuenow", String(Math.round(personReplacementLayout[text === "center" ? "centerTop" : text])));
    };
    const _0x55f161 = () => {
      _0x481fd6 = 0;
      const _0x58f19c = _0x2560ab;
      _0x2560ab = null;
      _0x51a512(_0x58f19c);
    };
    const _0xed58ab = event => {
      if (!_0x293df7(event)) {
        return;
      }
      _0x2560ab = {
        clientX: event?.clientX,
        clientY: event?.clientY
      };
      if (_0x481fd6) {
        return;
      }
      const requestAnimationFrame = windowObject?.requestAnimationFrame;
      if (typeof requestAnimationFrame === "function") {
        _0x481fd6 = requestAnimationFrame.call(windowObject, _0x55f161);
        return;
      }
      _0x55f161();
    };
    const _0x589054 = event => {
      if (!_0x293df7(event)) {
        return;
      }
      const _0x18dff9 = _0xed5bd3 ? Number(event?.clientY) : Number(event?.clientX);
      if (Number.isFinite(_0x18dff9)) {
        _0x2560ab = {
          clientX: event?.clientX,
          clientY: event?.clientY
        };
      }
      if (_0x481fd6 && typeof windowObject?.cancelAnimationFrame === "function") {
        windowObject.cancelAnimationFrame(_0x481fd6);
      }
      _0x55f161();
      _0x4863e6();
      _0x2f59c8(text);
    };
    const _0x13a338 = () => {
      if (_0x481fd6 && typeof windowObject?.cancelAnimationFrame === "function") {
        windowObject.cancelAnimationFrame(_0x481fd6);
      }
      _0x481fd6 = 0;
      _0x2560ab = null;
      element_204c95.classList?.remove?.("is-active");
      documentObject?.body?.classList?.remove?.("person-replacement-layout-resizing");
      try {
        element_204c95.releasePointerCapture?.(pointerId);
      } catch {}
      windowObject?.removeEventListener?.("pointermove", _0xed58ab, true);
      windowObject?.removeEventListener?.("pointerup", _0x589054, true);
      windowObject?.removeEventListener?.("pointercancel", _0x589054, true);
      if (_0xb7beb2 === _0x13a338) {
        _0xb7beb2 = null;
      }
    };
    _0xb7beb2 = _0x13a338;
    windowObject?.addEventListener?.("pointermove", _0xed58ab, true);
    windowObject?.addEventListener?.("pointerup", _0x589054, true);
    windowObject?.addEventListener?.("pointercancel", _0x589054, true);
    _0xed58ab(event_82760b);
    return true;
  };
  return Object.freeze({
    begin: _0x5613ee,
    destroy: _0x4863e6,
    stop: _0x4863e6
  });
}
