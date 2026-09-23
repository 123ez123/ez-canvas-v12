export const IMAGE_TOOLBAR_ACTIONS = Object.freeze(["matting", "local-edit", "hd", "depth-image", "mj-variation", "mj-hd", "expand", "auto-subject", "apimart-face-detect", "panorama-360", "multigrid", "multiangle", "annotate", "crop", "fullscreen", "upload", "download", "reset-size"]);
const DEFAULT_IMAGE_TOOLBAR_LAYOUT = Object.freeze({
  outsidePrimary: Object.freeze(["mj-variation", "mj-hd", "matting", "expand", "apimart-face-detect", "panorama-360", "multigrid", "multiangle"]),
  outsideSecondary: Object.freeze(["annotate", "crop", "fullscreen", "upload", "download", "reset-size"]),
  more: Object.freeze(["local-edit", "hd", "depth-image", "auto-subject"])
});
const ZONE_KEYS = Object.freeze(["outsidePrimary", "outsideSecondary", "more"]);
function cloneDefaultLayout() {
  return {
    outsidePrimary: [...DEFAULT_IMAGE_TOOLBAR_LAYOUT.outsidePrimary],
    outsideSecondary: [...DEFAULT_IMAGE_TOOLBAR_LAYOUT.outsideSecondary],
    more: [...DEFAULT_IMAGE_TOOLBAR_LAYOUT.more]
  };
}
function normalizeAction(_0x5c6cc5) {
  const _0x1f5b94 = String(_0x5c6cc5 || "").trim();
  if (IMAGE_TOOLBAR_ACTIONS.includes(_0x1f5b94)) {
    return _0x1f5b94;
  } else {
    return "";
  }
}
function appendNormalizedAction(_0x35ac00, _0x8a3dd) {
  if (_0x8a3dd === "upload") {
    const _0x2cb205 = _0x35ac00.indexOf("download");
    if (_0x2cb205 >= 0) {
      _0x35ac00.splice(_0x2cb205, 0, _0x8a3dd);
      return;
    }
  }
  _0x35ac00.push(_0x8a3dd);
}
export function getDefaultImageToolbarLayout() {
  return cloneDefaultLayout();
}
export function normalizeImageToolbarLayout(_0x45c7ba) {
  const _0x40305e = cloneDefaultLayout();
  if (!_0x45c7ba || typeof _0x45c7ba !== "object") {
    return _0x40305e;
  }
  const _0x379d7e = {
    outsidePrimary: [],
    outsideSecondary: [],
    more: []
  };
  const set = new Set();
  for (const _0x3b0414 of ZONE_KEYS) {
    const _0x3d551b = Array.isArray(_0x45c7ba[_0x3b0414]) ? _0x45c7ba[_0x3b0414] : [];
    for (const _0x286846 of _0x3d551b) {
      const action = normalizeAction(_0x286846);
      if (!action || set.has(action)) {
        continue;
      }
      set.add(action);
      _0x379d7e[_0x3b0414].push(action);
    }
  }
  for (const _0x2ce007 of IMAGE_TOOLBAR_ACTIONS) {
    if (set.has(_0x2ce007)) {
      continue;
    }
    if (_0x40305e.outsidePrimary.includes(_0x2ce007)) {
      appendNormalizedAction(_0x379d7e.outsidePrimary, _0x2ce007);
      continue;
    }
    if (_0x40305e.outsideSecondary.includes(_0x2ce007)) {
      appendNormalizedAction(_0x379d7e.outsideSecondary, _0x2ce007);
      continue;
    }
    appendNormalizedAction(_0x379d7e.more, _0x2ce007);
  }
  return _0x379d7e;
}
export function serializeImageToolbarLayout(_0x4fa1e7) {
  const imageToolbarLayout = normalizeImageToolbarLayout(_0x4fa1e7);
  return JSON.stringify({
    outsidePrimary: imageToolbarLayout.outsidePrimary,
    outsideSecondary: imageToolbarLayout.outsideSecondary,
    more: imageToolbarLayout.more
  });
}
