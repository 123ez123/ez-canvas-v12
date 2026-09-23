import { extractStoryboardVideoFramesFromServer } from "../../api/storyboardVideoFrameApi.js";
import { waitForVideoFrame } from "../components/videoFrameCapture.js";
import { attachMediaElementPlaybackSource } from "../services/desktopMediaBlobSource.js";
import { localPathToUrl } from "../utils/localMediaPath.js";
const THUMB_METADATA_TIMEOUT_MS = 8000;
const THUMB_SEEK_TIMEOUT_MS = 1600;
function normalizeText(_0x32e3cd) {
  return String(_0x32e3cd || "").trim();
}
function getVideoSource(_0x385a78) {
  return normalizeText(_0x385a78?.getAttribute?.("src") || _0x385a78?.currentSrc || _0x385a78?.src);
}
function resolveFrameUrl(_0x4a4453) {
  return normalizeText(_0x4a4453?.url || _0x4a4453?.localUrl) || localPathToUrl(_0x4a4453?.localPath || _0x4a4453?.path);
}
function setThumbState(_0x55fc2e, _0x342aa5) {
  for (const _0x171dd6 of Array.isArray(_0x55fc2e) ? _0x55fc2e : []) {
    if (_0x171dd6?.dataset) {
      _0x171dd6.dataset.thumbnailState = _0x342aa5;
    }
    _0x171dd6?.classList?.add("video-timeline-thumbnail");
    _0x171dd6?.setAttribute?.("aria-busy", "false");
  }
}
function setThumbBackground(_0x203ef1, _0x5e93df, _0x49b3d9 = "") {
  const text = normalizeText(_0x5e93df);
  if (!_0x203ef1?.style || !text) {
    return false;
  }
  const _0x1a380d = [text, normalizeText(_0x49b3d9)].filter(Boolean).filter((_0x20c0e7, _0x5c7c3c, _0x1c38e3) => _0x1c38e3.indexOf(_0x20c0e7) === _0x5c7c3c);
  _0x203ef1.style.backgroundImage = _0x1a380d.map(_0x269b47 => "url(" + JSON.stringify(_0x269b47) + ")").join(", ");
  return true;
}
export function paintVideoTimelineThumbnailUrls(_0x465f39, _0xc585d3, _0x478907 = "ready") {
  const _0x5f0531 = Array.isArray(_0x465f39) ? _0x465f39 : [];
  const _0x1f3db2 = (Array.isArray(_0xc585d3) ? _0xc585d3 : [_0xc585d3]).map(normalizeText).filter(Boolean);
  if (!_0x5f0531.length || !_0x1f3db2.length) {
    return 0;
  }
  for (let _0x4b1fd3 = 0; _0x4b1fd3 < _0x5f0531.length; _0x4b1fd3 += 1) {
    const _0x52e2d0 = Math.min(_0x1f3db2.length - 1, Math.floor((_0x4b1fd3 + 0.5) * _0x1f3db2.length / _0x5f0531.length));
    setThumbBackground(_0x5f0531[_0x4b1fd3], _0x1f3db2[_0x52e2d0], _0x1f3db2[0]);
  }
  setThumbState(_0x5f0531, _0x478907);
  return _0x5f0531.length;
}
function waitForLoadedMetadata(element_dd9fcc, _0x45c2ff) {
  if (Number(element_dd9fcc?.readyState || 0) >= 1) {
    return Promise.resolve(true);
  }
  return new Promise((_0x1b1b42, _0x4735f6) => {
    let _0x16d1c7 = false;
    let _0x1bde40 = null;
    const _0x4b2557 = () => {
      element_dd9fcc.removeEventListener?.("loadedmetadata", _0x4b23ab);
      element_dd9fcc.removeEventListener?.("durationchange", _0x4b23ab);
      element_dd9fcc.removeEventListener?.("error", _0x511224);
      element_dd9fcc.removeEventListener?.("abort", _0x511224);
      if (_0x1bde40) {
        globalThis.clearTimeout(_0x1bde40);
      }
    };
    const _0x291643 = _0x4dacd6 => {
      if (_0x16d1c7) {
        return;
      }
      _0x16d1c7 = true;
      _0x4b2557();
      if (_0x4dacd6) {
        _0x4735f6(_0x4dacd6);
      } else {
        _0x1b1b42(true);
      }
    };
    const _0x4b23ab = () => _0x291643();
    const _0x511224 = () => _0x291643(new Error("video thumbnail source failed to load"));
    element_dd9fcc.addEventListener?.("loadedmetadata", _0x4b23ab);
    element_dd9fcc.addEventListener?.("durationchange", _0x4b23ab);
    element_dd9fcc.addEventListener?.("error", _0x511224);
    element_dd9fcc.addEventListener?.("abort", _0x511224);
    _0x1bde40 = globalThis.setTimeout(() => _0x291643(new Error("video thumbnail metadata timed out")), _0x45c2ff);
  });
}
function seekVideo(element_3cee9e, _0x2c4cc1, _0x5d64ab) {
  const _0x5eec60 = Math.max(0, Number(_0x2c4cc1) || 0);
  if (Math.abs((Number(element_3cee9e?.currentTime) || 0) - _0x5eec60) <= 0.02 && Number(element_3cee9e?.readyState || 0) >= 2 && element_3cee9e?.seeking !== true) {
    return Promise.resolve(true);
  }
  return new Promise((_0x50d324, _0x558dfb) => {
    let _0x4a9d33 = false;
    let _0x567b32 = null;
    const _0x421d56 = () => {
      element_3cee9e.removeEventListener?.("seeked", _0x39d23c);
      element_3cee9e.removeEventListener?.("timeupdate", _0x39d23c);
      element_3cee9e.removeEventListener?.("error", _0x5b6fdf);
      element_3cee9e.removeEventListener?.("abort", _0x5b6fdf);
      if (_0x567b32) {
        globalThis.clearTimeout(_0x567b32);
      }
    };
    const _0x10d3a0 = _0x277b90 => {
      if (_0x4a9d33) {
        return;
      }
      _0x4a9d33 = true;
      _0x421d56();
      if (_0x277b90) {
        _0x558dfb(_0x277b90);
      } else {
        _0x50d324(true);
      }
    };
    const _0x39d23c = () => {
      if (element_3cee9e?.seeking !== true) {
        _0x10d3a0();
      }
    };
    const _0x5b6fdf = () => _0x10d3a0(new Error("video thumbnail seek failed"));
    element_3cee9e.addEventListener?.("seeked", _0x39d23c);
    element_3cee9e.addEventListener?.("timeupdate", _0x39d23c);
    element_3cee9e.addEventListener?.("error", _0x5b6fdf);
    element_3cee9e.addEventListener?.("abort", _0x5b6fdf);
    _0x567b32 = globalThis.setTimeout(() => _0x10d3a0(new Error("video thumbnail seek timed out")), _0x5d64ab);
    try {
      element_3cee9e.currentTime = _0x5eec60;
    } catch (error_32cca3) {
      _0x10d3a0(error_32cca3 instanceof Error ? error_32cca3 : new Error(String(error_32cca3)));
    }
  });
}
export async function extractClientVideoTimelineFrameUrls({
  src: _0x199e86,
  count: _0xad698b,
  isCurrent = () => true,
  documentRef = globalThis.document,
  attachMediaSource = attachMediaElementPlaybackSource,
  waitForFrame = waitForVideoFrame,
  onDuration: _0x231a5f
} = {}) {
  const text = normalizeText(_0x199e86);
  const _0x25bbfb = Math.max(1, Math.trunc(Number(_0xad698b) || 0));
  if (!text || !documentRef?.createElement) {
    return [];
  }
  const element = documentRef.createElement("video");
  element.muted = true;
  element.playsInline = true;
  element.preload = "auto";
  element.crossOrigin = "anonymous";
  element.setAttribute?.("aria-hidden", "true");
  if (element.style) {
    element.style.position = "fixed";
    element.style.left = "-10000px";
    element.style.top = "-10000px";
    element.style.width = "1px";
    element.style.height = "1px";
    element.style.opacity = "0";
    element.style.pointerEvents = "none";
  }
  documentRef.body?.appendChild?.(element);
  let _0x4116ea = null;
  try {
    await attachMediaSource(element, text, {
      preload: "auto"
    });
    if (!getVideoSource(element)) {
      throw new Error("video thumbnail source is empty");
    }
    await waitForLoadedMetadata(element, THUMB_METADATA_TIMEOUT_MS);
    if (!isCurrent()) {
      return [];
    }
    const _0x3cfbcf = await waitForFrame(element, {
      timeoutMs: 5000
    });
    if (!_0x3cfbcf) {
      throw new Error("video thumbnail frame timed out");
    }
    const _0x4fd911 = Number(element.duration);
    if (!Number.isFinite(_0x4fd911) || _0x4fd911 <= 0) {
      throw new Error("video thumbnail duration is unavailable");
    }
    if (!isCurrent()) {
      return [];
    }
    _0x231a5f?.(_0x4fd911);
    const _0x489940 = Math.max(1, Number(element.videoWidth) || 1);
    const _0x57817a = Math.max(1, Number(element.videoHeight) || 1);
    const _0x41eb55 = 44;
    const _0x44e10f = Math.max(1, Math.min(240, Math.round(_0x489940 / _0x57817a * _0x41eb55)));
    _0x4116ea = documentRef.createElement("canvas");
    _0x4116ea.width = _0x44e10f;
    _0x4116ea.height = _0x41eb55;
    const _0xd28665 = _0x4116ea.getContext?.("2d", {
      willReadFrequently: false
    });
    if (!_0xd28665) {
      throw new Error("video thumbnail canvas is unavailable");
    }
    const _0x1c3c9b = [];
    for (let _0x4032ce = 0; _0x4032ce < _0x25bbfb; _0x4032ce += 1) {
      if (!isCurrent()) {
        return [];
      }
      const _0x13c2ce = Math.min(Math.max(0, _0x4fd911 - 0.05), (_0x4032ce + 0.5) / _0x25bbfb * _0x4fd911);
      await seekVideo(element, _0x13c2ce, THUMB_SEEK_TIMEOUT_MS);
      const _0x22057f = await waitForFrame(element, {
        timeoutMs: 1800
      });
      if (!_0x22057f) {
        throw new Error("video thumbnail frame timed out after seek");
      }
      _0xd28665.clearRect(0, 0, _0x44e10f, _0x41eb55);
      _0xd28665.drawImage(element, 0, 0, _0x44e10f, _0x41eb55);
      const _0x12366a = _0x4116ea.toDataURL("image/jpeg", 0.72);
      if (!_0x12366a) {
        throw new Error("video thumbnail export returned no data");
      }
      _0x1c3c9b.push(_0x12366a);
    }
    return _0x1c3c9b;
  } finally {
    try {
      element.pause?.();
      element.removeAttribute?.("src");
      element.load?.();
    } catch {}
    element.remove?.();
    if (_0x4116ea) {
      _0x4116ea.width = _0x4116ea.height = 0;
    }
  }
}
export async function renderVideoTimelineThumbnails({
  src: _0x3c2d89,
  posterUrl: _0x4012d5,
  thumbs: _0x30a480,
  isCurrent = () => true,
  extractServerFrames = extractStoryboardVideoFramesFromServer,
  extractClientFrames = extractClientVideoTimelineFrameUrls,
  onDuration: _0x431faf
} = {}) {
  const _0x5709b5 = Array.isArray(_0x30a480) ? _0x30a480 : [];
  const text = normalizeText(_0x3c2d89);
  const text2 = normalizeText(_0x4012d5);
  const _0x53aa96 = [];
  if (!_0x5709b5.length) {
    return {
      source: "empty",
      errors: _0x53aa96
    };
  }
  if (!isCurrent()) {
    return {
      source: "cancelled",
      errors: _0x53aa96
    };
  }
  if (text2) {
    paintVideoTimelineThumbnailUrls(_0x5709b5, [text2], "poster");
  } else {
    setThumbState(_0x5709b5, "loading");
  }
  if (!text) {
    setThumbState(_0x5709b5, text2 ? "poster" : "failed");
    return {
      source: text2 ? "poster" : "empty",
      errors: _0x53aa96
    };
  }
  for (const _0x4e82d9 of _0x5709b5) {
    _0x4e82d9?.setAttribute?.("aria-busy", "true");
  }
  try {
    const serverFrames = await extractServerFrames(text, {
      maxFrames: _0x5709b5.length,
      exactCount: true
    });
    if (!isCurrent()) {
      return {
        source: "cancelled",
        errors: _0x53aa96
      };
    }
    const _0x253db8 = (Array.isArray(serverFrames?.frames) ? serverFrames.frames : []).map(resolveFrameUrl).filter(Boolean);
    if (!_0x253db8.length) {
      throw new Error("server returned no video thumbnails");
    }
    const _0x2492c6 = Number(serverFrames?.duration);
    if (Number.isFinite(_0x2492c6) && _0x2492c6 > 0) {
      _0x431faf?.(_0x2492c6);
    }
    paintVideoTimelineThumbnailUrls(_0x5709b5, _0x253db8, "server");
    return {
      source: "server",
      errors: _0x53aa96
    };
  } catch (error_5437ce) {
    _0x53aa96.push(error_5437ce instanceof Error ? error_5437ce : new Error(String(error_5437ce)));
  }
  if (!isCurrent()) {
    return {
      source: "cancelled",
      errors: _0x53aa96
    };
  }
  try {
    const clientFrames = await extractClientFrames({
      src: text,
      count: _0x5709b5.length,
      isCurrent: isCurrent,
      onDuration: _0x509796 => {
        if (isCurrent()) {
          _0x431faf?.(_0x509796);
        }
      }
    });
    if (!isCurrent()) {
      return {
        source: "cancelled",
        errors: _0x53aa96
      };
    }
    if (!Array.isArray(clientFrames) || !clientFrames.some(Boolean)) {
      throw new Error("browser returned no video thumbnails");
    }
    paintVideoTimelineThumbnailUrls(_0x5709b5, clientFrames, "client");
    return {
      source: "client",
      errors: _0x53aa96
    };
  } catch (error_33446c) {
    _0x53aa96.push(error_33446c instanceof Error ? error_33446c : new Error(String(error_33446c)));
  }
  if (!isCurrent()) {
    return {
      source: "cancelled",
      errors: _0x53aa96
    };
  }
  setThumbState(_0x5709b5, text2 ? "poster" : "failed");
  return {
    source: text2 ? "poster" : "empty",
    errors: _0x53aa96
  };
}
