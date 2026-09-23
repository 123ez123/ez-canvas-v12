import { localPathToUrl } from "../../utils/localMediaPath.js";
import { syncPersonReplacementVideoStageFrame } from "./personReplacementVideoPresentation.js";
import { resolvePersonReplacementSourcePlaybackRef } from "./personReplacementSourcePlayback.js";
function normalizeText(_0x50704d) {
  return String(_0x50704d ?? "").trim();
}
function normalizeMediaUrl(_0x29c86f) {
  const text = normalizeText(_0x29c86f);
  if (!text) {
    return "";
  }
  return localPathToUrl(text) || text;
}
export function createPersonReplacementShotCutPreviewMediaController({
  session: _0x2d09c5,
  getRoot = () => null,
  getProject = () => ({}),
  getSelectedShot = () => null,
  createVideoPlayback = () => null,
  documentObject = globalThis.document,
  isDestroyed = () => false
} = {}) {
  if (!_0x2d09c5?.workspaceState) {
    throw new TypeError("Shot cut preview media requires a session.");
  }
  const workspaceState = _0x2d09c5.workspaceState;
  let _0x1e711e = null;
  let _0x1ae5ba = null;
  const _0x499c94 = _0x5f5f85 => {
    const text = normalizeText(_0x5f5f85);
    if (!text) {
      return "";
    }
    const project = getProject();
    const _0x2c09eb = project.sources.find(_0x3c2a09 => _0x3c2a09.id === text);
    const _0x2d270 = project.shots.find(_0x558795 => _0x558795.sourceId === text);
    return normalizeMediaUrl(resolvePersonReplacementSourcePlaybackRef({
      runtimePreviewRef: project.sourcePreviewRefs?.[text],
      source: _0x2c09eb,
      sourceShot: _0x2d270
    }));
  };
  const _0x4a2299 = () => _0x2d09c5.clearBufferedWarmup();
  const _0x22f260 = (element_133c61, _0x4f2afb) => {
    _0x4a2299();
    if (!element_133c61) {
      return false;
    }
    const _0x34bc6e = Math.max(0, Number(_0x4f2afb) || 0);
    const _0x5d863e = () => {
      _0x4a2299();
      try {
        if (!Number.isFinite(Number(element_133c61.currentTime)) || Math.abs(Number(element_133c61.currentTime) - _0x34bc6e) > 0.02) {
          element_133c61.currentTime = _0x34bc6e;
        }
      } catch {}
    };
    if (Number(element_133c61.readyState) >= 1) {
      _0x5d863e();
      return true;
    }
    element_133c61.addEventListener?.("loadedmetadata", _0x5d863e, {
      once: true
    });
    workspaceState.bufferedWarmupCleanup = () => {
      element_133c61.removeEventListener?.("loadedmetadata", _0x5d863e);
    };
    return true;
  };
  const _0x288ac6 = () => _0x2d09c5.releasePreviewBuffer();
  const _0x192538 = () => {
    const _0x18285d = getRoot()?.querySelector?.("[data-person-replacement-shot-cut-video]");
    if (!_0x18285d) {
      return false;
    }
    const text = normalizeText(_0x18285d.dataset?.sourceId);
    const text2 = normalizeText(_0x18285d.dataset?.personReplacementShotCutMediaRef || _0x499c94(text));
    if (!text || !text2) {
      return false;
    }
    workspaceState.bufferedVideo = _0x18285d;
    workspaceState.bufferedSourceId = text;
    workspaceState.bufferedMediaRef = text2;
    _0x2d09c5.attachPreviewBuffer(_0x18285d);
    try {
      _0x18285d.remove?.();
    } catch {}
    return true;
  };
  const _0xa0a188 = () => {
    const _0x3be7ee = getRoot()?.querySelector?.("[data-person-replacement-shot-cut-video]");
    if (!_0x3be7ee || !workspaceState.bufferedVideo) {
      return null;
    }
    const text = normalizeText(_0x3be7ee.dataset?.sourceId);
    const _0x29324b = _0x499c94(text);
    if (!text || !_0x29324b || text !== workspaceState.bufferedSourceId || _0x29324b !== workspaceState.bufferedMediaRef || typeof _0x3be7ee.replaceWith !== "function") {
      _0x288ac6();
      return null;
    }
    const bufferedVideo = workspaceState.bufferedVideo;
    bufferedVideo.preload = "auto";
    bufferedVideo.playsInline = true;
    bufferedVideo.muted = !workspaceState.soundEnabled;
    bufferedVideo.dataset.sourceId = text;
    bufferedVideo.setAttribute?.("aria-label", "镜头切口预览");
    bufferedVideo.setAttribute?.("preload", "auto");
    bufferedVideo.setAttribute?.("playsinline", "");
    bufferedVideo.setAttribute?.("data-person-replacement-shot-cut-video", "");
    bufferedVideo.setAttribute?.("data-source-id", text);
    bufferedVideo.removeAttribute?.("aria-hidden");
    const _0x346f74 = _0x3be7ee.getAttribute?.("poster");
    if (_0x346f74) {
      bufferedVideo.setAttribute?.("poster", _0x346f74);
    } else {
      bufferedVideo.removeAttribute?.("poster");
    }
    _0x3be7ee.replaceWith(bufferedVideo);
    syncPersonReplacementVideoStageFrame(bufferedVideo);
    return bufferedVideo;
  };
  const _0x5f44e5 = (element_322fc1, _0xcf43bf, _0x3aaf14) => {
    const text = normalizeText(_0xcf43bf);
    const mediaUrl = normalizeMediaUrl(_0x3aaf14);
    if (!element_322fc1 || !text || !mediaUrl) {
      return false;
    }
    const project = getProject();
    element_322fc1.dataset.sourceId = text;
    element_322fc1.dataset.personReplacementShotCutMediaRef = mediaUrl;
    workspaceState.bufferedVideo = element_322fc1;
    workspaceState.bufferedSourceId = text;
    workspaceState.bufferedMediaRef = mediaUrl;
    const _0x4bb57e = () => {
      _0x2d09c5.attachPreviewBuffer(element_322fc1, () => {});
      element_322fc1.setAttribute?.("src", mediaUrl);
      try {
        element_322fc1.load?.();
      } catch {}
      return true;
    };
    if (/^(?:blob:|data:)/i.test(mediaUrl)) {
      return _0x4bb57e();
    }
    let _0x45a2fa = null;
    try {
      _0x45a2fa = createVideoPlayback({
        videoEl: element_322fc1,
        sourceUrl: mediaUrl,
        ownerId: ["person-replacement", normalizeText(project.id) || "project", "shot-cut-preview"].join(":"),
        allowConcurrentPlayback: true,
        preferStreamingSource: true,
        acquirePlaybackOptions: {
          bypassConcurrencyLimit: true
        }
      });
    } catch {}
    if (!_0x45a2fa || typeof _0x45a2fa.warm !== "function") {
      _0x45a2fa?.destroy?.();
      return _0x4bb57e();
    }
    _0x2d09c5.attachPreviewBuffer(element_322fc1, () => {
      if (_0x1e711e === _0x45a2fa) {
        _0x1e711e = null;
        _0x1ae5ba = null;
      }
      _0x45a2fa.destroy?.();
    });
    _0x1e711e = _0x45a2fa;
    _0x1ae5ba = element_322fc1;
    const _0x56d77b = () => {
      if (isDestroyed() || workspaceState.bufferedVideo !== element_322fc1 || normalizeText(element_322fc1.dataset?.sourceId) !== text || normalizeText(element_322fc1.getAttribute?.("src") || element_322fc1.src)) {
        return false;
      }
      return _0x4bb57e();
    };
    Promise.resolve(_0x45a2fa.warm()).then(_0x467937 => _0x467937 ? true : _0x56d77b(), _0x56d77b);
    return true;
  };
  const _0x25f472 = _0x22421e => {
    if (_0x22421e && _0x1ae5ba === _0x22421e && typeof _0x1e711e?.play === "function") {
      return _0x1e711e.play();
    }
    return _0x22421e?.play?.();
  };
  const _0x1baa11 = () => {
    const project = getProject();
    const _0x3062b8 = Math.trunc(Number(project.workspace.step) || 1);
    if (workspaceState.isOpen || project.workspace.view !== "project" || ![1, 2].includes(_0x3062b8)) {
      if (!workspaceState.isOpen) {
        _0x288ac6();
      }
      return false;
    }
    const _0x42e893 = "auto";
    const selectedShot = getSelectedShot(project);
    const text = normalizeText(selectedShot?.sourceId);
    const _0x5975b6 = _0x499c94(text);
    const _0x485bca = Math.max(0, Number(selectedShot?.startTimeSec) || 0);
    if (!text || !_0x5975b6) {
      _0x288ac6();
      return false;
    }
    if (workspaceState.bufferedVideo && workspaceState.bufferedSourceId === text && workspaceState.bufferedMediaRef === _0x5975b6) {
      workspaceState.bufferedVideo.preload = _0x42e893;
      workspaceState.bufferedVideo.setAttribute?.("preload", _0x42e893);
      workspaceState.bufferedVideo.muted = true;
      _0x22f260(workspaceState.bufferedVideo, _0x485bca);
      return true;
    }
    _0x288ac6();
    if (!documentObject?.defaultView?.HTMLVideoElement) {
      return false;
    }
    const element_15dcfc = documentObject?.createElement?.("video");
    if (normalizeText(element_15dcfc?.tagName).toUpperCase() !== "VIDEO") {
      return false;
    }
    element_15dcfc.preload = _0x42e893;
    element_15dcfc.playsInline = true;
    element_15dcfc.muted = true;
    element_15dcfc.dataset.sourceId = text;
    element_15dcfc.setAttribute?.("preload", _0x42e893);
    element_15dcfc.setAttribute?.("playsinline", "");
    element_15dcfc.setAttribute?.("muted", "");
    element_15dcfc.setAttribute?.("aria-hidden", "true");
    _0x5f44e5(element_15dcfc, text, _0x5975b6);
    _0x22f260(element_15dcfc, _0x485bca);
    return true;
  };
  return Object.freeze({
    attachPreviewMedia: _0x5f44e5,
    getSourceMediaRef: _0x499c94,
    playPreviewVideo: _0x25f472,
    preparePreviewVideo: _0x1baa11,
    preserveBufferedVideo: _0x192538,
    releaseBufferedVideo: _0x288ac6,
    restoreBufferedVideo: _0xa0a188
  });
}
