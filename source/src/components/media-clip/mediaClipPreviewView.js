import { t } from "../../i18n/index.js";
import { resolveMediaClipDimensions } from "./mediaClipState.js";
import { resolveMediaClipAudioUrl, resolveMediaClipImageUrl } from "./mediaClipSourceResolver.js";
import { setMediaElementSource } from "./mediaClipMediaElement.js";
import { normalizeText, stopPointer, toNumber } from "./mediaClipUtils.js";
import { makeButton } from "./mediaClipViewUtils.js";
function mediaClipText(_0x35597f, _0x93c7b1 = {}) {
  return t("mediaClip." + _0x35597f, _0x93c7b1);
}
export function renderPreviewPanel(_0x2c85ba) {
  const element = document.createElement("div");
  element.className = "media-clip-preview-panel";
  const element_242b27 = _0x2c85ba._renderPreview();
  const element_5d7070 = makeButton("media-clip-close", mediaClipText("preview.collapse"), "×");
  element_5d7070.addEventListener("click", _0x1ebdb6 => {
    stopPointer(_0x1ebdb6);
    _0x2c85ba._setExpanded(false);
  });
  element_242b27.appendChild(element_5d7070);
  element.append(element_242b27);
  _0x2c85ba._syncPreviewPanelLayout(element, element_242b27);
  return element;
}
export function getPreviewLayoutTokens() {
  return ["is-landscape", "is-portrait", "is-tall-portrait"];
}
export function getPreviewVideoLayoutClasses(_0x49ea8c = {}) {
  const mediaClipDimensions = resolveMediaClipDimensions(_0x49ea8c);
  const _0x5b7c67 = Math.max(1, toNumber(mediaClipDimensions.width, 1));
  const _0x479d2c = Math.max(1, toNumber(mediaClipDimensions.height, 1));
  const _0xe63743 = _0x5b7c67 / _0x479d2c;
  if (_0xe63743 < 1) {
    if (_0xe63743 <= 0.65) {
      return ["is-portrait", "is-tall-portrait"];
    } else {
      return ["is-portrait"];
    }
  }
  return ["is-landscape"];
}
export function syncPreviewPanelLayout(_0x281952, element_ed1bff, element_585e28) {
  if (!element_ed1bff?.classList || !element_585e28?.classList) {
    return;
  }
  _0x281952._previewLayoutTokens().forEach(_0x3c4ff4 => {
    element_ed1bff.classList.remove(_0x3c4ff4);
  });
  _0x281952._previewLayoutTokens().forEach(_0x4c1d0a => {
    if (element_585e28.classList.contains(_0x4c1d0a)) {
      element_ed1bff.classList.add(_0x4c1d0a);
    }
  });
  const _0x153b13 = element_585e28.style?.getPropertyValue?.("--media-clip-preview-aspect-ratio");
  if (_0x153b13) {
    element_ed1bff.style?.setProperty?.("--media-clip-preview-aspect-ratio", _0x153b13);
  }
}
export function applyPreviewVideoLayout(_0x2d9548, element_45d746, _0x58432b = {}) {
  if (!element_45d746?.classList) {
    return;
  }
  const mediaClipDimensions = resolveMediaClipDimensions(_0x58432b);
  const _0x267340 = Math.max(1, toNumber(mediaClipDimensions.width, 1));
  const _0x2cade0 = Math.max(1, toNumber(mediaClipDimensions.height, 1));
  _0x2d9548._previewLayoutTokens().forEach(_0x5d65b2 => {
    element_45d746.classList.remove(_0x5d65b2);
  });
  _0x2d9548._previewVideoLayoutClasses(_0x58432b).forEach(_0x3d61e3 => {
    element_45d746.classList.add(_0x3d61e3);
  });
  element_45d746.style?.setProperty?.("--media-clip-preview-aspect-ratio", _0x267340 + " / " + _0x2cade0);
  _0x2d9548._syncPreviewPanelLayout(element_45d746.closest?.(".media-clip-preview-panel") || element_45d746.parentElement, element_45d746);
}
export function syncPreviewVideoLayoutFromElement(_0x546d8c, _0x22589f = _0x546d8c._videoPreview) {
  const _0x2b0941 = toNumber(_0x22589f?.videoWidth, 0);
  const _0x2b709b = toNumber(_0x22589f?.videoHeight, 0);
  if (!(_0x2b0941 > 0) || !(_0x2b709b > 0)) {
    return;
  }
  _0x546d8c._applyPreviewVideoLayout(_0x22589f.parentElement, {
    width: _0x2b0941,
    height: _0x2b709b
  });
}
export function showPreviewImage(_0x3e67d4, _0x460a60 = {}, _0x4b0715 = "") {
  const _0x1eef32 = _0x3e67d4._ensurePreviewImageElement();
  const text = normalizeText(_0x4b0715) || resolveMediaClipImageUrl(_0x460a60);
  if (!_0x1eef32 || !text) {
    return false;
  }
  _0x3e67d4._previewVisualKind = "image";
  try {
    _0x3e67d4._videoPreview?.pause?.();
  } catch {}
  if (_0x3e67d4._videoPreview) {
    _0x3e67d4._videoPreview.hidden = true;
  }
  _0x1eef32.hidden = false;
  if (_0x1eef32.getAttribute?.("src") !== text) {
    _0x1eef32.src = text;
  }
  _0x3e67d4._applyPreviewVideoLayout(_0x1eef32.parentElement, _0x460a60);
  _0x3e67d4._updatePreviewControls();
  return true;
}
export function clearPreviewVideoFallback(_0x1af2a4) {
  const parentElement = _0x1af2a4._videoPreview?.parentElement || _0x1af2a4.el?.querySelector?.(".media-clip-preview");
  parentElement?.querySelectorAll?.(".media-clip-video-fallback")?.forEach(_0x12d3dd => {
    _0x12d3dd.remove?.();
  });
}
export function showPreviewVideo(_0x2b86ea, _0x18474b = {}) {
  _0x2b86ea._previewVisualKind = "video";
  _0x2b86ea._clearPreviewVideoFallback();
  if (_0x2b86ea._imagePreview) {
    _0x2b86ea._imagePreview.hidden = true;
  }
  if (_0x2b86ea._videoPreview) {
    _0x2b86ea._videoPreview.hidden = false;
  }
  _0x2b86ea._applyPreviewVideoLayout(_0x2b86ea._videoPreview?.parentElement, _0x18474b);
}
export function ensurePreviewVideoElement(_0x537c1a) {
  if (_0x537c1a._videoPreview) {
    return _0x537c1a._videoPreview;
  }
  const element = document.createElement("video");
  element.className = "media-clip-video-preview";
  element.preload = "auto";
  element.controls = false;
  element.removeAttribute("controls");
  element.muted = true;
  element.defaultMuted = true;
  element.playsInline = true;
  element.disablePictureInPicture = true;
  element.setAttribute("controlsList", "nodownload nofullscreen noremoteplayback");
  const _0x367e32 = () => {
    _0x537c1a._syncPreviewVideoLayoutFromElement(element);
    _0x537c1a._applyPendingVideoSourceSeek(element);
    if (element.__mediaClipPendingSourceSeek || element.__mediaClipWaitingSourceSeek) {
      return;
    }
    if (_0x537c1a._playing) {
      try {
        element.play?.()?.catch?.(() => {});
      } catch {}
      return;
    }
    const _0x32ea3f = _0x537c1a._resolveVideoPreviewSeekTarget();
    _0x537c1a._syncPreviewTime("video", _0x32ea3f, {
      immediate: true
    });
  };
  element.addEventListener("loadedmetadata", _0x367e32);
  element.addEventListener("loadeddata", _0x367e32);
  element.addEventListener("canplay", _0x367e32);
  element.addEventListener("error", () => {
    const __mediaClipFallbackHost = element.__mediaClipFallbackHost;
    const text = normalizeText(element.__mediaClipPosterUrl);
    if (__mediaClipFallbackHost && text && !__mediaClipFallbackHost.querySelector(".media-clip-video-fallback")) {
      __mediaClipFallbackHost.appendChild(_0x537c1a._renderVideoFallback(text));
    }
  });
  _0x537c1a._videoPreview = element;
  return element;
}
export function ensurePreviewImageElement(_0xeea641) {
  if (_0xeea641._imagePreview) {
    return _0xeea641._imagePreview;
  }
  const element = document.createElement("img");
  element.className = "media-clip-image-preview";
  element.alt = "";
  element.draggable = false;
  element.hidden = true;
  element.addEventListener("load", () => {
    _0xeea641._applyPreviewVideoLayout(element.parentElement, {
      width: element.naturalWidth,
      height: element.naturalHeight
    });
  });
  _0xeea641._imagePreview = element;
  return element;
}
export function ensurePreviewAudioElement(_0x1eeca1) {
  if (_0x1eeca1._audioPreview) {
    return _0x1eeca1._audioPreview;
  }
  const element = document.createElement("audio");
  element.className = "media-clip-audio-element";
  element.controls = false;
  element.removeAttribute("controls");
  element.preload = "metadata";
  element.addEventListener("loadedmetadata", () => {
    const _0x41c8f3 = _0x1eeca1._audioSourceSecForPlayhead(_0x1eeca1._playheadSec || 0);
    _0x1eeca1._syncPreviewTime("audio", _0x41c8f3, {
      immediate: true
    });
  });
  _0x1eeca1._audioPreview = element;
  return element;
}
export function renderPreviewControls(_0x3f8822) {
  const element = document.createElement("div");
  element.className = "media-clip-preview-controls";
  const element2 = document.createElement("button");
  element2.type = "button";
  element2.className = "media-clip-preview-play";
  element2.addEventListener("click", _0x2cf365 => _0x3f8822._togglePreviewPlayback(_0x2cf365));
  const element3 = document.createElement("span");
  element3.className = "media-clip-preview-time";
  _0x3f8822._previewPlayButton = element2;
  _0x3f8822._previewTimeLabel = element3;
  element.append(element2, element3);
  _0x3f8822._updatePreviewControls();
  return element;
}
export function renderPreview(_0x1449c6) {
  const element = document.createElement("div");
  element.className = "media-clip-preview";
  _0x1449c6._previewPlayButton = null;
  _0x1449c6._previewTimeLabel = null;
  const video = _0x1449c6._mediaClip.tracks.video;
  const audio = _0x1449c6._mediaClip.tracks.audio;
  if (video) {
    const _0x39fd1f = _0x1449c6._getVideoPreviewContextAtTimelineSec(_0x1449c6._playheadSec || 0);
    const url = _0x39fd1f.url;
    const posterUrl = _0x39fd1f.posterUrl;
    _0x1449c6._applyPreviewVideoLayout(element, _0x39fd1f.source);
    if (!url) {
      _0x1449c6._disposePreviewMedia("video");
      element.appendChild(_0x1449c6._renderVideoFallback(posterUrl));
      return element;
    }
    const element_11eb0f = _0x1449c6._ensurePreviewVideoElement();
    const _0x1a8d81 = _0x1449c6._ensurePreviewImageElement();
    element_11eb0f.__mediaClipFallbackHost = element;
    element_11eb0f.__mediaClipPosterUrl = posterUrl;
    if (posterUrl) {
      element_11eb0f.poster = posterUrl;
    } else {
      element_11eb0f.removeAttribute("poster");
    }
    if (_0x39fd1f.clipKind !== "image") {
      if (setMediaElementSource(element_11eb0f, url)) {
        _0x1449c6._resetPreviewSeekState("video");
      }
      _0x1449c6._previewVideoSrc = url;
    }
    const _0x21198d = audio ? _0x1449c6._getAudioClipContextAtTimelineSec(_0x1449c6._playheadSec || 0) : null;
    const url2 = _0x21198d?.url || "";
    if (audio) {
      const _0x3f86bf = _0x1449c6._ensurePreviewAudioElement();
      if (setMediaElementSource(_0x3f86bf, url2)) {
        _0x1449c6._resetPreviewSeekState("audio");
      }
      _0x1449c6._previewAudioSrc = url2;
      element_11eb0f.muted = true;
      element.appendChild(_0x3f86bf);
    } else {
      element_11eb0f.muted = false;
      _0x1449c6._disposePreviewMedia("audio");
    }
    element.appendChild(_0x1a8d81);
    element.appendChild(element_11eb0f);
    if (_0x39fd1f.clipKind === "image") {
      _0x1449c6._showPreviewImage(_0x39fd1f.source, url);
    } else {
      _0x1449c6._showPreviewVideo(_0x39fd1f.source);
      _0x1449c6._syncPreviewTime("video", _0x39fd1f.sourceSec, {
        immediate: true
      });
    }
    element.appendChild(_0x1449c6._renderPreviewControls());
  } else {
    _0x1449c6._disposePreviewMedia("video");
    const element2 = document.createElement("div");
    element2.className = "media-clip-audio-preview";
    element2.textContent = mediaClipText("preview.audioClip");
    const _0x1a4587 = _0x1449c6._ensurePreviewAudioElement();
    const _0x578f51 = _0x1449c6._getAudioClipContextAtTimelineSec(_0x1449c6._playheadSec || 0);
    const url = _0x578f51?.url || resolveMediaClipAudioUrl(_0x1449c6._sources.audio);
    if (setMediaElementSource(_0x1a4587, url)) {
      _0x1449c6._resetPreviewSeekState("audio");
    }
    _0x1449c6._previewAudioSrc = url;
    element2.appendChild(_0x1a4587);
    element.appendChild(element2);
    if (audio) {
      _0x1449c6._syncPreviewTime("audio", _0x1449c6._audioSourceSecForPlayhead(_0x1449c6._playheadSec || 0), {
        immediate: true
      });
    }
    element.appendChild(_0x1449c6._renderPreviewControls());
  }
  return element;
}
export function renderVideoFallback(_0x36f62e = "") {
  const text = normalizeText(_0x36f62e);
  if (text) {
    const element = document.createElement("img");
    element.className = "media-clip-video-fallback";
    element.src = text;
    element.alt = "";
    element.draggable = false;
    return element;
  }
  const element = document.createElement("div");
  element.className = "media-clip-video-fallback is-empty";
  return element;
}
