import { normalizeStoryboard3DBackgroundCalibration, updateStoryboard3DBackgroundCalibration } from "./backgroundCalibration.js";
function clamp01(_0x1eae77) {
  return Math.max(0, Math.min(1, Number(_0x1eae77) || 0));
}
function toGuideCoordinate(_0x53214e) {
  return Math.round(clamp01(_0x53214e) * 1000);
}
export function normalizeStoryboard3DBackgroundPointer(event, node) {
  const _0x366cd6 = Math.max(1, Number(node?.width) || 1);
  const _0x5cc843 = Math.max(1, Number(node?.height) || 1);
  return {
    x: clamp01(((Number(event?.clientX) || 0) - (Number(node?.left) || 0)) / _0x366cd6),
    y: clamp01(((Number(event?.clientY) || 0) - (Number(node?.top) || 0)) / _0x5cc843)
  };
}
export function computeStoryboard3DBackgroundCalibrationDrag({
  mode: _0x526734,
  background: _0x1dba26,
  startPoint: _0x280198,
  currentPoint: _0x52d6d5
} = {}) {
  const storyboard3DBackgroundCalibration = normalizeStoryboard3DBackgroundCalibration(_0x1dba26);
  const _0x4f524c = {
    x: clamp01(_0x280198?.x),
    y: clamp01(_0x280198?.y)
  };
  const _0x52757a = {
    x: clamp01(_0x52d6d5?.x),
    y: clamp01(_0x52d6d5?.y)
  };
  let horizonY = storyboard3DBackgroundCalibration.horizonY;
  let _0x557a63 = [...storyboard3DBackgroundCalibration.vanishingPoint];
  if (_0x526734 === "horizon") {
    horizonY = clamp01(storyboard3DBackgroundCalibration.horizonY + _0x52757a.y - _0x4f524c.y);
    _0x557a63 = [storyboard3DBackgroundCalibration.vanishingPoint[0], clamp01(horizonY + storyboard3DBackgroundCalibration.horizonSlope * (storyboard3DBackgroundCalibration.vanishingPoint[0] - 0.5))];
  } else if (_0x526734 === "vanishing-point") {
    horizonY = clamp01(_0x52757a.y - storyboard3DBackgroundCalibration.horizonSlope * (_0x52757a.x - 0.5));
    _0x557a63 = [_0x52757a.x, _0x52757a.y];
  }
  return updateStoryboard3DBackgroundCalibration(storyboard3DBackgroundCalibration, {
    horizonY: horizonY,
    vanishingPoint: _0x557a63,
    calibrationMethod: "manual",
    calibrationConfidence: 1
  });
}
export function computeStoryboard3DBackgroundGuideGeometry(_0x2baff2) {
  const storyboard3DBackgroundCalibration = normalizeStoryboard3DBackgroundCalibration(_0x2baff2);
  const _0x4f375c = clamp01(storyboard3DBackgroundCalibration.vanishingPoint[0]);
  const _0x1a5eca = clamp01(storyboard3DBackgroundCalibration.horizonY + storyboard3DBackgroundCalibration.horizonSlope * (_0x4f375c - 0.5));
  return {
    leftY: toGuideCoordinate(storyboard3DBackgroundCalibration.horizonY - storyboard3DBackgroundCalibration.horizonSlope * 0.5),
    rightY: toGuideCoordinate(storyboard3DBackgroundCalibration.horizonY + storyboard3DBackgroundCalibration.horizonSlope * 0.5),
    vanishingPoint: [toGuideCoordinate(_0x4f375c), toGuideCoordinate(_0x1a5eca)],
    groundPoints: storyboard3DBackgroundCalibration.groundRegion.map(([_0x1e0aa9, _0x59ba04]) => toGuideCoordinate(_0x1e0aa9) + "," + toGuideCoordinate(_0x59ba04)).join(" ")
  };
}
function setAttributes(element_28fde3, _0x103c12) {
  if (!element_28fde3) {
    return;
  }
  Object.entries(_0x103c12).forEach(([_0x2f1ca6, _0x3c41a3]) => {
    element_28fde3.setAttribute?.(_0x2f1ca6, String(_0x3c41a3));
  });
}
export function previewStoryboard3DBackgroundCalibration(_0x155304, _0x339a62) {
  const storyboard3DBackgroundCalibration = normalizeStoryboard3DBackgroundCalibration(_0x339a62);
  const storyboard3DBackgroundGuideGeometry = computeStoryboard3DBackgroundGuideGeometry(storyboard3DBackgroundCalibration);
  const [_0x2f67b7, _0x850ac5] = storyboard3DBackgroundGuideGeometry.vanishingPoint;
  setAttributes(_0x155304?.querySelector?.("[data-storyboard-3d-background-ground-region]"), {
    points: storyboard3DBackgroundGuideGeometry.groundPoints
  });
  for (const _0x3ebbdb of _0x155304?.querySelectorAll?.("[data-storyboard-3d-background-horizon-line]") || []) {
    setAttributes(_0x3ebbdb, {
      y1: storyboard3DBackgroundGuideGeometry.leftY,
      y2: storyboard3DBackgroundGuideGeometry.rightY
    });
  }
  setAttributes(_0x155304?.querySelector?.("[data-storyboard-3d-background-axis-left]"), {
    x1: _0x2f67b7,
    y1: _0x850ac5
  });
  setAttributes(_0x155304?.querySelector?.("[data-storyboard-3d-background-axis-right]"), {
    x1: _0x2f67b7,
    y1: _0x850ac5
  });
  for (const _0x119101 of _0x155304?.querySelectorAll?.("[data-storyboard-3d-background-vanishing-point]") || []) {
    setAttributes(_0x119101, {
      cx: _0x2f67b7,
      cy: _0x850ac5
    });
  }
  const _0x4f72f5 = {
    horizonY: storyboard3DBackgroundCalibration.horizonY,
    vanishingPointX: storyboard3DBackgroundCalibration.vanishingPoint[0],
    vanishingPointY: _0x850ac5 / 1000
  };
  Object.entries(_0x4f72f5).forEach(([_0x4f3e58, _0x4faa76]) => {
    const _0x3d0d2e = _0x155304?.querySelector?.("[data-storyboard-3d-background-field=\"" + _0x4f3e58 + "\"]");
    if (_0x3d0d2e) {
      _0x3d0d2e.value = Number(_0x4faa76).toFixed(3).replace(/0+$/, "").replace(/\.$/, "");
    }
  });
  const _0x3d74ba = _0x155304?.querySelector?.("[data-storyboard-3d-background-guide-status]");
  if (_0x3d74ba) {
    _0x3d74ba.textContent = "正在手动调整 · 100%";
  }
  return storyboard3DBackgroundCalibration;
}
export function createStoryboard3DBackgroundCalibrationInteraction({
  root: _0x1e91f5,
  windowObject = globalThis.window,
  getBackground: _0x34d3be,
  onPreview: _0x4c7d33,
  onCommit: _0x38cce8,
  onCancel: _0x26bf80
} = {}) {
  let event_339ac7 = null;
  const _0x46c236 = () => {
    if (!event_339ac7) {
      return;
    }
    windowObject?.removeEventListener?.("pointermove", _0x457a5c, true);
    windowObject?.removeEventListener?.("pointerup", _0x430d41, true);
    windowObject?.removeEventListener?.("pointercancel", _0x54ca4b, true);
    windowObject?.removeEventListener?.("keydown", _0x6ff8ca, true);
    event_339ac7.guide?.classList?.remove?.("is-adjusting");
    try {
      event_339ac7.handle?.releasePointerCapture?.(event_339ac7.pointerId);
    } catch {}
  };
  const _0x457a5c = event => {
    if (!event_339ac7 || event_339ac7.pointerId != null && event.pointerId !== event_339ac7.pointerId) {
      return;
    }
    event.preventDefault?.();
    event.stopImmediatePropagation?.();
    const storyboard3DBackgroundPointer = normalizeStoryboard3DBackgroundPointer(event, event_339ac7.rect);
    const _0x3e40b5 = Math.hypot((Number(event.clientX) || 0) - event_339ac7.startClientX, (Number(event.clientY) || 0) - event_339ac7.startClientY) >= 1;
    if (!_0x3e40b5 && !event_339ac7.moved) {
      return;
    }
    event_339ac7.moved = true;
    event_339ac7.latest = computeStoryboard3DBackgroundCalibrationDrag({
      mode: event_339ac7.mode,
      background: event_339ac7.initial,
      startPoint: event_339ac7.startPoint,
      currentPoint: storyboard3DBackgroundPointer
    });
    previewStoryboard3DBackgroundCalibration(_0x1e91f5, event_339ac7.latest);
    _0x4c7d33?.(event_339ac7.latest, {
      mode: event_339ac7.mode
    });
  };
  const _0x430d41 = event_4f9180 => {
    if (!event_339ac7 || event_339ac7.pointerId != null && event_4f9180.pointerId !== event_339ac7.pointerId) {
      return;
    }
    event_4f9180.preventDefault?.();
    event_4f9180.stopImmediatePropagation?.();
    const _0x4e7970 = event_339ac7;
    _0x46c236();
    event_339ac7 = null;
    if (_0x4e7970.moved) {
      _0x38cce8?.(_0x4e7970.latest, {
        mode: _0x4e7970.mode
      });
    }
  };
  const _0x4faec9 = event_1c948a => {
    if (!event_339ac7 || event_1c948a?.pointerId != null && event_339ac7.pointerId != null && event_1c948a.pointerId !== event_339ac7.pointerId) {
      return;
    }
    event_1c948a?.preventDefault?.();
    event_1c948a?.stopImmediatePropagation?.();
    const _0x2480be = event_339ac7;
    _0x46c236();
    event_339ac7 = null;
    if (_0x2480be.moved) {
      previewStoryboard3DBackgroundCalibration(_0x1e91f5, _0x2480be.initial);
      _0x26bf80?.(_0x2480be.initial, {
        mode: _0x2480be.mode
      });
    }
  };
  const _0x54ca4b = _0x3d227a => _0x4faec9(_0x3d227a);
  const _0x6ff8ca = _0x2ac941 => {
    if (_0x2ac941.key === "Escape") {
      _0x4faec9(_0x2ac941);
    }
  };
  const _0x590226 = event => {
    if (event.button !== 0 || event_339ac7) {
      return;
    }
    const element_4bd1c1 = event.target?.closest?.("[data-storyboard-3d-background-drag]");
    if (!element_4bd1c1 || _0x1e91f5?.contains && !_0x1e91f5.contains(element_4bd1c1)) {
      return;
    }
    const _0x30c020 = element_4bd1c1.getAttribute?.("data-storyboard-3d-background-drag");
    if (!["horizon", "vanishing-point"].includes(_0x30c020)) {
      return;
    }
    const storyboard3DBackgroundCalibration = normalizeStoryboard3DBackgroundCalibration(_0x34d3be?.());
    if (!storyboard3DBackgroundCalibration.imageUrl) {
      return;
    }
    const ownerSVGElement = element_4bd1c1.ownerSVGElement || element_4bd1c1.closest?.("svg");
    const _0xb063c3 = ownerSVGElement?.getBoundingClientRect?.();
    if (!_0xb063c3?.width || !_0xb063c3?.height) {
      return;
    }
    event.preventDefault?.();
    event.stopImmediatePropagation?.();
    event_339ac7 = {
      mode: _0x30c020,
      initial: storyboard3DBackgroundCalibration,
      latest: storyboard3DBackgroundCalibration,
      startPoint: normalizeStoryboard3DBackgroundPointer(event, _0xb063c3),
      startClientX: Number(event.clientX) || 0,
      startClientY: Number(event.clientY) || 0,
      rect: _0xb063c3,
      pointerId: event.pointerId,
      handle: element_4bd1c1,
      guide: element_4bd1c1.closest?.(".storyboard-3d-background-calibration-guide"),
      moved: false
    };
    event_339ac7.guide?.classList?.add?.("is-adjusting");
    try {
      element_4bd1c1.setPointerCapture?.(event.pointerId);
    } catch {}
    windowObject?.addEventListener?.("pointermove", _0x457a5c, true);
    windowObject?.addEventListener?.("pointerup", _0x430d41, true);
    windowObject?.addEventListener?.("pointercancel", _0x54ca4b, true);
    windowObject?.addEventListener?.("keydown", _0x6ff8ca, true);
  };
  _0x1e91f5?.addEventListener?.("pointerdown", _0x590226);
  return {
    destroy() {
      _0x46c236();
      event_339ac7 = null;
      _0x1e91f5?.removeEventListener?.("pointerdown", _0x590226);
    },
    isDragging: () => Boolean(event_339ac7)
  };
}
