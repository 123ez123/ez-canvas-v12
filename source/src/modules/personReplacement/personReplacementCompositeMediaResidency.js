import { clearDesktopMediaPlaybackSourceMetadata } from "../../services/desktopMediaBlobSource.js";
function normalizeText(_0x11c7c4) {
  return String(_0x11c7c4 ?? "").trim();
}
function releaseCompositeMediaElement({
  videoEl: element_21a5b4
} = {}) {
  if (!element_21a5b4) {
    return;
  }
  try {
    element_21a5b4.pause?.();
    element_21a5b4.removeAttribute?.("src");
    clearDesktopMediaPlaybackSourceMetadata(element_21a5b4);
    element_21a5b4.preload = "none";
    element_21a5b4.load?.();
    element_21a5b4.remove?.();
  } catch {}
}
function adoptCompositeMediaElement(element_1617d4, _0x37ba63, {
  role: _0x4f5285,
  sourceUrl: _0x26c564
}) {
  const _0x1674c8 = element_1617d4 === _0x37ba63;
  if (!_0x1674c8 && typeof _0x37ba63.replaceWith !== "function") {
    throw new Error("composite media placeholder cannot be replaced");
  }
  try {
    element_1617d4.pause?.();
    element_1617d4.currentTime = 0;
  } catch {}
  element_1617d4.className = _0x37ba63.className || "";
  element_1617d4.dataset.personReplacementCompareVideo = _0x4f5285;
  element_1617d4.dataset.personReplacementCompareVideoUrl = _0x26c564;
  element_1617d4.preload = "auto";
  element_1617d4.muted = true;
  element_1617d4.removeAttribute?.("aria-hidden");
  element_1617d4.removeAttribute?.("tabindex");
  element_1617d4.setAttribute?.("playsinline", "");
  ["poster", "aria-label"].forEach(_0x3a5d9a => {
    const _0x1b3d62 = _0x37ba63.getAttribute?.(_0x3a5d9a);
    if (_0x1b3d62) {
      element_1617d4.setAttribute?.(_0x3a5d9a, _0x1b3d62);
    } else {
      element_1617d4.removeAttribute?.(_0x3a5d9a);
    }
  });
  if (!_0x1674c8) {
    _0x37ba63.replaceWith(element_1617d4);
  }
}
export function createPersonReplacementCompositeMediaResidency({
  projectId = "",
  releaseMedia = releaseCompositeMediaElement
} = {}) {
  let text = normalizeText(projectId);
  let _0x40a2e4 = false;
  const map = new Map();
  const map2 = new Map();
  const weakSet = new WeakSet();
  const weakSet2 = new WeakSet();
  const _0x3cf302 = _0xe81eb7 => {
    if (!_0xe81eb7) {
      return false;
    }
    const controller = _0xe81eb7.controller;
    if (controller && typeof controller === "object" && !weakSet.has(controller)) {
      weakSet.add(controller);
      try {
        controller.destroy?.();
      } catch {}
    }
    const videoEl = _0xe81eb7.videoEl;
    if (videoEl && typeof videoEl === "object" && !weakSet2.has(videoEl)) {
      weakSet2.add(videoEl);
      try {
        releaseMedia(_0xe81eb7);
      } catch {}
    }
    return true;
  };
  const _0x5816f6 = _0x58f5ac => {
    const text2 = normalizeText(_0x58f5ac);
    const _0x1a477b = map.get(text2);
    if (!_0x1a477b) {
      return false;
    }
    map.delete(text2);
    return _0x3cf302(_0x1a477b);
  };
  return Object.freeze({
    retain(_0x1547a4 = {}) {
      if (_0x40a2e4) {
        return false;
      }
      const text2 = normalizeText(_0x1547a4.role);
      const text3 = normalizeText(_0x1547a4.sourceUrl);
      const text4 = normalizeText(_0x1547a4.projectId) || text;
      if (!text2 || !text3 || !_0x1547a4.videoEl || !_0x1547a4.controller && _0x1547a4.preserveVisibleElement !== true || text4 !== text) {
        return false;
      }
      const _0x2b02d6 = map.get(text2);
      if (_0x2b02d6 && _0x2b02d6.projectId === text4 && _0x2b02d6.sourceUrl === text3 && _0x2b02d6.videoEl === _0x1547a4.videoEl && _0x2b02d6.controller === _0x1547a4.controller) {
        return true;
      }
      if (_0x2b02d6) {
        _0x5816f6(text2);
      }
      map.set(text2, {
        ..._0x1547a4,
        projectId: text4,
        role: text2,
        sourceUrl: text3
      });
      return true;
    },
    has(_0x4fe234) {
      return map.has(normalizeText(_0x4fe234));
    },
    peek(_0x1a4565) {
      return map.get(normalizeText(_0x1a4565)) || null;
    },
    forget(_0x11f7ae) {
      const text2 = normalizeText(_0x11f7ae);
      if (!map.has(text2)) {
        return false;
      }
      map.delete(text2);
      return true;
    },
    handoff(_0x5bc62c, {
      videoEl = null,
      controller = null
    } = {}) {
      if (_0x40a2e4 || !videoEl || !controller) {
        return false;
      }
      const text2 = normalizeText(_0x5bc62c);
      const _0x53d935 = map.get(text2);
      if (!_0x53d935 || _0x53d935.videoEl !== videoEl) {
        return false;
      }
      map.set(text2, {
        ..._0x53d935,
        videoEl: videoEl,
        controller: controller
      });
      return true;
    },
    nextSequence(_0x44d42c) {
      const text2 = normalizeText(_0x44d42c);
      const _0x13b128 = (map2.get(text2) || 0) + 1;
      map2.set(text2, _0x13b128);
      return _0x13b128;
    },
    adopt({
      projectId: _0x33189d = "",
      role: _0x3994c1 = "",
      sourceUrl: _0x122d23 = "",
      renderedVideo = null,
      adoptMedia = null
    } = {}) {
      if (_0x40a2e4 || !renderedVideo) {
        return null;
      }
      const text2 = normalizeText(_0x33189d);
      const text3 = normalizeText(_0x3994c1);
      const text4 = normalizeText(_0x122d23);
      if (!text2 || text2 !== text || !text3 || !text4) {
        return null;
      }
      const _0x56094a = map.get(text3);
      if (!_0x56094a || _0x56094a.projectId !== text2 || _0x56094a.sourceUrl !== text4) {
        return null;
      }
      try {
        const _0x566403 = typeof adoptMedia === "function" ? adoptMedia : adoptCompositeMediaElement;
        _0x566403(_0x56094a.videoEl, renderedVideo, _0x56094a);
      } catch {
        return null;
      }
      map.delete(text3);
      return _0x56094a;
    },
    evict: _0x5816f6,
    switchProject(_0x5f257c = "") {
      if (_0x40a2e4) {
        return false;
      }
      const text2 = normalizeText(_0x5f257c);
      if (!text2 || text2 === text) {
        return false;
      }
      Array.from(map.keys()).forEach(_0x5816f6);
      text = text2;
      return true;
    },
    dispose() {
      if (_0x40a2e4) {
        return;
      }
      _0x40a2e4 = true;
      Array.from(map.keys()).forEach(_0x5816f6);
      text = "";
    }
  });
}
