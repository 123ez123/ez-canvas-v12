import { attachMediaElementPlaybackSource, clearDesktopMediaPlaybackSourceMetadata } from "../../services/desktopMediaBlobSource.js";
import { hasPresentedVideoFrame, resetVideoFramePresentation, watchVideoFramePresentation } from "../../services/videoFramePresentation.js";
import { claimVideoPlaybackOwnership, detachVideoPlaybackRecovery } from "./mediaPlaybackRecovery.js";
import { resolveCanvasVideoUrl } from "../../services/canvasMediaLocalService.js";
import { localPathToUrl } from "../../utils/localMediaPath.js";
function normalizeSource(_0x22616f) {
  const _0x4e77b4 = String(_0x22616f || "").trim();
  if (!_0x4e77b4) {
    return "";
  }
  const _0x3cd7fb = localPathToUrl(_0x4e77b4);
  return _0x3cd7fb || _0x4e77b4;
}
function comparableSource(_0x488a1b) {
  const source = normalizeSource(_0x488a1b);
  if (!source) {
    return "";
  }
  try {
    return new URL(source, globalThis.location?.href || globalThis.window?.location?.href).href;
  } catch {
    return source;
  }
}
export function resolveSourceVideoFullscreenSources(_0x5a95c3 = {}, _0x43bfe0 = "") {
  const source = normalizeSource(_0x43bfe0 || resolveCanvasVideoUrl(_0x5a95c3));
  const _0x440225 = comparableSource(source);
  const _0x134277 = [_0x5a95c3?.originalLocalPath, _0x5a95c3?.localPath, _0x5a95c3?.videoLocalPath, _0x5a95c3?.sourceLocalPath];
  let _0x1cdebb = "";
  for (const _0x5250e4 of _0x134277) {
    const source2 = normalizeSource(_0x5250e4);
    if (!source2 || comparableSource(source2) === _0x440225) {
      continue;
    }
    _0x1cdebb = source2;
    break;
  }
  return {
    previewUrl: source,
    highResolutionUrl: _0x1cdebb
  };
}
function setPlaybackTime(_0x160f8b, _0x457823) {
  const _0x3a8cb0 = Math.max(0, Number(_0x457823 || 0));
  try {
    const _0x3f6762 = Number(_0x160f8b?.duration || 0);
    _0x160f8b.currentTime = Number.isFinite(_0x3f6762) && _0x3f6762 > 0 ? Math.min(_0x3a8cb0, Math.max(0, _0x3f6762 - 0.001)) : _0x3a8cb0;
  } catch {}
}
function requestExclusivePlayback(_0x4bce9c, _0x26b0b8) {
  if (!_0x4bce9c) {
    return false;
  }
  if (!claimVideoPlaybackOwnership(_0x4bce9c, {
    label: _0x26b0b8,
    minBufferAhead: 0.5,
    readyTimeoutMs: 350,
    recoveryDebounceMs: 150,
    recoveryCooldownMs: 500,
    shouldRecover: () => _0x4bce9c.isConnected !== false && !_0x4bce9c.paused
  })) {
    return false;
  }
  try {
    const _0x92d5ea = _0x4bce9c.play?.();
    _0x92d5ea?.catch?.(() => {});
  } catch {}
  return true;
}
export function openSourceVideoFullscreenPreview({
  nodeData = {},
  previewUrl = "",
  previewPlaybackUrl = "",
  currentTime = 0,
  muted = true,
  loop = false,
  documentObject = globalThis.document,
  attachSource = attachMediaElementPlaybackSource,
  watchFrame = watchVideoFramePresentation,
  hasPresentedFrame = hasPresentedVideoFrame,
  resetFrame = resetVideoFramePresentation
} = {}) {
  const sourceVideoFullscreenSources = resolveSourceVideoFullscreenSources(nodeData, previewUrl);
  if (!sourceVideoFullscreenSources.previewUrl || !documentObject?.body) {
    return null;
  }
  const element = documentObject.createElement("div");
  element.classList.add("source-video-fullscreen-overlay", "is-loading");
  let _0x5b6c4c = false;
  const element2 = documentObject.createElement("div");
  element2.classList.add("source-video-fullscreen-stage");
  const element3 = documentObject.createElement("video");
  element3.classList.add("source-video-fullscreen-media", "is-active");
  element3.controls = true;
  element3.loop = loop === true;
  element3.muted = !!muted;
  element3.playsInline = true;
  element3.preload = "auto";
  setPlaybackTime(element3, currentTime);
  element3.addEventListener?.("loadedmetadata", () => {
    setPlaybackTime(element3, currentTime);
  });
  const _0x110454 = () => {
    if (_0x5b6c4c) {
      return;
    }
    element.classList.remove("is-loading", "is-error");
  };
  const error_18ee03 = () => {
    if (_0x5b6c4c) {
      return;
    }
    element.classList.remove("is-loading");
    element.classList.add("is-error");
  };
  const _0x13b95e = () => _0x110454();
  let _0x51c09d = false;
  const _0x12023a = () => {
    if (!_0x5b6c4c && !_0x51c09d && normalizeSource(previewPlaybackUrl)) {
      _0x51c09d = true;
      element.classList.add("is-loading");
      element.classList.remove("is-error");
      _0x3ed16e(element3);
      _0x6afda1("").catch(error_18ee03);
      return;
    }
    error_18ee03();
  };
  element3.addEventListener?.("loadeddata", _0x13b95e);
  element3.addEventListener?.("canplay", _0x13b95e);
  element3.addEventListener?.("playing", _0x13b95e);
  element3.addEventListener?.("error", _0x12023a);
  let element_c7f64e = null;
  if (sourceVideoFullscreenSources.highResolutionUrl) {
    element_c7f64e = documentObject.createElement("video");
    element_c7f64e.classList.add("source-video-fullscreen-media");
    element_c7f64e.controls = false;
    element_c7f64e.loop = loop === true;
    element_c7f64e.muted = !!muted;
    element_c7f64e.playsInline = true;
    element_c7f64e.preload = "auto";
    setPlaybackTime(element_c7f64e, currentTime);
    element2.appendChild(element_c7f64e);
  }
  element2.appendChild(element3);
  element.appendChild(element2);
  documentObject.body.appendChild(element);
  const _0x3ed16e = element_168e6a => {
    if (!element_168e6a) {
      return;
    }
    clearDesktopMediaPlaybackSourceMetadata(element_168e6a);
    element_168e6a.removeAttribute?.("src");
    try {
      element_168e6a.load?.();
    } catch {}
  };
  const _0x34ba67 = () => {
    if (_0x5b6c4c) {
      return;
    }
    _0x5b6c4c = true;
    try {
      element3.pause?.();
    } catch {}
    try {
      element_c7f64e?.pause?.();
    } catch {}
    detachVideoPlaybackRecovery(element3);
    detachVideoPlaybackRecovery(element_c7f64e);
    resetFrame(element_c7f64e);
    element3.removeEventListener?.("loadeddata", _0x13b95e);
    element3.removeEventListener?.("canplay", _0x13b95e);
    element3.removeEventListener?.("playing", _0x13b95e);
    element3.removeEventListener?.("error", _0x12023a);
    _0x3ed16e(element3);
    _0x3ed16e(element_c7f64e);
    documentObject.removeEventListener?.("keydown", _0x197dfd, true);
    element.remove?.();
  };
  const _0x197dfd = event => {
    if (event?.key !== "Escape") {
      return;
    }
    event.preventDefault?.();
    event.stopPropagation?.();
    _0x34ba67();
  };
  element.addEventListener("click", _0x252cad => {
    if (_0x252cad.target === element) {
      _0x34ba67();
    }
  });
  documentObject.addEventListener?.("keydown", _0x197dfd, true);
  function _0x6afda1(_0x3c8f3d = "") {
    const source = normalizeSource(_0x3c8f3d);
    return Promise.resolve(attachSource(element3, sourceVideoFullscreenSources.previewUrl, {
      ...(source ? {
        playbackUrl: source
      } : {}),
      preload: "auto",
      load: true,
      shouldAssign: () => !_0x5b6c4c
    })).then(() => {
      if (_0x5b6c4c) {
        return false;
      }
      setPlaybackTime(element3, currentTime);
      requestExclusivePlayback(element3, "source-video:fullscreen:preview");
      return true;
    });
  }
  _0x6afda1(previewPlaybackUrl).catch(() => {
    if (_0x5b6c4c) {
      return;
    }
    if (!_0x51c09d && normalizeSource(previewPlaybackUrl)) {
      _0x51c09d = true;
      _0x3ed16e(element3);
      _0x6afda1("").catch(error_18ee03);
      return;
    }
    error_18ee03();
  });
  if (element_c7f64e) {
    const element_49e12c = element_c7f64e;
    let _0x2cb8a1 = false;
    const _0x9005c6 = () => {
      if (_0x5b6c4c || !hasPresentedFrame(element_49e12c, sourceVideoFullscreenSources.highResolutionUrl)) {
        return;
      }
      const _0x2928d4 = Number(element3.currentTime || 0);
      const _0x3c007e = Number(element_49e12c.currentTime || 0);
      if (Math.abs(_0x2928d4 - _0x3c007e) > 0.25) {
        resetFrame(element_49e12c);
        setPlaybackTime(element_49e12c, _0x2928d4);
        watchFrame(element_49e12c, _0x9005c6);
        return;
      }
      const _0x4edaab = element3.paused === false;
      element_49e12c.controls = true;
      element_49e12c.muted = element3.muted;
      element_49e12c.classList.add("is-active");
      element3.classList.remove("is-active");
      if (_0x4edaab) {
        requestExclusivePlayback(element_49e12c, "source-video:fullscreen:original");
      }
      try {
        element3.pause?.();
      } catch {}
    };
    const _0x3fa37e = () => {
      _0x2cb8a1 = watchFrame(element_49e12c, _0x9005c6) || _0x2cb8a1;
    };
    element_49e12c.addEventListener?.("loadedmetadata", () => {
      setPlaybackTime(element_49e12c, element3.currentTime || currentTime);
    });
    Promise.resolve(attachSource(element_49e12c, sourceVideoFullscreenSources.highResolutionUrl, {
      preload: "auto",
      load: true,
      onSourceAssigned: _0x3fa37e,
      shouldAssign: () => !_0x5b6c4c
    })).then(() => {
      if (_0x5b6c4c) {
        return;
      }
      if (!_0x2cb8a1) {
        _0x3fa37e();
      }
    }).catch(() => {});
  }
  return {
    overlay: element,
    stage: element2,
    previewVideo: element3,
    highResolutionVideo: element_c7f64e,
    close: _0x34ba67,
    sources: sourceVideoFullscreenSources
  };
}
