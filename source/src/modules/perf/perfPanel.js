import { getPerfProbeSnapshot, isPerfProbeEnabled, resetPerfProbeData, setPerfProbeEnabled } from "./perfProbe.js";
const PERF_PANEL_ID = "perfProbePanel";
const REFRESH_INTERVAL_MS = 500;
function getDefaultDocument() {
  if (typeof document === "undefined") {
    return null;
  }
  return document;
}
function getDefaultWindow() {
  if (typeof window === "undefined") {
    return null;
  }
  return window;
}
function toFiniteNumber(_0x156e53, _0x18b682 = null) {
  const _0x201053 = Number(_0x156e53);
  if (Number.isFinite(_0x201053)) {
    return _0x201053;
  } else {
    return _0x18b682;
  }
}
function asArray(_0x3dd3fb) {
  if (Array.isArray(_0x3dd3fb)) {
    return _0x3dd3fb;
  } else {
    return [];
  }
}
function latestSample(_0x55cbe9) {
  const _0x4d4a4a = asArray(_0x55cbe9);
  if (_0x4d4a4a.length > 0) {
    return _0x4d4a4a[_0x4d4a4a.length - 1];
  } else {
    return null;
  }
}
function averageField(_0x516a16, _0x5d412d) {
  const _0x36905e = asArray(_0x516a16).map(_0x1c3276 => toFiniteNumber(_0x1c3276?.[_0x5d412d])).filter(_0x19086b => _0x19086b !== null && _0x19086b >= 0);
  if (_0x36905e.length === 0) {
    return null;
  }
  return _0x36905e.reduce((_0x129b2c, _0x3a2a12) => _0x129b2c + _0x3a2a12, 0) / _0x36905e.length;
}
function formatMs(_0x293f86) {
  const _0x35ad44 = toFiniteNumber(_0x293f86);
  if (_0x35ad44 === null) {
    return "-";
  }
  if (_0x35ad44 === 0) {
    return "0 ms";
  }
  return _0x35ad44.toFixed(_0x35ad44 >= 10 ? 1 : 2) + " ms";
}
function formatFps(_0xcc15bb) {
  const _0x4e99a3 = toFiniteNumber(_0xcc15bb);
  if (_0x4e99a3 === null) {
    return "-";
  }
  return _0x4e99a3.toFixed(_0x4e99a3 >= 100 ? 0 : 1) + " fps";
}
function formatCount(_0x447cd6) {
  const _0x6bef9a = toFiniteNumber(_0x447cd6);
  if (_0x6bef9a === null) {
    return "-";
  }
  return String(Math.round(_0x6bef9a));
}
function formatDurationWithAverage(_0x5eb8a8, _0x1ce280) {
  if (!_0x1ce280) {
    return "-";
  }
  const _0x42773a = averageField(_0x5eb8a8, "durationMs");
  return formatMs(_0x1ce280.durationMs) + " / avg " + formatMs(_0x42773a);
}
function formatFpsSession(_0x5d0900) {
  if (!_0x5d0900) {
    return "-";
  }
  return formatFps(_0x5d0900.avgFps) + " / " + formatCount(_0x5d0900.frameCount) + " frames";
}
export function formatPerfPanelRows(_0x26b921 = {}) {
  const _0x5bd97f = asArray(_0x26b921.renderFrameSamples);
  const _0x4d5997 = asArray(_0x26b921.edgeRedrawSamples);
  const _0x25535b = asArray(_0x26b921.canvasPanSamples);
  const _0x57e1d9 = asArray(_0x26b921.minimapUpdateSamples);
  const _0x25f0c2 = asArray(_0x26b921.virtualizationSamples);
  const _0x9226cc = latestSample(_0x5bd97f);
  const _0x6d518d = latestSample(_0x4d5997);
  const _0x479e6a = latestSample(_0x25535b);
  const _0x223b6c = latestSample(_0x57e1d9);
  const _0x51e05a = latestSample(_0x25f0c2);
  const _0x13a513 = latestSample(_0x26b921.panFpsSessions);
  const _0x488709 = latestSample(_0x26b921.zoomFpsSessions);
  const _0x134b68 = latestSample(_0x26b921.dragFpsSessions);
  const _0x54aab5 = latestSample(_0x26b921.resizeFpsSessions);
  const _0x32f19d = _0x9226cc || _0x479e6a || {};
  const staticMediaResourceSummary = _0x26b921.staticMediaResourceSummary || {};
  const mediaSchedulerStats = _0x26b921.mediaSchedulerStats || {};
  return [{
    label: "Probe",
    value: _0x26b921.enabled === true ? "on" : "off"
  }, {
    label: "Render",
    value: formatDurationWithAverage(_0x5bd97f, _0x9226cc)
  }, {
    label: "Startup",
    value: "visual " + formatMs(_0x26b921.firstVisualMs) + " / interactive " + formatMs(_0x26b921.firstInteractiveMs) + " / max long " + formatMs(_0x26b921.maxLongTaskMs)
  }, {
    label: "Nodes",
    value: formatCount(_0x32f19d.mountedNodeCount) + " mounted / " + formatCount(_0x32f19d.nodeCount) + " total"
  }, {
    label: "Edges",
    value: _0x6d518d ? formatDurationWithAverage(_0x4d5997, _0x6d518d) + " / " + formatCount(_0x6d518d.visibleEdgeCount) + " visible" : "-"
  }, {
    label: "Pan",
    value: _0x479e6a ? formatDurationWithAverage(_0x25535b, _0x479e6a) + " / " + formatCount(_0x479e6a.moveCount) + " moves" : "-"
  }, {
    label: "Pan FPS",
    value: formatFpsSession(_0x13a513)
  }, {
    label: "Zoom FPS",
    value: formatFpsSession(_0x488709)
  }, {
    label: "Drag FPS",
    value: formatFpsSession(_0x134b68 || _0x54aab5)
  }, {
    label: "Minimap",
    value: _0x223b6c ? formatDurationWithAverage(_0x57e1d9, _0x223b6c) + " / " + formatCount(_0x223b6c.dotCount) + " dots" : "-"
  }, {
    label: "Virtualize",
    value: _0x51e05a ? (_0x51e05a.spatialIndex ? "index" : "scan") + " / " + formatCount(_0x51e05a.mountCandidateCount) + " mount / " + formatCount(_0x51e05a.parkCandidateCount) + " park" : "-"
  }, {
    label: "Preview",
    value: formatCount(_0x9226cc?.fastPreviewCount) + " fast / " + formatCount(_0x9226cc?.visibleFastPreviewCount) + " visible / " + formatCount(_0x9226cc?.previewWithMediaCount) + " media / " + formatCount(_0x9226cc?.deferredMountedWithPreviewCount) + " deferred"
  }, {
    label: "Media Queue",
    value: formatCount(mediaSchedulerStats.imagePreloadActive) + " active / " + formatCount(mediaSchedulerStats.imagePreloadQueued) + " queued / " + formatCount(mediaSchedulerStats.imagePreloadDeduped) + " dedupe / " + formatCount(mediaSchedulerStats.imagePreloadPromoted) + " promote / " + formatCount(mediaSchedulerStats.imagePreloadCanceled) + " cancel / " + (mediaSchedulerStats.imagePreloadPaused === true ? "paused" : "live")
  }, {
    label: "Media",
    value: formatCount(staticMediaResourceSummary.staticMediaCount) + " static / " + formatCount(staticMediaResourceSummary.derivedMediaCount) + " thumbs / " + formatCount(staticMediaResourceSummary.cacheHitLikeCount) + " cached / " + formatCount(staticMediaResourceSummary.imageRequestCount) + " img req / " + formatCount(staticMediaResourceSummary.mp4RequestCount) + " mp4 / " + formatCount(staticMediaResourceSummary.videoElementCount) + " video els"
  }];
}
function createTextElement(_0x32ba50, _0x5dbc82, _0x3806f3, _0x4b2b61) {
  const element = _0x32ba50.createElement(_0x5dbc82);
  element.className = _0x3806f3;
  element.textContent = _0x4b2b61;
  return element;
}
function createPanelButton(_0x3bc06a, _0x3794c3, _0x7660b5, _0x5d55d3) {
  const element = _0x3bc06a.createElement("button");
  element.type = "button";
  element.className = _0x3794c3;
  element.title = _0x5d55d3;
  element.setAttribute("aria-label", _0x5d55d3);
  element.textContent = _0x7660b5;
  return element;
}
function createPerfPanel(_0x2bd4d6) {
  const element = _0x2bd4d6.createElement("section");
  element.id = PERF_PANEL_ID;
  element.className = "perf-panel";
  element.hidden = true;
  element.setAttribute("aria-label", "Performance panel");
  element.setAttribute("aria-live", "polite");
  const element2 = _0x2bd4d6.createElement("div");
  element2.className = "perf-panel-head";
  const textElement = createTextElement(_0x2bd4d6, "div", "perf-panel-title", "Perf");
  const element3 = _0x2bd4d6.createElement("div");
  element3.className = "perf-panel-actions";
  const panelButton = createPanelButton(_0x2bd4d6, "perf-panel-action", "Reset", "Reset performance samples");
  const panelButton2 = createPanelButton(_0x2bd4d6, "perf-panel-action perf-panel-action-close", "Close", "Close performance panel");
  element3.appendChild(panelButton);
  element3.appendChild(panelButton2);
  element2.appendChild(textElement);
  element2.appendChild(element3);
  const element4 = _0x2bd4d6.createElement("div");
  element4.className = "perf-panel-grid";
  element.appendChild(element2);
  element.appendChild(element4);
  element.__perfPanelParts = {
    grid: element4,
    resetBtn: panelButton,
    closeBtn: panelButton2,
    rows: []
  };
  _0x2bd4d6.body?.appendChild(element);
  return element;
}
function ensurePerfPanel(_0x15b57d) {
  const elementById = _0x15b57d.getElementById(PERF_PANEL_ID);
  if (elementById?.__perfPanelParts) {
    return elementById;
  }
  elementById?.remove();
  return createPerfPanel(_0x15b57d);
}
function renderPerfPanel(_0x11f751, _0x123277) {
  const __perfPanelParts = _0x11f751.__perfPanelParts;
  if (!__perfPanelParts?.grid) {
    return;
  }
  const ownerDocument = _0x11f751.ownerDocument;
  while (__perfPanelParts.rows.length < _0x123277.length) {
    const element = ownerDocument.createElement("div");
    element.className = "perf-panel-row";
    const textElement = createTextElement(ownerDocument, "span", "perf-panel-row-label", "");
    const textElement2 = createTextElement(ownerDocument, "span", "perf-panel-row-value", "");
    element.appendChild(textElement);
    element.appendChild(textElement2);
    __perfPanelParts.grid.appendChild(element);
    __perfPanelParts.rows.push({
      row: element,
      label: textElement,
      value: textElement2
    });
  }
  while (__perfPanelParts.rows.length > _0x123277.length) {
    const _0x489f63 = __perfPanelParts.rows.pop();
    _0x489f63?.row?.remove();
  }
  _0x123277.forEach((_0x90aac4, _0x3646f5) => {
    const _0x5efb1a = __perfPanelParts.rows[_0x3646f5];
    _0x5efb1a.label.textContent = _0x90aac4.label;
    _0x5efb1a.value.textContent = _0x90aac4.value;
  });
}
export function initPerfPanelDevEntry({
  button: element_52ea2f,
  documentRef = getDefaultDocument(),
  windowRef = getDefaultWindow()
} = {}) {
  if (!element_52ea2f || !documentRef || !windowRef) {
    return null;
  }
  let _0x19cc0b = false;
  let _0x503412 = null;
  let _0x2f3d5c = false;
  let _0xc594a6 = false;
  const perfPanel = ensurePerfPanel(documentRef);
  const __perfPanelParts = perfPanel.__perfPanelParts;
  function _0x3fb7ff() {
    return windowRef.DEV_MODE === true || documentRef.body?.classList?.contains("dev-mode") === true;
  }
  function _0x37613e(_0x9d3dde) {
    element_52ea2f.classList.toggle("is-active", _0x9d3dde === true);
    element_52ea2f.setAttribute("aria-pressed", _0x9d3dde === true ? "true" : "false");
    element_52ea2f.title = _0x9d3dde === true ? "Close performance panel" : "Open performance panel";
    element_52ea2f.setAttribute("aria-label", element_52ea2f.title);
  }
  function _0x59f781() {
    if (!_0x19cc0b) {
      return;
    }
    renderPerfPanel(perfPanel, formatPerfPanelRows(getPerfProbeSnapshot()));
  }
  function _0x5b6c96() {
    if (_0x503412 !== null) {
      return;
    }
    const _0x4064a4 = windowRef.setInterval?.bind(windowRef) || setInterval;
    _0x503412 = _0x4064a4(_0x59f781, REFRESH_INTERVAL_MS);
  }
  function _0x145ab5() {
    if (_0x503412 === null) {
      return;
    }
    const _0xbe573a = windowRef.clearInterval?.bind(windowRef) || clearInterval;
    _0xbe573a(_0x503412);
    _0x503412 = null;
  }
  function _0x1b610e(_0x337fa6) {
    const _0x26c5db = _0x337fa6 === true && _0x3fb7ff();
    if (_0x26c5db === _0x19cc0b) {
      if (_0x19cc0b) {
        _0x59f781();
      }
      return _0x19cc0b;
    }
    _0x19cc0b = _0x26c5db;
    perfPanel.hidden = !_0x19cc0b;
    _0x37613e(_0x19cc0b);
    if (_0x19cc0b) {
      _0x2f3d5c = isPerfProbeEnabled();
      _0xc594a6 = true;
      setPerfProbeEnabled(true);
      _0x59f781();
      _0x5b6c96();
    } else {
      _0x145ab5();
      if (_0xc594a6) {
        setPerfProbeEnabled(_0x2f3d5c);
        _0xc594a6 = false;
        _0x2f3d5c = false;
      }
    }
    return _0x19cc0b;
  }
  function _0x43cba6(_0x22b4a8) {
    _0x22b4a8?.preventDefault?.();
    _0x1b610e(!_0x19cc0b);
  }
  function _0x2ed6ae() {
    resetPerfProbeData();
    _0x59f781();
  }
  function _0x1f8fe0() {
    _0x1b610e(false);
  }
  function _0x33da84(_0x25c91a) {
    const _0x4d4eb3 = Boolean(_0x25c91a?.detail?.enabled ?? windowRef.DEV_MODE);
    if (!_0x4d4eb3) {
      _0x1b610e(false);
    }
  }
  element_52ea2f.addEventListener("click", _0x43cba6);
  __perfPanelParts?.resetBtn?.addEventListener("click", _0x2ed6ae);
  __perfPanelParts?.closeBtn?.addEventListener("click", _0x1f8fe0);
  windowRef.addEventListener?.("dev-mode-changed", _0x33da84);
  _0x37613e(false);
  return {
    isVisible() {
      return _0x19cc0b;
    },
    refresh: _0x59f781,
    setVisible: _0x1b610e,
    destroy() {
      _0x1b610e(false);
      element_52ea2f.removeEventListener("click", _0x43cba6);
      __perfPanelParts?.resetBtn?.removeEventListener("click", _0x2ed6ae);
      __perfPanelParts?.closeBtn?.removeEventListener("click", _0x1f8fe0);
      windowRef.removeEventListener?.("dev-mode-changed", _0x33da84);
      perfPanel.remove();
    }
  };
}
