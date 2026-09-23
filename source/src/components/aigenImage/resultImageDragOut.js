import { buildSourceMediaNodePayload } from "../../services/fileService.js";
import { buildCanvasLocalImageFields } from "../../services/canvasMediaLocalService.js";
import { generateId, screenToWorld } from "../../core/math.js";
import { t } from "../../i18n/index.js";
export const RESULT_IMAGE_DRAG_OUT_THRESHOLD_PX = 6;
function asObject(_0x59787d) {
  if (_0x59787d && typeof _0x59787d === "object" && !Array.isArray(_0x59787d)) {
    return _0x59787d;
  } else {
    return null;
  }
}
function firstNonEmptyString(..._0x2bfb32) {
  for (const _0x50fca5 of _0x2bfb32) {
    const _0x1becaf = String(_0x50fca5 || "").trim();
    if (_0x1becaf) {
      return _0x1becaf;
    }
  }
  return "";
}
function toPositiveInt(_0x849518) {
  const _0x14417a = Number(_0x849518);
  if (!Number.isFinite(_0x14417a) || _0x14417a <= 0) {
    return 0;
  }
  return Math.max(1, Math.round(_0x14417a));
}
function pickImageWidth(_0xc8337b) {
  return toPositiveInt(_0xc8337b?.originalWidth) || toPositiveInt(_0xc8337b?.imageWidth) || toPositiveInt(_0xc8337b?.width) || toPositiveInt(_0xc8337b?.metadata?.width);
}
function pickImageHeight(_0x575287) {
  return toPositiveInt(_0x575287?.originalHeight) || toPositiveInt(_0x575287?.imageHeight) || toPositiveInt(_0x575287?.height) || toPositiveInt(_0x575287?.metadata?.height);
}
function pickFallbackSize({
  fallbackWidth = 0,
  fallbackHeight = 0
} = {}) {
  const _0x400954 = toPositiveInt(fallbackWidth);
  const _0x251ff8 = toPositiveInt(fallbackHeight);
  if (_0x400954 > 0 && _0x251ff8 > 0) {
    return {
      width: _0x400954,
      height: _0x251ff8
    };
  } else {
    return null;
  }
}
function fileNameFromPath(_0x5179e5) {
  const _0x4c7ce3 = String(_0x5179e5 || "").replace(/\\/g, "/").replace(/^\/+/, "");
  if (!_0x4c7ce3) {
    return "";
  }
  const _0x4f3e1c = _0x4c7ce3.split("/");
  return String(_0x4f3e1c[_0x4f3e1c.length - 1] || "").trim();
}
export function normalizeResultImageForDragOut(_0x4ff4c9) {
  const _0x5d091a = asObject(_0x4ff4c9);
  if (!_0x5d091a || firstNonEmptyString(_0x5d091a.error)) {
    return null;
  }
  const canvasLocalImageFields = buildCanvasLocalImageFields(_0x5d091a, {
    includeSrc: true
  });
  const _0x130d1f = firstNonEmptyString(canvasLocalImageFields.src, canvasLocalImageFields.imageUrl, canvasLocalImageFields.sourceUrl, canvasLocalImageFields.thumbUrl, canvasLocalImageFields.localPath, canvasLocalImageFields.originalLocalPath, canvasLocalImageFields.displayLocalPath, canvasLocalImageFields.thumbLocalPath);
  if (!_0x130d1f) {
    return null;
  }
  const imageWidth = pickImageWidth(_0x5d091a);
  const imageHeight = pickImageHeight(_0x5d091a);
  const _0x1554a1 = firstNonEmptyString(_0x5d091a.fileName, fileNameFromPath(canvasLocalImageFields.localPath), fileNameFromPath(canvasLocalImageFields.originalLocalPath), fileNameFromPath(canvasLocalImageFields.displayLocalPath));
  return {
    ...canvasLocalImageFields,
    ...(imageWidth > 0 ? {
      imageWidth: imageWidth,
      originalWidth: imageWidth
    } : {}),
    ...(imageHeight > 0 ? {
      imageHeight: imageHeight,
      originalHeight: imageHeight
    } : {}),
    ...(_0x1554a1 ? {
      fileName: _0x1554a1
    } : {})
  };
}
export function hasUsableResultImageForDragOut(_0x13ede3) {
  return !!normalizeResultImageForDragOut(_0x13ede3);
}
export function buildResultImageDragOutNodePayload({
  image: _0xf43da4,
  viewport = {
    x: 0,
    y: 0,
    zoom: 1
  },
  screenX = 0,
  screenY = 0,
  fallbackWidth = 0,
  fallbackHeight = 0,
  id = "",
  createId = () => generateId("source-image"),
  name = ""
} = {}) {
  const resultImageForDragOut = normalizeResultImageForDragOut(_0xf43da4);
  if (!resultImageForDragOut) {
    return null;
  }
  const id2 = String(id || "").trim() || createId();
  const _0x2782df = toPositiveInt(resultImageForDragOut.imageWidth);
  const _0x455340 = toPositiveInt(resultImageForDragOut.imageHeight);
  const fallbackSize = pickFallbackSize({
    fallbackWidth: fallbackWidth,
    fallbackHeight: fallbackHeight
  });
  const _0x5e4354 = screenToWorld(screenX, screenY, viewport || {
    x: 0,
    y: 0,
    zoom: 1
  });
  const _0x261db4 = _0x2782df > 0 && _0x455340 > 0 ? {
    naturalWidth: _0x2782df,
    naturalHeight: _0x455340,
    needsAutoResize: false
  } : fallbackSize ? {
    width: fallbackSize.width,
    height: fallbackSize.height,
    fixedSize: true,
    needsAutoResize: false,
    useExplicitSizeAsSource: true
  } : {
    needsAutoResize: true
  };
  const sourceMediaNodePayload = buildSourceMediaNodePayload({
    ...resultImageForDragOut,
    ..._0x261db4,
    id: id2,
    type: "source-image",
    x: 0,
    y: 0,
    name: firstNonEmptyString(name, resultImageForDragOut.fileName, t("aigenImage.result.imageFallbackName")),
    src: resultImageForDragOut.src || resultImageForDragOut.imageUrl || resultImageForDragOut.sourceUrl || ""
  });
  return {
    ...sourceMediaNodePayload,
    x: _0x5e4354.x - (sourceMediaNodePayload.width || 0) / 2,
    y: _0x5e4354.y - (sourceMediaNodePayload.height || 0) / 2
  };
}
function getEventClientPoint(event) {
  return {
    x: Number.isFinite(Number(event?.clientX)) ? Number(event.clientX) : 0,
    y: Number.isFinite(Number(event?.clientY)) ? Number(event.clientY) : 0
  };
}
function getElementSize(element_13e204) {
  const _0x17ba9a = element_13e204 && typeof element_13e204.getBoundingClientRect === "function" ? element_13e204.getBoundingClientRect() : null;
  return {
    width: toPositiveInt(_0x17ba9a?.width) || toPositiveInt(element_13e204?.offsetWidth),
    height: toPositiveInt(_0x17ba9a?.height) || toPositiveInt(element_13e204?.offsetHeight)
  };
}
function resolveOption(_0xc8fe7f, ..._0x209271) {
  if (typeof _0xc8fe7f === "function") {
    return _0xc8fe7f(..._0x209271);
  } else {
    return _0xc8fe7f;
  }
}
function removeGhost(_0x3b328e) {
  if (!_0x3b328e) {
    return;
  }
  if (_0x3b328e.style) {
    _0x3b328e.style.transition = "opacity 0.16s cubic-bezier(0.4, 0, 0.2, 1)";
    _0x3b328e.style.opacity = "0";
  }
  setTimeout(() => _0x3b328e.remove?.(), 160);
}
export function createResultImageDragGhost({
  sourceEl = null,
  fallbackSrc = "",
  width = 0,
  height = 0,
  documentRef = globalThis.document
} = {}) {
  if (!documentRef?.createElement) {
    return null;
  }
  const _0x446dc7 = Math.max(1, toPositiveInt(width) || 120);
  const _0x1e0cc6 = Math.max(1, toPositiveInt(height) || 120);
  const element = documentRef.createElement("div");
  element.className = "v2-ghost-image result-image-drag-ghost";
  Object.assign(element.style, {
    width: _0x446dc7 + "px",
    height: _0x1e0cc6 + "px"
  });
  const element2 = documentRef.createElement("img");
  const _0x39c6b9 = firstNonEmptyString(sourceEl?.currentSrc, sourceEl?.src, fallbackSrc);
  if (_0x39c6b9) {
    element2.setAttribute("src", _0x39c6b9);
  }
  element.appendChild(element2);
  return element;
}
export function startResultImageDragOutPointer(event_208726, _0x14bf6b = {}) {
  if (!event_208726 || event_208726.button !== 0) {
    return false;
  }
  const targetEl = _0x14bf6b.targetEl || event_208726.currentTarget;
  if (!targetEl) {
    return false;
  }
  event_208726.stopPropagation?.();
  const ownerDocument = targetEl.ownerDocument || globalThis.document;
  const body = ownerDocument?.body || globalThis.document?.body;
  const eventClientPoint = getEventClientPoint(event_208726);
  let _0x3fc66f = false;
  let _0x2ef11a = null;
  let _0x22d651 = false;
  const _0x5c3907 = () => {
    if (_0x22d651) {
      return;
    }
    _0x22d651 = true;
    ownerDocument?.removeEventListener?.("pointermove", _0x10bcd7, true);
    ownerDocument?.removeEventListener?.("pointerup", _0x3793c5, true);
    ownerDocument?.removeEventListener?.("pointercancel", _0x1a763b, true);
    try {
      targetEl.releasePointerCapture?.(event_208726.pointerId);
    } catch {}
    _0x14bf6b.onDragEnd?.();
  };
  const _0x292b62 = _0x3a2969 => {
    if (_0x3fc66f) {
      return true;
    }
    const eventClientPoint2 = getEventClientPoint(_0x3a2969);
    if (Math.hypot(eventClientPoint2.x - eventClientPoint.x, eventClientPoint2.y - eventClientPoint.y) <= RESULT_IMAGE_DRAG_OUT_THRESHOLD_PX) {
      return false;
    }
    const option = resolveOption(_0x14bf6b.image);
    if (!hasUsableResultImageForDragOut(option)) {
      _0x14bf6b.markClickSuppressed?.();
      _0x14bf6b.showToast?.(t("aigenImage.result.dragUnavailable"), "warning");
      _0x5c3907();
      return false;
    }
    _0x3fc66f = true;
    _0x14bf6b.markClickSuppressed?.();
    _0x14bf6b.onDragStart?.();
    const option2 = resolveOption(_0x14bf6b.getGhostSourceElement);
    const option3 = resolveOption(_0x14bf6b.getGhostSize) || getElementSize(option2 || targetEl);
    _0x2ef11a = _0x14bf6b.createGhost?.({
      sourceEl: option2 || targetEl,
      fallbackSrc: resolveOption(_0x14bf6b.getFallbackSrc) || "",
      width: option3.width,
      height: option3.height,
      documentRef: ownerDocument
    }) || createResultImageDragGhost({
      sourceEl: option2 || targetEl,
      fallbackSrc: resolveOption(_0x14bf6b.getFallbackSrc) || "",
      width: option3.width,
      height: option3.height,
      documentRef: ownerDocument
    });
    if (_0x2ef11a) {
      body?.appendChild?.(_0x2ef11a);
      _0x2ef11a.style.transform = "translate(" + eventClientPoint2.x + "px, " + eventClientPoint2.y + "px) translate(-50%, -50%)";
    }
    return true;
  };
  function _0x10bcd7(event_37db57) {
    if (!_0x292b62(event_37db57)) {
      return;
    }
    event_37db57.preventDefault?.();
    event_37db57.stopPropagation?.();
    const eventClientPoint2 = getEventClientPoint(event_37db57);
    if (_0x2ef11a) {
      _0x2ef11a.style.transform = "translate(" + eventClientPoint2.x + "px, " + eventClientPoint2.y + "px) translate(-50%, -50%)";
    }
  }
  function _0x3793c5(event) {
    const _0x23e032 = _0x3fc66f;
    _0x5c3907();
    if (!_0x23e032) {
      return;
    }
    event.preventDefault?.();
    event.stopPropagation?.();
    const option = resolveOption(_0x14bf6b.image);
    const option2 = resolveOption(_0x14bf6b.getNodeFallbackSize) || resolveOption(_0x14bf6b.getGhostSize) || getElementSize(targetEl);
    const resultImageDragOutNodePayload = buildResultImageDragOutNodePayload({
      image: option,
      viewport: resolveOption(_0x14bf6b.getViewport) || {
        x: 0,
        y: 0,
        zoom: 1
      },
      screenX: Number(event?.clientX ?? eventClientPoint.x),
      screenY: Number(event?.clientY ?? eventClientPoint.y),
      fallbackWidth: option2.width,
      fallbackHeight: option2.height,
      createId: _0x14bf6b.createId,
      name: resolveOption(_0x14bf6b.getNodeName)
    });
    if (!resultImageDragOutNodePayload) {
      _0x14bf6b.showToast?.(t("aigenImage.result.dragUnavailable"), "warning");
      removeGhost(_0x2ef11a);
      return;
    }
    _0x14bf6b.addNode?.(resultImageDragOutNodePayload);
    _0x14bf6b.setSelectedNodes?.([resultImageDragOutNodePayload.id]);
    _0x14bf6b.commit?.();
    _0x14bf6b.onCreated?.(resultImageDragOutNodePayload);
    removeGhost(_0x2ef11a);
  }
  function _0x1a763b(_0x51e555) {
    _0x51e555?.stopPropagation?.();
    _0x5c3907();
    removeGhost(_0x2ef11a);
  }
  try {
    targetEl.setPointerCapture?.(event_208726.pointerId);
  } catch {}
  ownerDocument?.addEventListener?.("pointermove", _0x10bcd7, true);
  ownerDocument?.addEventListener?.("pointerup", _0x3793c5, true);
  ownerDocument?.addEventListener?.("pointercancel", _0x1a763b, true);
  return true;
}
export function bindResultImageDragOutGesture(element_31f4ec, _0x403f87 = {}) {
  if (!element_31f4ec?.addEventListener) {
    return () => {};
  }
  const _0x35d45b = _0x447d63 => {
    if (_0x403f87.isEnabled && !_0x403f87.isEnabled()) {
      return;
    }
    startResultImageDragOutPointer(_0x447d63, {
      ..._0x403f87,
      targetEl: element_31f4ec
    });
  };
  element_31f4ec.addEventListener("pointerdown", _0x35d45b);
  return () => element_31f4ec.removeEventListener?.("pointerdown", _0x35d45b);
}
