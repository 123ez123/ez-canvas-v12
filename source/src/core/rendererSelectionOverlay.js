import { isNodeType } from "../modules/registry.js";
import { getMediaComposeButtonLabel, getSelectedMediaComposeKind } from "../modules/mediaComposeSelection.js";
import { hasBatchExportableSelection, isNodeBatchExportPending, subscribeNodeBatchExportPending } from "../modules/nodeBatchExport.js";
import { hasMaterialComparisonPair } from "../modules/materialComparisonEntries.js";
import { getSelectedSyncPlayableVideoCount, getSyncVideoPlaybackState, subscribeSyncVideoPlaybackState } from "../modules/videoSyncPlayback.js";
import { t } from "../i18n/index.js";
import { computeSelectionBounds, getAlignableSelectionNodes } from "./math.js";
const SVG_NS = "http://www.w3.org/2000/svg";
function createSvg(_0x4eade3 = "2") {
  const elementNS = document.createElementNS(SVG_NS, "svg");
  elementNS.setAttribute("viewBox", "0 0 24 24");
  elementNS.setAttribute("fill", "none");
  elementNS.setAttribute("stroke", "currentColor");
  elementNS.setAttribute("stroke-width", _0x4eade3);
  elementNS.setAttribute("stroke-linecap", "round");
  elementNS.setAttribute("stroke-linejoin", "round");
  return elementNS;
}
function appendPath(element_521f30, _0x39c3bf) {
  const elementNS = document.createElementNS(SVG_NS, "path");
  elementNS.setAttribute("d", _0x39c3bf);
  element_521f30.appendChild(elementNS);
  return elementNS;
}
function createIconButton(_0x5b8e16, _0x579e33, _0x464069) {
  const element = document.createElement("button");
  element.type = "button";
  element.className = "v2-multi-select-btn";
  element.dataset.uiAction = _0x5b8e16;
  element.title = _0x579e33;
  element.setAttribute("aria-label", _0x579e33);
  element.replaceChildren(_0x464069);
  return element;
}
function syncVideoPlaybackButtonPresentation(element_1e9cdf, _0xf43611 = {}) {
  if (!element_1e9cdf) {
    return false;
  }
  const _0x3a5d33 = _0xf43611?.active === true;
  const _0x869051 = t(_0x3a5d33 ? "coreUi.renderer.multiSelect.syncVideoPause" : "coreUi.renderer.multiSelect.syncVideoPlayHint");
  const _0x33c7de = _0x3a5d33 ? "playing" : "idle";
  if (element_1e9cdf.dataset.syncPlaybackState === _0x33c7de && element_1e9cdf.getAttribute("aria-label") === _0x869051) {
    return _0x3a5d33;
  }
  element_1e9cdf.classList.toggle("is-playing", _0x3a5d33);
  element_1e9cdf.setAttribute("aria-pressed", _0x3a5d33 ? "true" : "false");
  element_1e9cdf.setAttribute("aria-label", _0x869051);
  if (element_1e9cdf.hasAttribute?.("title")) {
    element_1e9cdf.setAttribute("title", _0x869051);
  }
  element_1e9cdf.dataset.tooltip = _0x869051;
  element_1e9cdf.dataset.syncPlaybackState = _0x33c7de;
  const _0x19505e = element_1e9cdf.querySelector("[data-sync-video-icon=\"play\"]");
  const _0x2ac5cf = element_1e9cdf.querySelector("[data-sync-video-icon=\"pause\"]");
  if (_0x19505e?.style) {
    _0x19505e.style.display = _0x3a5d33 ? "none" : "";
  }
  if (_0x2ac5cf?.style) {
    _0x2ac5cf.style.display = _0x3a5d33 ? "" : "none";
  }
  return _0x3a5d33;
}
function createMultiSelectBoxEl() {
  const element = document.createElement("div");
  element.id = "v2-multi-select-box";
  element.className = "v2-multi-select-box";
  const element2 = document.createElement("div");
  element2.className = "v2-multi-select-tab";
  element2.dataset.uiStop = "1";
  const svg = createSvg("2.5");
  svg.dataset.syncVideoIcon = "play";
  const elementNS = document.createElementNS(SVG_NS, "polygon");
  elementNS.setAttribute("points", "5 3 19 12 5 21 5 3");
  svg.appendChild(elementNS);
  const iconButton = createIconButton("ms-sync-video-play", t("coreUi.renderer.multiSelect.syncVideoPlay"), svg);
  const svg2 = createSvg("2.5");
  svg2.dataset.syncVideoIcon = "pause";
  for (const _0x17cbba of [6, 14]) {
    const elementNS2 = document.createElementNS(SVG_NS, "rect");
    elementNS2.setAttribute("x", String(_0x17cbba));
    elementNS2.setAttribute("y", "4");
    elementNS2.setAttribute("width", "4");
    elementNS2.setAttribute("height", "16");
    elementNS2.setAttribute("rx", "1");
    svg2.appendChild(elementNS2);
  }
  svg2.style.display = "none";
  iconButton.appendChild(svg2);
  syncVideoPlaybackButtonPresentation(iconButton, {
    active: false
  });
  iconButton.style.display = "none";
  const svg3 = createSvg("2");
  ["M12 3l1.2 4.1L17 8.3l-3.8 1.2L12 13.5l-1.2-4-3.8-1.2 3.8-1.2L12 3z", "M18 14l.7 2.3L21 17l-2.3.7L18 20l-.7-2.3L15 17l2.3-.7L18 14z", "M6 13l.8 2.7L9.5 16.5l-2.7.8L6 20l-.8-2.7-2.7-.8 2.7-.8L6 13z"].forEach(_0x154c8b => appendPath(svg3, _0x154c8b));
  const iconButton2 = createIconButton("ms-run-selected", t("coreUi.renderer.multiSelect.runSelected"), svg3);
  const svg4 = createSvg("1.8");
  const elementNS2 = document.createElementNS(SVG_NS, "polygon");
  elementNS2.setAttribute("points", "12 2 20 12 16 12 16 22 8 22 8 12 4 12 12 2");
  svg4.appendChild(elementNS2);
  const iconButton3 = createIconButton("ms-asset", t("coreUi.renderer.multiSelect.createAsset"), svg4);
  const svg5 = createSvg("2");
  ["M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4", "M7 10l5 5 5-5", "M12 15V3"].forEach(_0x44d840 => appendPath(svg5, _0x44d840));
  const iconButton4 = createIconButton("ms-batch-download", t("coreUi.renderer.multiSelect.batchDownload"), svg5);
  const svg6 = createSvg("2");
  for (const [_0x4a0aba, _0x11fa59] of [[3, 3], [14, 3], [14, 14], [3, 14]]) {
    const elementNS3 = document.createElementNS(SVG_NS, "rect");
    elementNS3.setAttribute("x", String(_0x4a0aba));
    elementNS3.setAttribute("y", String(_0x11fa59));
    elementNS3.setAttribute("width", "7");
    elementNS3.setAttribute("height", "7");
    svg6.appendChild(elementNS3);
  }
  const iconButton5 = createIconButton("ms-group", t("coreUi.renderer.multiSelect.group"), svg6);
  const svg7 = createSvg("2");
  appendPath(svg7, "M3 12a9 9 0 0 1 15.36-6.36");
  appendPath(svg7, "M21 12a9 9 0 0 1-15.36 6.36");
  const elementNS3 = document.createElementNS(SVG_NS, "polyline");
  elementNS3.setAttribute("points", "21 3 21 9 15 9");
  const elementNS4 = document.createElementNS(SVG_NS, "polyline");
  elementNS4.setAttribute("points", "3 21 3 15 9 15");
  svg7.appendChild(elementNS3);
  svg7.appendChild(elementNS4);
  const iconButton6 = createIconButton("ms-reset-image-size", t("coreUi.renderer.multiSelect.resetDefaultSize"), svg7);
  iconButton6.style.display = "none";
  const svg8 = createSvg("2");
  const elementNS5 = document.createElementNS(SVG_NS, "rect");
  elementNS5.setAttribute("x", "3");
  elementNS5.setAttribute("y", "5");
  elementNS5.setAttribute("width", "18");
  elementNS5.setAttribute("height", "14");
  elementNS5.setAttribute("rx", "2");
  svg8.appendChild(elementNS5);
  appendPath(svg8, "M3 9h18");
  appendPath(svg8, "M7 5l4 4");
  appendPath(svg8, "M13 5l4 4");
  const iconButton7 = createIconButton("ms-compose-video", t("coreUi.renderer.multiSelect.composeVideo"), svg8);
  iconButton7.style.display = "none";
  const svg9 = createSvg("2");
  const elementNS6 = document.createElementNS(SVG_NS, "rect");
  elementNS6.setAttribute("x", "3");
  elementNS6.setAttribute("y", "4");
  elementNS6.setAttribute("width", "18");
  elementNS6.setAttribute("height", "16");
  elementNS6.setAttribute("rx", "2");
  svg9.appendChild(elementNS6);
  appendPath(svg9, "M12 4v16");
  const iconButton8 = createIconButton("ms-material-comparison", t("coreUi.renderer.multiSelect.materialComparison"), svg9);
  iconButton8.style.display = "none";
  const svg10 = createSvg("2");
  ["M5 4h14a2 2 0 0 1 2 2v12a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V6a2 2 0 0 1 2-2z", "M3 10h18", "M12 10v10"].forEach(_0x326211 => appendPath(svg10, _0x326211));
  const iconButton9 = createIconButton("ms-create-collage", t("coreUi.renderer.multiSelect.createCollage"), svg10);
  iconButton9.style.display = "none";
  const element3 = document.createElement("span");
  element3.className = "v2-multi-select-separator";
  element3.setAttribute("aria-hidden", "true");
  element3.textContent = "|";
  element2.appendChild(iconButton2);
  element2.appendChild(iconButton);
  element2.appendChild(iconButton3);
  element2.appendChild(iconButton5);
  element2.appendChild(iconButton8);
  element2.appendChild(iconButton9);
  element2.appendChild(iconButton7);
  element2.appendChild(element3);
  element2.appendChild(iconButton6);
  element2.appendChild(iconButton4);
  element.appendChild(element2);
  return element;
}
function createAlignCenterPanelEl() {
  const element = document.createElement("div");
  element.id = "v2-align-center-panel";
  element.className = "v2-align-center-panel";
  element.dataset.uiStop = "1";
  element.style.display = "none";
  const _0xbf9876 = {
    "ms-align-left": ["M4 4v16", "M8 7h10", "M8 12h7", "M8 17h9"],
    "ms-align-h-center": ["M12 4v16", "M7 7h10", "M9 12h6", "M8 17h8"],
    "ms-align-right": ["M20 4v16", "M6 7h10", "M9 12h7", "M7 17h9"],
    "ms-align-top": ["M4 4h16", "M7 8v10", "M12 8v7", "M17 8v9"],
    "ms-align-v-center": ["M4 12h16", "M7 7v10", "M12 9v6", "M17 8v8"],
    "ms-align-bottom": ["M4 20h16", "M7 6v10", "M12 9v7", "M17 7v9"],
    "ms-distribute-h": ["M3 20h18", "M5 8h3v8H5z", "M11 5h3v11h-3z", "M17 10h3v6h-3z"],
    "ms-distribute-v": ["M20 3v18", "M8 5h8v3H8z", "M5 11h11v3H5z", "M10 17h6v3h-6z"],
    "ms-arrange-grid": ["M4 4h5v5H4z", "M15 4h5v5h-5z", "M4 15h5v5H4z", "M15 15h5v5h-5z"]
  };
  const _0x3a5e8d = [{
    action: "ms-align-left",
    tooltip: t("coreUi.renderer.align.left"),
    slot: "slot-1"
  }, {
    action: "ms-align-h-center",
    tooltip: t("coreUi.renderer.align.hCenter"),
    slot: "slot-2"
  }, {
    action: "ms-align-right",
    tooltip: t("coreUi.renderer.align.right"),
    slot: "slot-3"
  }, {
    action: "ms-align-top",
    tooltip: t("coreUi.renderer.align.top"),
    slot: "slot-4"
  }, {
    action: "ms-arrange-grid",
    tooltip: t("coreUi.renderer.align.arrangeGridHint"),
    slot: "slot-5"
  }, {
    action: "ms-align-bottom",
    tooltip: t("coreUi.renderer.align.bottom"),
    slot: "slot-6"
  }, {
    action: "ms-distribute-h",
    tooltip: t("coreUi.renderer.align.distributeH"),
    slot: "slot-7"
  }, {
    action: "ms-align-v-center",
    tooltip: t("coreUi.renderer.align.vCenter"),
    slot: "slot-8"
  }, {
    action: "ms-distribute-v",
    tooltip: t("coreUi.renderer.align.distributeV"),
    slot: "slot-9"
  }];
  for (const _0x3ed30d of _0x3a5e8d) {
    const element2 = document.createElement("button");
    element2.type = "button";
    element2.className = "v2-align-center-btn " + _0x3ed30d.slot;
    element2.dataset.uiAction = _0x3ed30d.action;
    element2.dataset.tooltip = _0x3ed30d.tooltip;
    element2.setAttribute("aria-label", _0x3ed30d.tooltip);
    if (_0x3ed30d.action === "ms-arrange-grid") {
      element2.setAttribute("aria-haspopup", "menu");
      element2.setAttribute("aria-expanded", "false");
    }
    const svg = createSvg("2");
    svg.setAttribute("width", "16");
    svg.setAttribute("height", "16");
    for (const _0x472293 of _0xbf9876[_0x3ed30d.action] || []) {
      appendPath(svg, _0x472293);
    }
    element2.appendChild(svg);
    element.appendChild(element2);
  }
  return element;
}
function restoreNodeOverlays(element_585c06) {
  if (!element_585c06) {
    return;
  }
  const _0x13bf13 = element_585c06.querySelector(".node-floating-toolbar");
  const _0x1218c6 = element_585c06.querySelector(".group-toolbar");
  const _0x19e3de = element_585c06.querySelector(".text-prompt-panel");
  if (_0x13bf13) {
    _0x13bf13.style.display = "";
  }
  if (_0x1218c6) {
    _0x1218c6.style.display = "";
  }
  if (_0x19e3de) {
    _0x19e3de.style.display = "";
  }
}
function hideNodeOverlays(element_2381f4) {
  if (!element_2381f4) {
    return;
  }
  const _0x10ff85 = element_2381f4.querySelector(".node-floating-toolbar");
  const _0x5f14b9 = element_2381f4.querySelector(".group-toolbar");
  const _0x4aff47 = element_2381f4.querySelector(".text-prompt-panel");
  if (_0x10ff85) {
    _0x10ff85.style.display = "none";
  }
  if (_0x5f14b9) {
    _0x5f14b9.style.display = "none";
  }
  if (_0x4aff47) {
    _0x4aff47.style.display = "none";
  }
}
export function createRendererSelectionOverlay({
  getWrapper: _0x469e5d,
  isMounted: _0x1895f4,
  getSyncPlaybackState = getSyncVideoPlaybackState,
  subscribeSyncPlaybackState = subscribeSyncVideoPlaybackState
}) {
  let element_a6e2bd = null;
  let element_525a25 = null;
  let _0x5ad492 = null;
  let _0x3fea55 = null;
  let _0x2594e7 = false;
  const _0xd9d2fe = () => {
    const element_4a02d9 = element_a6e2bd?.querySelector?.("[data-ui-action=\"ms-batch-download\"]");
    if (!element_4a02d9) {
      return;
    }
    const isNodeBatchExportPending2 = isNodeBatchExportPending();
    element_4a02d9.disabled = isNodeBatchExportPending2 || !_0x2594e7;
    element_4a02d9.classList.toggle("is-disabled", element_4a02d9.disabled);
    element_4a02d9.classList.toggle("is-loading", isNodeBatchExportPending2);
    element_4a02d9.setAttribute("aria-busy", String(isNodeBatchExportPending2));
  };
  let _0x5443ee = getSyncPlaybackState?.() || {
    active: false,
    loop: false
  };
  let set = new Set();
  const _0x4faed2 = {
    geometrySig: "",
    resetBtnVisible: null,
    composeBtnVisible: null,
    composeBtnKind: ""
  };
  const _0xc8a696 = {
    centerSig: "",
    buttonStateSig: ""
  };
  const _0x51bcda = (_0x50b91e, {
    mountedOnly = false
  } = {}) => {
    if (!_0x50b91e) {
      return null;
    }
    if (mountedOnly && !_0x1895f4(_0x50b91e)) {
      return null;
    }
    return _0x469e5d(_0x50b91e) || null;
  };
  const _0x396ff2 = () => {
    _0x4faed2.geometrySig = "";
    _0x4faed2.resetBtnVisible = null;
    _0x4faed2.composeBtnVisible = null;
    _0x4faed2.composeBtnKind = "";
    _0xc8a696.centerSig = "";
    _0xc8a696.buttonStateSig = "";
  };
  const _0x49a447 = () => {
    for (const _0x1b4a0a of set) {
      restoreNodeOverlays(_0x51bcda(_0x1b4a0a));
    }
    set = new Set();
  };
  const _0x4c4034 = (_0x4ec8ea, _0x344d04, _0x3c4e3e) => {
    if (!element_a6e2bd) {
      return;
    }
    const isArray = Array.isArray(_0x4ec8ea) && _0x4ec8ea.length >= 2;
    if (!isArray) {
      _0x49a447();
    } else {
      const set2 = new Set(_0x4ec8ea);
      const set3 = new Set();
      for (const _0x1d1968 of set) {
        if (set2.has(_0x1d1968)) {
          continue;
        }
        restoreNodeOverlays(_0x51bcda(_0x1d1968));
      }
      for (const _0x4cbc3c of set2) {
        const _0x5c30ed = _0x51bcda(_0x4cbc3c, {
          mountedOnly: true
        });
        if (!_0x5c30ed) {
          continue;
        }
        hideNodeOverlays(_0x5c30ed);
        set3.add(_0x4cbc3c);
      }
      set = set3;
    }
    if (!isArray) {
      if (element_a6e2bd.style.display !== "none") {
        element_a6e2bd.style.display = "none";
      }
      _0x4faed2.geometrySig = "";
      _0x4faed2.resetBtnVisible = null;
      _0x4faed2.composeBtnVisible = null;
      _0x4faed2.composeBtnKind = "";
      return;
    }
    const _0x263912 = element_a6e2bd.querySelector(".v2-multi-select-tab button[data-ui-action=\"ms-sync-video-play\"]");
    const element_248267 = element_a6e2bd.querySelector(".v2-multi-select-tab button[data-ui-action=\"ms-run-selected\"]");
    const _0x2e6003 = element_a6e2bd.querySelector(".v2-multi-select-tab button[data-ui-action=\"ms-batch-download\"]");
    const element_3609e1 = element_a6e2bd.querySelector(".v2-multi-select-tab button[data-ui-action=\"ms-compose-video\"]");
    const _0x452736 = element_a6e2bd.querySelector(".v2-multi-select-tab button[data-ui-action=\"ms-reset-image-size\"]");
    const _0xa854df = element_a6e2bd.querySelector(".v2-multi-select-tab button[data-ui-action=\"ms-create-collage\"]");
    const _0x13b24e = element_a6e2bd.querySelector(".v2-multi-select-tab button[data-ui-action=\"ms-material-comparison\"]");
    if (_0x263912) {
      _0x263912.style.display = getSelectedSyncPlayableVideoCount(_0x344d04, _0x4ec8ea) >= 2 ? "" : "none";
      syncVideoPlaybackButtonPresentation(_0x263912, _0x5443ee);
    }
    if (element_248267) {
      element_248267.style.display = "";
      const _0x558ca9 = _0x4ec8ea.some(_0x332b46 => isNodeType(_0x344d04[_0x332b46], ["ai-text", "ai-image", "ai-video", "ai-audio"]));
      const _0xc49e56 = element_248267.dataset.batchActive === "true" || _0x4ec8ea.some(_0x539e29 => isNodeType(_0x344d04[_0x539e29], ["ai-text", "ai-image", "ai-video", "ai-audio"]) && _0x344d04[_0x539e29]?.isGenerating === true);
      const _0x486623 = _0xc49e56 ? t("groupExecution.stopSelected") : t("coreUi.renderer.multiSelect.runSelected");
      element_248267.dataset.tooltip = _0x486623;
      element_248267.setAttribute("aria-label", _0x486623);
      element_248267.setAttribute("aria-busy", String(_0xc49e56));
      element_248267.classList.toggle("is-active", _0xc49e56);
      element_248267.disabled = !_0x558ca9 && !_0xc49e56;
      element_248267.classList.toggle("is-disabled", !_0x558ca9 && !_0xc49e56);
    }
    if (_0x2e6003) {
      _0x2e6003.style.display = "";
      _0x2594e7 = hasBatchExportableSelection(_0x344d04, _0x4ec8ea);
      _0xd9d2fe();
    }
    if (_0x452736) {
      const _0x43844a = _0x4ec8ea.some(_0x2beb62 => isNodeType(_0x344d04[_0x2beb62], ["source-image", "source-video", "ai-image", "ai-video"]));
      const _0x95d179 = _0x3c4e3e && _0x43844a;
      if (_0x4faed2.resetBtnVisible !== _0x95d179) {
        _0x4faed2.resetBtnVisible = _0x95d179;
        _0x452736.style.display = _0x95d179 ? "" : "none";
      }
    }
    if (_0xa854df) {
      const _0x559af2 = _0x4ec8ea.filter(_0x570041 => isNodeType(_0x344d04[_0x570041], ["source-image", "ai-image", "storyboard"])).length;
      _0xa854df.style.display = _0x559af2 >= 2 ? "" : "none";
    }
    if (_0x13b24e) {
      const _0x22a5fc = _0x4ec8ea.map(_0x2b3d09 => _0x344d04[_0x2b3d09]).filter(Boolean);
      _0x13b24e.style.display = hasMaterialComparisonPair(_0x22a5fc) ? "" : "none";
    }
    if (element_3609e1) {
      const selectedMediaComposeKind = getSelectedMediaComposeKind(_0x344d04, _0x4ec8ea);
      const _0x2191d1 = !!selectedMediaComposeKind;
      if (_0x4faed2.composeBtnVisible !== _0x2191d1) {
        _0x4faed2.composeBtnVisible = _0x2191d1;
        element_3609e1.style.display = _0x2191d1 ? "" : "none";
      }
      if (_0x4faed2.composeBtnKind !== selectedMediaComposeKind) {
        _0x4faed2.composeBtnKind = selectedMediaComposeKind;
        const mediaComposeButtonLabel = getMediaComposeButtonLabel(selectedMediaComposeKind);
        element_3609e1.dataset.composeKind = selectedMediaComposeKind;
        element_3609e1.dataset.tooltip = mediaComposeButtonLabel;
        element_3609e1.setAttribute("aria-label", mediaComposeButtonLabel);
      }
    }
    let _0x5c1ebb = Infinity;
    let _0x1a72e5 = Infinity;
    let _0x45370d = -Infinity;
    let _0x2fc570 = -Infinity;
    let _0x4bc112 = 0;
    for (const _0xb9918f of _0x4ec8ea) {
      const _0x2a3eea = _0x344d04[_0xb9918f];
      if (!_0x2a3eea) {
        continue;
      }
      _0x4bc112 += 1;
      const width = _0x2a3eea.width || 260;
      const height = _0x2a3eea.height || 100;
      const _0x908623 = _0x2a3eea.type === "group" ? _0x2a3eea.y : _0x2a3eea.y - 30;
      _0x5c1ebb = Math.min(_0x5c1ebb, _0x2a3eea.x);
      _0x1a72e5 = Math.min(_0x1a72e5, _0x908623);
      _0x45370d = Math.max(_0x45370d, _0x2a3eea.x + width);
      _0x2fc570 = Math.max(_0x2fc570, _0x2a3eea.y + height);
    }
    if (_0x4bc112 < 2) {
      if (element_a6e2bd.style.display !== "none") {
        element_a6e2bd.style.display = "none";
      }
      _0x4faed2.geometrySig = "";
      return;
    }
    if (element_a6e2bd.style.display !== "block") {
      element_a6e2bd.style.display = "block";
    }
    const _0x8de73 = 18;
    const _0x1c18c0 = _0x5c1ebb - _0x8de73;
    const _0x36cf6d = _0x1a72e5 - _0x8de73;
    const _0x24d41d = _0x45370d - _0x5c1ebb + _0x8de73 * 2;
    const _0x403ff2 = _0x2fc570 - _0x1a72e5 + _0x8de73 * 2;
    const _0x58747e = _0x1c18c0.toFixed(2) + "|" + _0x36cf6d.toFixed(2) + "|" + _0x24d41d.toFixed(2) + "|" + _0x403ff2.toFixed(2);
    if (_0x4faed2.geometrySig !== _0x58747e) {
      _0x4faed2.geometrySig = _0x58747e;
      element_a6e2bd.style.left = _0x1c18c0 + "px";
      element_a6e2bd.style.top = _0x36cf6d + "px";
      element_a6e2bd.style.width = _0x24d41d + "px";
      element_a6e2bd.style.height = _0x403ff2 + "px";
    }
  };
  const _0x358ccb = (_0x32d26e, _0x562616, _0x5d23bb = {}) => {
    if (!element_525a25) {
      return;
    }
    const _0x1096c7 = String(_0x5d23bb?.alignFeatureTriggerMode || "click");
    const _0x39e4c9 = _0x5d23bb?.alignFeatureEnabled !== false && _0x1096c7 !== "off";
    const _0x10a207 = Array.isArray(_0x32d26e) ? _0x32d26e : [];
    const alignableSelectionNodes = getAlignableSelectionNodes(_0x562616 || {}, _0x10a207);
    const _0x16f7fc = _0x39e4c9 && _0x5d23bb?.alignPanelVisible === true && _0x10a207.length >= 2 && alignableSelectionNodes.length >= 2;
    if (!_0x16f7fc) {
      if (element_525a25.style.display !== "none") {
        element_525a25.style.display = "none";
      }
      _0xc8a696.centerSig = "";
      _0xc8a696.buttonStateSig = "";
      return;
    }
    const alignPanelAnchorWorld = _0x5d23bb?.alignPanelAnchorWorld;
    const isFinite = !!alignPanelAnchorWorld && Number.isFinite(alignPanelAnchorWorld.x) && Number.isFinite(alignPanelAnchorWorld.y);
    const _0x460dcb = isFinite ? null : computeSelectionBounds(alignableSelectionNodes);
    if (!isFinite && !_0x460dcb) {
      if (element_525a25.style.display !== "none") {
        element_525a25.style.display = "none";
      }
      _0xc8a696.centerSig = "";
      _0xc8a696.buttonStateSig = "";
      return;
    }
    const _0x5af945 = isFinite ? Number(alignPanelAnchorWorld.x) : _0x460dcb.centerX;
    const _0x38466f = isFinite ? Number(alignPanelAnchorWorld.y) : _0x460dcb.centerY;
    if (element_525a25.style.display !== "block") {
      element_525a25.style.display = "block";
    }
    const _0x5109b2 = _0x5af945.toFixed(2) + "|" + _0x38466f.toFixed(2);
    if (_0xc8a696.centerSig !== _0x5109b2) {
      _0xc8a696.centerSig = _0x5109b2;
      element_525a25.style.left = _0x5af945 + "px";
      element_525a25.style.top = _0x38466f + "px";
    }
    const _0x4ddcf1 = alignableSelectionNodes.length >= 2;
    const _0xc4a6fc = _0x4ddcf1 ? "1" : "0";
    if (_0xc8a696.buttonStateSig !== _0xc4a6fc) {
      _0xc8a696.buttonStateSig = _0xc4a6fc;
      const _actionButtons = element_525a25._actionButtons || Array.from(element_525a25.querySelectorAll("button[data-ui-action]"));
      element_525a25._actionButtons = _actionButtons;
      for (const element_57306c of _actionButtons) {
        const uiAction = element_57306c.dataset.uiAction;
        const _0x3d6c97 = uiAction === "ms-distribute-h" || uiAction === "ms-distribute-v";
        const _0x3ba192 = _0x3d6c97 ? !_0x4ddcf1 : false;
        element_57306c.disabled = _0x3ba192;
        element_57306c.classList.toggle("is-disabled", _0x3ba192);
      }
    }
  };
  const _0x22270e = element_32966a => {
    _0x3fea55?.();
    _0x5ad492?.();
    _0x5ad492 = null;
    _0x271ba8({
      restoreNodeChrome: true
    });
    element_a6e2bd?.remove?.();
    element_525a25?.remove?.();
    element_a6e2bd = createMultiSelectBoxEl();
    element_525a25 = createAlignCenterPanelEl();
    element_32966a.appendChild(element_a6e2bd);
    element_32966a.appendChild(element_525a25);
    _0x3fea55 = subscribeNodeBatchExportPending(_0xd9d2fe);
    _0x5ad492 = subscribeSyncPlaybackState?.(_0x534f68 => {
      _0x5443ee = _0x534f68 || {
        active: false,
        loop: false
      };
      syncVideoPlaybackButtonPresentation(element_a6e2bd?.querySelector?.(".v2-multi-select-tab button[data-ui-action=\"ms-sync-video-play\"]"), _0x5443ee);
    });
  };
  const _0x2f9a60 = (_0x2eddb7 = {}) => {
    _0x4c4034(_0x2eddb7.selectedNodeIds, _0x2eddb7.nodes || {}, _0x2eddb7.ui?.imageVideoNodeResizeEnabled === true);
    _0x358ccb(_0x2eddb7.selectedNodeIds, _0x2eddb7.nodes || {}, _0x2eddb7.ui);
  };
  const _0x271ba8 = ({
    restoreNodeChrome = false
  } = {}) => {
    if (restoreNodeChrome) {
      _0x49a447();
    } else {
      set = new Set();
    }
    _0x396ff2();
    if (element_a6e2bd) {
      element_a6e2bd.style.display = "none";
    }
    if (element_525a25) {
      element_525a25.style.display = "none";
    }
  };
  const _0x26d83f = () => {
    _0x3fea55?.();
    _0x3fea55 = null;
    _0x5ad492?.();
    _0x5ad492 = null;
    _0x271ba8({
      restoreNodeChrome: true
    });
    element_a6e2bd?.remove?.();
    element_525a25?.remove?.();
    element_a6e2bd = null;
    element_525a25 = null;
  };
  return Object.freeze({
    mount: _0x22270e,
    render: _0x2f9a60,
    reset: _0x271ba8,
    unmount: _0x26d83f
  });
}
