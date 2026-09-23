import { localPathToUrl } from "../../utils/localMediaPath.js";
import { createPersonReplacementCompositeMediaResidency } from "./personReplacementCompositeMediaResidency.js";
import { buildPersonReplacementCompositePreviewSnapshot } from "./personReplacementCompositePreviewProjection.js";
import { createPersonReplacementCompositePlaybackBinding, PERSON_REPLACEMENT_COMPOSITE_PREWARM_MAX_BYTES, PERSON_REPLACEMENT_COMPOSITE_PREWARM_TIMEOUT_MS } from "./personReplacementCompositePlayback.js";
function normalizeText(_0x309fdd, _0x16b44c = "") {
  const _0x473d65 = String(_0x309fdd ?? "").trim();
  return _0x473d65 || _0x16b44c;
}
function normalizeMediaUrl(_0x41549e) {
  const text = normalizeText(_0x41549e);
  if (!text) {
    return "";
  }
  return localPathToUrl(text) || text;
}
export function createPersonReplacementCompositePreviewController({
  getRoot: _0x2c653c,
  getProject: _0x16c781,
  documentObject = globalThis.document,
  windowObject = globalThis.window || globalThis,
  createVideoPlayback: _0x4d200d,
  createPlaybackBinding = createPersonReplacementCompositePlaybackBinding,
  createMediaResidency = createPersonReplacementCompositeMediaResidency
} = {}) {
  if (typeof _0x2c653c !== "function" || typeof _0x16c781 !== "function" || typeof _0x4d200d !== "function") {
    throw new Error("person replacement composite preview requires workspace adapters");
  }
  const mediaResidency = createMediaResidency({
    projectId: _0x16c781()?.id
  });
  let _0x5e429f = null;
  let _0x36088e = false;
  const _0x227b22 = () => {
    _0x5e429f?.destroy?.();
    _0x5e429f = null;
  };
  const _0x18fb8f = ({
    composeOnly = false
  } = {}) => {
    const _0x23953d = mediaResidency.peek("original");
    if (composeOnly && _0x23953d?.reason !== "compose") {
      return false;
    }
    if (!_0x23953d) {
      return false;
    }
    if (_0x23953d.preserveVisibleElement === true && !_0x23953d.controller) {
      return mediaResidency.forget("original");
    }
    return mediaResidency.evict("original");
  };
  const _0x589ef3 = () => mediaResidency.evict("replacement");
  const _0x5b3f1b = (_0x269dc2 = "") => {
    if (_0x36088e) {
      return false;
    }
    const mediaUrl = normalizeMediaUrl(_0x269dc2);
    if (!mediaUrl) {
      _0x18fb8f();
      return false;
    }
    if (mediaResidency.peek("original")?.sourceUrl === mediaUrl) {
      return true;
    }
    _0x18fb8f();
    const _0x2b2f39 = _0x16c781();
    const _0x31e571 = _0x2c653c();
    const _0x9a9504 = _0x31e571?.querySelector?.("[data-person-replacement-compare-video=\"original\"]");
    const text = normalizeText(_0x9a9504?.dataset?.personReplacementCompareVideoUrl);
    const text2 = normalizeText(_0x9a9504?.getAttribute?.("src") || _0x9a9504?.currentSrc || _0x9a9504?.src);
    const _0x1b295f = Boolean(_0x9a9504 && text === mediaUrl && text2);
    const element_22cb28 = _0x1b295f ? _0x9a9504 : documentObject?.createElement?.("video");
    if (!element_22cb28) {
      return false;
    }
    element_22cb28.dataset.personReplacementCompareVideo = "original";
    element_22cb28.dataset.personReplacementCompareVideoUrl = mediaUrl;
    element_22cb28.preload = "auto";
    element_22cb28.muted = true;
    if (!_0x1b295f) {
      element_22cb28.classList?.add?.("person-replacement-composite-original-prewarm");
      element_22cb28.setAttribute?.("aria-hidden", "true");
      element_22cb28.setAttribute?.("tabindex", "-1");
    }
    element_22cb28.setAttribute?.("playsinline", "");
    const _0x322142 = mediaResidency.nextSequence("original");
    let _0x330d01 = null;
    if (!_0x1b295f) {
      try {
        _0x330d01 = _0x4d200d({
          videoEl: element_22cb28,
          sourceUrl: mediaUrl,
          ownerId: ["person-replacement", normalizeText(_0x2b2f39?.id) || "project", "complete-video", "composite", "original", "warmup-" + _0x322142].join(":"),
          allowConcurrentPlayback: true,
          preferStreamingSource: false,
          acquirePlaybackOptions: {
            bypassConcurrencyLimit: true,
            maxBytes: PERSON_REPLACEMENT_COMPOSITE_PREWARM_MAX_BYTES,
            timeout: PERSON_REPLACEMENT_COMPOSITE_PREWARM_TIMEOUT_MS
          }
        });
      } catch {
        element_22cb28.remove?.();
        return false;
      }
    }
    const _0x41b713 = mediaResidency.retain({
      projectId: _0x2b2f39?.id,
      role: "original",
      sourceUrl: mediaUrl,
      videoEl: element_22cb28,
      controller: _0x330d01,
      preserveVisibleElement: _0x1b295f,
      reason: "compose"
    });
    if (!_0x41b713) {
      _0x330d01?.destroy?.();
      element_22cb28.remove?.();
      return false;
    }
    if (!_0x1b295f) {
      const body = _0x31e571?.querySelector?.("[data-person-replacement-compare-card=\"original\"] .person-replacement-compare-media-frame") || documentObject?.body;
      body?.appendChild?.(element_22cb28);
    }
    const _0x1cbec6 = _0x1b295f ? _0x5e429f?.warmOriginalPlayback?.(mediaUrl) : typeof _0x330d01?.play === "function" ? _0x330d01.play() : _0x330d01?.warm?.();
    Promise.resolve(_0x1cbec6).then(() => {
      if (mediaResidency.peek("original")?.videoEl !== element_22cb28) {
        return;
      }
      try {
        element_22cb28.pause?.();
      } catch {}
    }).catch(() => false);
    return true;
  };
  const _0x3c9660 = _0x45e3a8 => {
    const _0x2e39c2 = _0x16c781();
    const text = normalizeText(_0x45e3a8?.dataset?.personReplacementCompareVideoUrl);
    return mediaResidency.adopt({
      projectId: _0x2e39c2?.id,
      role: "original",
      sourceUrl: text,
      renderedVideo: _0x45e3a8
    });
  };
  const _0x1f9fcf = _0x475cfe => {
    const _0x5b5625 = _0x16c781();
    const _0x5d6409 = mediaResidency.peek("replacement");
    const text = normalizeText(_0x475cfe?.dataset?.personReplacementCompareVideoUrl);
    if (!_0x5d6409 || !_0x475cfe || text !== _0x5d6409.sourceUrl || _0x475cfe !== _0x5d6409.videoEl && typeof _0x475cfe.replaceWith !== "function") {
      if (_0x5d6409 && buildPersonReplacementCompositePreviewSnapshot(_0x5b5625).previewMode === "full" && text !== _0x5d6409.sourceUrl) {
        _0x589ef3();
      }
      return null;
    }
    return mediaResidency.adopt({
      projectId: _0x5b5625?.id,
      role: "replacement",
      sourceUrl: text,
      renderedVideo: _0x475cfe
    });
  };
  const _0x217895 = () => {
    const _0x1d2961 = mediaResidency.peek("original");
    if (!_0x1d2961 || _0x1d2961.controller || _0x1d2961.preserveVisibleElement !== true) {
      return false;
    }
    const _0x256336 = _0x5e429f?.retainOriginalPlayback?.(_0x1d2961.sourceUrl);
    if (!_0x256336?.controller) {
      return false;
    }
    if (!mediaResidency.handoff("original", _0x256336)) {
      _0x256336.controller.destroy?.();
      return false;
    }
    _0x5e429f = null;
    return true;
  };
  const _0x539722 = () => {
    if (mediaResidency.has("original") || mediaResidency.has("replacement")) {
      return false;
    }
    const _0x94380a = _0x16c781();
    const fullMedia = buildPersonReplacementCompositePreviewSnapshot(_0x94380a).fullMedia;
    const _0x29a1bc = _0x5e429f?.retainFullPlaybacks?.({
      original: normalizeMediaUrl(fullMedia.originalRef),
      replacement: normalizeMediaUrl(fullMedia.replacementRef)
    });
    if (!_0x29a1bc?.original && !_0x29a1bc?.replacement) {
      return false;
    }
    if (_0x29a1bc.original) {
      mediaResidency.retain({
        ..._0x29a1bc.original,
        projectId: _0x94380a?.id,
        role: "original",
        preserveVisibleElement: true,
        reason: "mode-cache"
      });
    }
    if (_0x29a1bc.replacement) {
      mediaResidency.retain({
        ..._0x29a1bc.replacement,
        projectId: _0x94380a?.id,
        role: "replacement"
      });
    }
    _0x5e429f = null;
    return true;
  };
  const _0x41506c = () => {
    _0x227b22();
    if (_0x36088e) {
      return false;
    }
    const _0x5b3225 = _0x16c781();
    if (_0x5b3225?.workspace?.view !== "project" || _0x5b3225.workspace.step !== 5) {
      return false;
    }
    const _0x1e0efd = _0x2c653c();
    const _0x3d1237 = _0x1e0efd?.querySelector?.("[data-person-replacement-compare-video=\"original\"]");
    const _0x28361c = _0x3c9660(_0x3d1237);
    const videoEl = _0x28361c?.videoEl || _0x3d1237;
    const _0x2df70e = _0x1e0efd?.querySelector?.("[data-person-replacement-compare-video=\"replacement\"]");
    const _0x302333 = _0x1f9fcf(_0x2df70e);
    const videoEl2 = _0x302333?.videoEl || _0x2df70e;
    _0x5e429f = createPlaybackBinding({
      root: _0x1e0efd,
      project: _0x5b3225,
      getProject: _0x16c781,
      windowObject: windowObject,
      createVideoPlayback: _0x4d200d,
      originalVideo: videoEl,
      replacementVideo: videoEl2,
      adoptedOriginalPlayback: _0x28361c,
      adoptedReplacementPlayback: _0x302333
    });
    return Boolean(_0x5e429f);
  };
  return Object.freeze({
    bind: _0x41506c,
    stop: _0x227b22,
    startOriginalWarmup: _0x5b3f1b,
    releaseOriginalWarmup: _0x18fb8f,
    releaseReplacementCache: _0x589ef3,
    prepareOriginalHandoff: _0x217895,
    retainFullVideosForPageRefresh: _0x539722,
    togglePlayback: () => _0x5e429f?.togglePlayback?.() ?? false,
    setTrack: _0x1813d9 => _0x5e429f?.setTrack?.(_0x1813d9),
    switchProject: _0x442014 => mediaResidency.switchProject(_0x442014),
    dispose() {
      if (_0x36088e) {
        return;
      }
      _0x227b22();
      mediaResidency.dispose();
      _0x36088e = true;
    }
  });
}
