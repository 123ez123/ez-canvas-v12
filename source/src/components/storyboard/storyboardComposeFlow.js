import AppStoreDefault from "../../core/stores/appStore.js";
import { generateId } from "../../core/math.js";
import { buildStoryboardCropRect } from "../../core/storyboardCellUtils.js";
import { commit } from "../../modules/history.js";
import { saveOutputBlob } from "../../modules/project.js";
import { buildCanvasLocalImageFields } from "../../services/canvasMediaLocalService.js";
import { drawStoryboardComposeAsset } from "../../modules/storyboard/storyboardComposeDraw.js";
import { buildSourceMediaNodePayload, getAutoMediaSizeByShortSide } from "../../services/fileService.js";
const COMPOSE_CANVAS_WIDTH = 2048;
function getStoryboardCells(_0x507b4c) {
  if (Array.isArray(_0x507b4c?.cells)) {
    return _0x507b4c.cells;
  } else {
    return [];
  }
}
function getCssValue(_0x4614ae, _0x43e4b7) {
  if (typeof getComputedStyle !== "function") {
    return _0x43e4b7;
  }
  const _0x7f5dcf = getComputedStyle(document.documentElement).getPropertyValue(_0x4614ae).trim();
  return _0x7f5dcf || _0x43e4b7;
}
function parseAspectRatio(_0x1182fe) {
  const _0x5cbeed = String(_0x1182fe || "1:1");
  const [_0x58f527, _0x33041e] = _0x5cbeed.split(":").map(Number);
  const _0x146f54 = Number.isFinite(_0x58f527) && _0x58f527 > 0 ? _0x58f527 : 1;
  const _0x2f7f9f = Number.isFinite(_0x33041e) && _0x33041e > 0 ? _0x33041e : 1;
  return {
    aspectStr: _0x5cbeed,
    rw: _0x146f54,
    rh: _0x2f7f9f
  };
}
function createComposeImageLoader() {
  const map = new Map();
  return async _0x5d742e => {
    const _0x31fb9c = String(_0x5d742e || "").trim();
    if (!_0x31fb9c) {
      return null;
    }
    if (map.has(_0x31fb9c)) {
      return map.get(_0x31fb9c);
    }
    const promise = new Promise(_0x26f3a8 => {
      const image = new Image();
      image.crossOrigin = "anonymous";
      image.onload = () => _0x26f3a8(image);
      image.onerror = () => _0x26f3a8(null);
      image.src = _0x31fb9c;
    });
    map.set(_0x31fb9c, promise);
    return promise;
  };
}
function setComposeButtonBusy(element_3ecfe5) {
  if (!element_3ecfe5) {
    return () => {};
  }
  const _0x205f16 = Array.from(element_3ecfe5.childNodes).map(_0x5b478c => _0x5b478c.cloneNode(true));
  const tooltip = element_3ecfe5.dataset.tooltip;
  element_3ecfe5.replaceChildren();
  element_3ecfe5.dataset.tooltip = "合成中...";
  const _0x3f6dc8 = "http://www.w3.org/2000/svg";
  const elementNS = document.createElementNS(_0x3f6dc8, "svg");
  elementNS.classList.add("v2-spinning");
  elementNS.setAttribute("width", "14");
  elementNS.setAttribute("height", "14");
  elementNS.setAttribute("viewBox", "0 0 24 24");
  elementNS.setAttribute("fill", "none");
  elementNS.setAttribute("stroke", "currentColor");
  elementNS.setAttribute("stroke-width", "2");
  const elementNS2 = document.createElementNS(_0x3f6dc8, "path");
  elementNS2.setAttribute("d", "M21 12a9 9 0 1 1-6.219-8.56");
  elementNS.appendChild(elementNS2);
  element_3ecfe5.appendChild(elementNS);
  element_3ecfe5.style.pointerEvents = "none";
  return () => {
    element_3ecfe5.replaceChildren(..._0x205f16.map(_0x7608c6 => _0x7608c6.cloneNode(true)));
    element_3ecfe5.dataset.tooltip = tooltip;
    element_3ecfe5.style.pointerEvents = "auto";
  };
}
function createComposeCanvas(_0x3cd22f) {
  const {
    aspectStr: aspectStr,
    rw: rw,
    rh: rh
  } = parseAspectRatio(_0x3cd22f?.aspectRatio);
  const element = document.createElement("canvas");
  element.width = COMPOSE_CANVAS_WIDTH;
  element.height = Math.round(COMPOSE_CANVAS_WIDTH * (rh / rw));
  return {
    aspectStr: aspectStr,
    canvas: element
  };
}
async function drawBackdrop(_0x1a4ed4, {
  backdropUrl: _0x5e2323,
  canvasW: _0x5ae0ae,
  canvasH: _0x3bccea,
  loadImage: _0x52dad4
}) {
  if (!_0x5e2323) {
    return;
  }
  const _0xbdd51f = await _0x52dad4(_0x5e2323);
  if (!_0xbdd51f) {
    return;
  }
  _0x1a4ed4.drawImage(_0xbdd51f, 0, 0, _0xbdd51f.naturalWidth, _0xbdd51f.naturalHeight, 0, 0, _0x5ae0ae, _0x3bccea);
}
function getSourceNodePosition(_0x5c3a23) {
  return {
    x: _0x5c3a23.x + _0x5c3a23.width + 40,
    y: _0x5c3a23.y
  };
}
async function saveComposeCanvas(node, _0x2df78b, _0x1f7ffd) {
  const promise = await new Promise(_0x1b2097 => node.toBlob(_0x1b2097, "image/jpeg", 0.9));
  const id = generateId("compose");
  const _0x578a31 = "storyboard_compose_" + id + ".jpg";
  const file = new File([promise], _0x578a31, {
    type: "image/jpeg"
  });
  const _0x3c148b = await saveOutputBlob(file, {
    ext: "jpg"
  });
  const autoMediaSizeByShortSide = getAutoMediaSizeByShortSide(node.width, node.height);
  const id2 = generateId("node");
  AppStoreDefault.addNode(buildSourceMediaNodePayload({
    id: id2,
    type: "source-image",
    x: _0x1f7ffd.x,
    y: _0x1f7ffd.y,
    width: autoMediaSizeByShortSide.width,
    height: autoMediaSizeByShortSide.height,
    ...buildCanvasLocalImageFields(_0x3c148b, {
      includeSrc: true
    }),
    fileName: _0x3c148b.filename || _0x578a31,
    name: "合成分镜_" + _0x2df78b,
    needsAutoResize: false
  }));
  return id2;
}
export function getStoryboardComposeCellImageElement(_0x291f52, _0x584ab1) {
  const element_260ba0 = _0x291f52?.[_0x584ab1] || null;
  if (!element_260ba0) {
    return null;
  }
  return Array.from(element_260ba0.querySelectorAll?.(".storyboard-cell-img") || []).find(element_2c68f1 => !element_2c68f1.classList?.contains?.("storyboard-empty-residual-img") && !element_2c68f1.classList?.contains?.("storyboard-cell-source-cache")) || null;
}
export function getStoryboardComposeCellDisplayUrl({
  cellEls: _0x5b37be,
  cellIndex: _0x5af003,
  getImageElementSource: _0x105495
} = {}) {
  return _0x105495?.(getStoryboardComposeCellImageElement(_0x5b37be, _0x5af003));
}
export async function drawStoryboardComposeCell(_0x4c9df9, {
  cell: _0x55aaf1,
  cellIndex: _0x28873f,
  displayUrl: _0x4b484c,
  imageEl: _0x26fa61,
  target: _0x2602bc,
  loadImage: _0x217070,
  cellEls: _0x17dbee,
  getImageElementSource: _0x155573
}) {
  const storyboardComposeCellImageElement = _0x26fa61 || getStoryboardComposeCellImageElement(_0x17dbee, _0x28873f);
  const _0x501019 = _0x4b484c || _0x155573?.(storyboardComposeCellImageElement);
  return drawStoryboardComposeAsset(_0x4c9df9, {
    cell: _0x55aaf1,
    finalUrl: _0x501019,
    imageEl: storyboardComposeCellImageElement,
    target: _0x2602bc,
    loadImage: _0x217070
  });
}
export async function composeStoryboardNode({
  node: _0x11b0ae,
  rootEl: _0x3875ae,
  cellEls: _0x3b44ac,
  isCellEmpty: _0x19ca05,
  getImageElementSource: _0x5304ea,
  getBackdropUrl: _0x114a65,
  markComposing: _0x4c0331
} = {}) {
  const storyboardCells = getStoryboardCells(_0x11b0ae);
  const _0xc662a8 = storyboardCells.some((_0x3c9d35, _0x38c2cd) => {
    return !_0x19ca05?.(_0x3c9d35) && getStoryboardComposeCellDisplayUrl({
      cellEls: _0x3b44ac,
      cellIndex: _0x38c2cd,
      getImageElementSource: _0x5304ea
    });
  });
  if (!_0xc662a8) {
    window.showToast?.("分镜内没有任何内容可供合成", "warning");
    return;
  }
  const _0x4fde9a = _0x3875ae?.querySelector?.(".act-compose") || null;
  const _0x2f3622 = setComposeButtonBusy(_0x4fde9a);
  _0x4c0331?.(true);
  try {
    const {
      aspectStr: aspectStr,
      canvas: canvas
    } = createComposeCanvas(_0x11b0ae);
    const context = canvas.getContext("2d");
    const width = canvas.width;
    const height = canvas.height;
    const cssValue = getCssValue("--surface-node", "transparent");
    const cssValue2 = getCssValue("--bg-node", cssValue);
    context.fillStyle = cssValue;
    context.fillRect(0, 0, width, height);
    const cols = _0x11b0ae.cols || 2;
    const rows = _0x11b0ae.rows || 2;
    const composeImageLoader = createComposeImageLoader();
    await drawBackdrop(context, {
      backdropUrl: _0x114a65?.(),
      canvasW: width,
      canvasH: height,
      loadImage: composeImageLoader
    });
    await Promise.all(storyboardCells.map(async (_0x39082f, _0x161e2e) => {
      if (_0x161e2e >= cols * rows) {
        return;
      }
      const storyboardCropRect = buildStoryboardCropRect(_0x11b0ae, _0x161e2e, {
        width: width,
        height: height,
        inset: 0
      });
      if (!storyboardCropRect) {
        return;
      }
      const x0 = storyboardCropRect.x0;
      const x1 = storyboardCropRect.x1;
      const y0 = storyboardCropRect.y0;
      const y1 = storyboardCropRect.y1;
      const _0x2d2a2d = Math.max(1, x1 - x0);
      const _0x49a3d8 = Math.max(1, y1 - y0);
      if (_0x19ca05?.(_0x39082f)) {
        context.fillStyle = cssValue2;
        context.fillRect(x0, y0, _0x2d2a2d, _0x49a3d8);
        return;
      }
      const storyboardComposeCellImageElement = getStoryboardComposeCellImageElement(_0x3b44ac, _0x161e2e);
      const _0x1bda8a = _0x5304ea?.(storyboardComposeCellImageElement);
      if (!_0x1bda8a) {
        return;
      }
      await drawStoryboardComposeCell(context, {
        cell: _0x39082f,
        cellIndex: _0x161e2e,
        displayUrl: _0x1bda8a,
        imageEl: storyboardComposeCellImageElement,
        target: {
          x0: x0,
          y0: y0,
          drawW: _0x2d2a2d,
          drawH: _0x49a3d8
        },
        loadImage: composeImageLoader,
        cellEls: _0x3b44ac,
        getImageElementSource: _0x5304ea
      });
    }));
    const _0x2e8700 = await saveComposeCanvas(canvas, aspectStr, getSourceNodePosition(_0x11b0ae));
    AppStoreDefault.setSelectedNodes([_0x2e8700]);
    commit();
    window._triggerLocalCacheSave?.();
    window.showToast?.("合成成功，源图像节点已生成", "success");
  } catch (error_4162c7) {
    console.error("[Storyboard] Compose failed:", error_4162c7);
    window.showToast?.("合成失败", "error");
  } finally {
    _0x4c0331?.(false);
    _0x2f3622();
  }
}
