import { attachVideoPlaybackRecovery, detachVideoPlaybackRecovery, getVideoCurrentSource, logVideoPlaybackEvent, playVideoWithRecovery } from "./mediaPlaybackRecovery.js";
import { localPathToUrl, urlToLocalPath } from "../../utils/localMediaPath.js";
import { attachMediaElementPlaybackSource, clearDesktopMediaPlaybackSourceMetadata, isMediaElementPlaybackSource } from "../../services/desktopMediaBlobSource.js";
import { getModelManifest } from "../../manifests/index.js";
import { desktopBridge } from "../../services/desktopBridge.js";
import { getTaskMessage, isTaskCancelled, isTaskFailed } from "../../core/generationTaskUiState.js";
import { buildRhAiAppResultDisplayPatch, isRunningHubAiAppManifest } from "../shared/rhAiAppNodeBehavior.js";
import { t } from "../../i18n/index.js";
import { readViewportInteractionState } from "../../core/viewportInteractionState.js";
import { acquireLocalVideoPlaybackObjectUrl, releaseLocalVideoPlaybackObjectUrlOwner, releaseLocalVideoPlaybackObjectUrlOwnerScope } from "../../services/localVideoPlaybackObjectUrlService.js";
import { resolveCanvasVideoDisplayUrl } from "../../services/canvasMediaLocalService.js";
import { createTrackedMediaObjectUrl, revokeTrackedMediaObjectUrl } from "../../services/mediaObjectUrlRegistry.js";
import { getVideoPresentationSource, hasPresentedVideoFrame, resetVideoFramePresentation, watchVideoFramePresentation } from "../../services/videoFramePresentation.js";
import { createVideoGenerationErrorCard } from "./videoGenerationErrorCard.js";
import { isSegmentRetakeEditing } from "../../modules/videoRetake/segmentRetakeModelPolicy.js";
function videoResultRenderText(_0x47b743, _0x1f0d58 = {}) {
  return t("videoResultRender." + _0x47b743, _0x1f0d58);
}
function isChromeShellRuntime() {
  const _0x1d8f3e = String(globalThis.location?.search || globalThis.window?.location?.search || "");
  return new URLSearchParams(_0x1d8f3e).get("aicRuntime") === "chrome-shell";
}
function shouldUseSharedLocalVideoBlob() {
  if (isChromeShellRuntime()) {
    return true;
  }
  return !desktopBridge.mediaPreview.isAvailable();
}
function isVideoResultViewportBusy() {
  return readViewportInteractionState().isViewportBusy;
}
function isLikelyPosterImageUrl(_0x3a1c42) {
  const _0x40c7fa = String(_0x3a1c42 || "").trim();
  if (!_0x40c7fa) {
    return false;
  }
  if (/^(data:image\/|blob:|aic-local-preview:)/i.test(_0x40c7fa)) {
    return true;
  }
  return /\.(?:png|jpe?g|webp|gif|avif|bmp)(?:[?#].*)?$/i.test(_0x40c7fa);
}
function setVideoResultElementVisible(element_4ca7bb, _0x1a483e) {
  if (!element_4ca7bb) {
    return;
  }
  const _0x402606 = _0x1a483e !== true;
  element_4ca7bb.hidden = _0x402606;
  if (_0x402606) {
    element_4ca7bb.classList?.add?.("is-hidden");
  } else if (element_4ca7bb.classList?.contains?.("is-hidden")) {
    element_4ca7bb.classList?.remove?.("is-hidden");
  }
}
function isVideoResultElementVisible(_0x47e369) {
  return !!_0x47e369 && _0x47e369.hidden !== true;
}
function isVideoResultFrameReady(_0x563444, _0x58bc95 = "") {
  if (!_0x563444) {
    return false;
  }
  return hasPresentedVideoFrame(_0x563444, _0x58bc95);
}
function setVideoResultLayerActive(element_4e412f, _0x27afa3, _0x160015) {
  if (!element_4e412f) {
    return;
  }
  setVideoResultElementVisible(element_4e412f, _0x27afa3);
  element_4e412f.classList?.toggle?.("is-main-result", _0x27afa3 === true);
  if (Number.isFinite(Number(_0x160015))) {
    element_4e412f.style.zIndex = String(_0x160015);
  }
}
function applyVideoResultGeometryAnimationStyle(_0x324bab, _0x4ce6f5) {
  if (!_0x324bab || !_0x4ce6f5 || typeof _0x4ce6f5 !== "object") {
    return;
  }
  Object.assign(_0x324bab.style, _0x4ce6f5);
}
function getVideoResultMediaKey(_0x5af8ec = {}, _0x2412d6 = {}) {
  return [_0x5af8ec.displayLocalPath, _0x5af8ec.localPath, _0x5af8ec.videoUrl, _0x5af8ec.url, _0x5af8ec.src, _0x5af8ec.thumbUrl, _0x5af8ec.thumbId, _0x2412d6?.localPath, _0x2412d6?.videoUrl, _0x2412d6?.src, _0x2412d6?.thumbUrl].map(_0x626090 => String(_0x626090 || "").trim()).find(Boolean) || "";
}
const SELECTED_VIDEO_PRESENTATION_FIELDS = ["videoUrl", "localPath", "displayLocalPath", "videoLocalPath", "thumbId", "thumbUrl", "posterUrl", "thumbnailUrl", "previewUrl", "coverUrl", "posterLocalPath", "thumbLocalPath", "thumbnailLocalPath", "previewLocalPath", "capturePreviewUrl", "capturePreviewLocalPath", "videoThumbSrc", "videoThumbUnavailableSource", "mediaUnavailableSource"];
export function buildSelectedVideoResultPresentationPatch(_0x598c3d = [], _0x39f64b = 0) {
  const _0x357d95 = Array.isArray(_0x598c3d) ? _0x598c3d : [];
  const _0x1643d2 = Math.max(0, Math.min(_0x357d95.length - 1, Math.trunc(Number(_0x39f64b) || 0)));
  const _0x4d15c8 = _0x357d95[_0x1643d2] && typeof _0x357d95[_0x1643d2] === "object" ? _0x357d95[_0x1643d2] : {};
  const _0x362a57 = {
    mainVideoIndex: _0x1643d2,
    isVideosExpanded: false,
    mediaUnavailable: _0x4d15c8.mediaUnavailable === true
  };
  for (const _0x2e4987 of SELECTED_VIDEO_PRESENTATION_FIELDS) {
    _0x362a57[_0x2e4987] = _0x4d15c8[_0x2e4987] ?? "";
  }
  return _0x362a57;
}
export function createVideoNodeResultRenderModule(_0x58c5e9) {
  const {
    store: store,
    api: api,
    getImage: getImage,
    ensureThumbDecoded: ensureThumbDecoded,
    buildApiUrl: buildApiUrl,
    VideoKeyingController: VideoKeyingController
  } = _0x58c5e9;
  class _0x1f8e5a {
    _buildRhAiAppVideoResultDisplayPatch(_0x2d0a4e = {}, _0xaa7458 = 0, _0x39db8f = 0, _0x45f9ab = "") {
      if (!isRunningHubAiAppManifest(getModelManifest(_0x2d0a4e?.model))) {
        return {};
      }
      return buildRhAiAppResultDisplayPatch({
        nodeData: _0x2d0a4e,
        mediaWidth: _0xaa7458,
        mediaHeight: _0x39db8f,
        mediaKey: _0x45f9ab
      });
    }
    _getPreviewVideoRecoveryLabel(_0x7a9b9, _0xf683a9 = "preview") {
      const _0x29470a = String(_0x7a9b9?.dataset?.idx ?? "");
      const _0x5586af = _0x29470a ? _0xf683a9 + ":" + _0x29470a : _0xf683a9;
      return "ai-video:" + this.nodeId + ":" + _0x5586af;
    }
    _shouldRecoverPreviewPlayback(_0x36bc7d) {
      return _0x36bc7d?.isConnected !== false && this._hoverManualPause !== true && (this._isHovered || this._isManualControl || !_0x36bc7d?.paused);
    }
    _clearPreviewPosterForVisibleFrame(_0x2ac39e) {
      if (isVideoResultFrameReady(_0x2ac39e)) {
        this._markPreviewPosterClearedForPlayback(_0x2ac39e);
        return true;
      }
      watchVideoFramePresentation(_0x2ac39e, () => {
        const _data = (typeof store.getStateRaw === "function" ? store.getStateRaw() : store.getState()).nodes?.[this.nodeId] || this._data || {};
        const _0x300376 = Math.max(0, Math.trunc(Number(_data.mainVideoIndex) || 0));
        const _0x4dbb90 = Math.max(0, Math.trunc(Number(_0x2ac39e?.dataset?.idx) || 0));
        if (_0x4dbb90 !== _0x300376 || !isVideoResultFrameReady(_0x2ac39e)) {
          return;
        }
        this._markPreviewPosterClearedForPlayback(_0x2ac39e);
      });
      return false;
    }
    _markPreviewPosterClearedForPlayback(element_268834) {
      if (!element_268834) {
        return false;
      }
      if (!this._previewPostersClearedForPlayback) {
        this._previewPostersClearedForPlayback = new WeakMap();
      }
      const videoPresentationSource = getVideoPresentationSource(element_268834);
      const _0x3fc709 = !!videoPresentationSource && this._previewPostersClearedForPlayback.get(element_268834) === videoPresentationSource;
      const _0x2f0f34 = !!this._deferredPosterImgEl;
      const _0x21be39 = !!String(element_268834?.poster || "").trim();
      const _0x5d2272 = this.el?.dataset?.rendererPresentationOwner === "fast-preview";
      if (_0x3fc709 && !_0x2f0f34 && !_0x21be39 && !_0x5d2272) {
        return false;
      }
      this._previewPostersClearedForPlayback.set(element_268834, videoPresentationSource);
      this._removeDeferredVideoPosterPreview();
      globalThis.window?.v2Renderer?.releaseFastPreviewForPlayback?.(this.nodeId);
      if (_0x21be39) {
        element_268834.removeAttribute?.("poster");
        return true;
      }
      return _0x2f0f34 || _0x5d2272;
    }
    _isPreviewPosterClearedForPlayback(_0x57f403) {
      const videoPresentationSource = getVideoPresentationSource(_0x57f403);
      return !!videoPresentationSource && this._previewPostersClearedForPlayback?.get?.(_0x57f403) === videoPresentationSource;
    }
    _attachPreviewVideoRecovery(_0x1b8bf0, _0x13dce1 = "preview") {
      if (!_0x1b8bf0) {
        return null;
      }
      const _0x56baf7 = _0x13dce1 === "hover" || _0x13dce1 === "fullscreen";
      return attachVideoPlaybackRecovery(_0x1b8bf0, {
        label: this._getPreviewVideoRecoveryLabel(_0x1b8bf0, _0x13dce1),
        ensureSrc: () => this._ensureVideoSrcFor(_0x1b8bf0, {
          forPlayback: true,
          preload: _0x13dce1 === "hover" ? "metadata" : "auto"
        }),
        minBufferAhead: _0x56baf7 ? 0.5 : undefined,
        readyTimeoutMs: _0x56baf7 ? 350 : undefined,
        recoveryDebounceMs: _0x56baf7 ? 150 : undefined,
        recoveryCooldownMs: _0x56baf7 ? 500 : undefined,
        shouldRecover: () => this._shouldRecoverPreviewPlayback(_0x1b8bf0)
      });
    }
    _detachPreviewVideoRecovery(_0x238826) {
      return detachVideoPlaybackRecovery(_0x238826);
    }
    _logPreviewVideoPlaybackEvent(_0x2340e2, _0x1085c3, _0x2f5d7c = "preview") {
      if (!_0x2340e2) {
        return;
      }
      this._attachPreviewVideoRecovery(_0x2340e2, _0x2f5d7c);
      logVideoPlaybackEvent(_0x2340e2, _0x1085c3, {
        label: this._getPreviewVideoRecoveryLabel(_0x2340e2, _0x2f5d7c)
      });
    }
    async _playPreviewVideoWithRecovery(_0x5a285a, _0x2b9316 = {}) {
      if (!_0x5a285a) {
        return false;
      }
      const reason = _0x2b9316.reason || "preview";
      this._attachPreviewVideoRecovery(_0x5a285a, reason);
      return playVideoWithRecovery(_0x5a285a, {
        label: this._getPreviewVideoRecoveryLabel(_0x5a285a, reason),
        playbackIntent: reason,
        ensureSrc: () => this._ensureVideoSrcFor(_0x5a285a, {
          forPlayback: true,
          preload: reason === "hover" ? "metadata" : "auto"
        }),
        minBufferAhead: reason === "hover" ? 0.5 : undefined,
        readyTimeoutMs: reason === "hover" ? 350 : undefined,
        recoveryDebounceMs: reason === "hover" ? 150 : undefined,
        recoveryCooldownMs: reason === "hover" ? 500 : undefined,
        shouldRecover: () => this._shouldRecoverPreviewPlayback(_0x5a285a),
        shouldContinue: typeof _0x2b9316.shouldContinue === "function" ? _0x2b9316.shouldContinue : undefined
      });
    }
    _handlePreviewVideoEnded(_0x80ec69) {
      if (!_0x80ec69) {
        return false;
      }
      const _data = store.getState().nodes?.[this.nodeId] || this._data || {};
      const _0x4198dd = Math.max(0, Math.trunc(Number(_data.mainVideoIndex) || 0));
      const _0x5773d5 = Math.max(0, Math.trunc(Number(_0x80ec69.dataset?.idx) || 0));
      if (_0x5773d5 !== _0x4198dd) {
        return false;
      }
      const _0x451354 = this._isHovered === true && this._isManualControl !== true && this._hoverManualPause !== true;
      const _0x236fd3 = this._isManualLoopPlayback === true;
      const _0x5c7e0d = _0x451354 || _0x236fd3;
      if (_0x5c7e0d) {
        try {
          _0x80ec69.currentTime = 0;
        } catch {}
        _0x80ec69.loop = true;
        this._hideCenterIndicator?.();
        this._autoPlayToken = Number(this._autoPlayToken || 0) + 1;
        const _autoPlayToken = this._autoPlayToken;
        const _0x2fadbc = () => this._autoPlayToken === _autoPlayToken && (this._isManualLoopPlayback === true || this._isHovered === true && this._isManualControl !== true && this._hoverManualPause !== true);
        if (typeof this._playPreviewVideoWithRecovery === "function") {
          this._playPreviewVideoWithRecovery(_0x80ec69, {
            reason: _0x236fd3 ? "manual" : "hover",
            shouldContinue: _0x2fadbc
          }).catch(() => {});
        } else {
          const _0x28482b = _0x80ec69.play?.();
          if (_0x28482b && typeof _0x28482b.catch === "function") {
            _0x28482b.catch(() => {});
          }
        }
      } else {
        _0x80ec69.loop = false;
        _0x80ec69.pause?.();
        this._showPausedCenterIndicator?.();
      }
      this._syncVideoControlsFromVideo?.(_0x80ec69);
      return true;
    }
    async _ensureVideoSrcFor(_0x57474e, _0x13b0f7 = {}) {
      if (!_0x57474e) {
        return false;
      }
      const _0x11726f = _0x13b0f7.preload === "metadata" ? "metadata" : "auto";
      const _0x5f05b6 = !!String(_0x57474e.getAttribute("src") || "").trim();
      if (_0x5f05b6) {
        if (_0x13b0f7.forPlayback === true && _0x57474e.preload !== _0x11726f) {
          _0x57474e.preload = _0x11726f;
        }
        this._clearPreviewPosterForVisibleFrame(_0x57474e);
        return true;
      }
      const state = store.getState();
      const _data = state.nodes?.[this.nodeId] || this._data || {};
      const _0xb8c8e5 = Array.isArray(_data.videos) ? _data.videos : [];
      const _0x4dd722 = Number(_0x57474e.dataset?.idx);
      const _0x2320b8 = Number.isFinite(_0x4dd722) ? Math.max(0, Math.trunc(_0x4dd722)) : 0;
      const _0x5e7b3e = _0xb8c8e5[_0x2320b8] || null;
      if (!_0x5e7b3e) {
        return false;
      }
      const _0x2b6607 = Number(this._videoSourceAttachToken || 0);
      if (!this._videoSourceAttachTokens) {
        this._videoSourceAttachTokens = new WeakMap();
      }
      const _0x40d4f0 = Number(this._videoSourceAttachTokens.get(_0x57474e) || 0) + 1;
      this._videoSourceAttachTokens.set(_0x57474e, _0x40d4f0);
      const _0x5b660d = () => Number(this._videoSourceAttachToken || 0) === _0x2b6607 && this._videoSourceAttachTokens?.get(_0x57474e) === _0x40d4f0;
      let _0x553644 = this._resolveVideoPlaybackUrl(_0x5e7b3e);
      if (!_0x553644 && _0x5e7b3e.thumbId) {
        const _0x28d4b0 = String(_0x5e7b3e.thumbId || "");
        if (_0x28d4b0) {
          _0x553644 = await this._resolveCachedVideoObjectUrl(_0x28d4b0);
          if (!_0x5b660d() || !this._isCachedVideoThumbIdCurrentForSlot(_0x28d4b0, _0x2320b8)) {
            return false;
          }
        }
      }
      if (!_0x553644) {
        return false;
      }
      const _0x4a7d78 = await this._resolveLocalVideoPlaybackObjectUrl(_0x553644, "ai-video:" + this.nodeId + ":slot:" + _0x2320b8);
      if (!_0x5b660d()) {
        return false;
      }
      globalThis.window?.__runtimeCompareMark?.("ai-video-playback:attach", {
        nodeId: this.nodeId,
        slotIndex: _0x2320b8,
        sourceUrl: _0x553644,
        playbackUrl: _0x4a7d78
      });
      await attachMediaElementPlaybackSource(_0x57474e, _0x553644, {
        playbackUrl: _0x4a7d78,
        preload: _0x11726f,
        warmRanges: false,
        load: _0x13b0f7.forPlayback === true,
        shouldAssign: _0x5b660d,
        onSourceAssigned: () => {
          this._clearPreviewPosterForVisibleFrame(_0x57474e);
        }
      });
      this._restorePreviewHoverPlaybackTime(_0x57474e, _0x553644);
      this._clearPreviewPosterForVisibleFrame(_0x57474e);
      return _0x5b660d();
    }
    _resolveVideoPlaybackUrl(_0x1a9f51) {
      if (!_0x1a9f51 || typeof _0x1a9f51 !== "object") {
        return "";
      }
      return this._resolveMediaUrl(localPathToUrl(_0x1a9f51.displayLocalPath)) || this._resolveMediaUrl(localPathToUrl(_0x1a9f51.localPath)) || this._resolveMediaUrl(_0x1a9f51.videoUrl) || this._resolveMediaUrl(resolveCanvasVideoDisplayUrl(_0x1a9f51)) || "";
    }
    _resolveMediaUrl(_0x46d8df) {
      const _0x1150b0 = String(_0x46d8df || "").trim();
      if (!_0x1150b0) {
        return "";
      }
      if (_0x1150b0.startsWith("http://") || _0x1150b0.startsWith("https://") || _0x1150b0.startsWith("blob:") || _0x1150b0.startsWith("data:")) {
        return _0x1150b0;
      }
      const _0xee4ae3 = localPathToUrl(_0x1150b0);
      if (_0xee4ae3) {
        return buildApiUrl(_0xee4ae3);
      }
      if (_0x1150b0.startsWith("/")) {
        return buildApiUrl(_0x1150b0);
      }
      return buildApiUrl("/" + _0x1150b0.replace(/^\/+/, ""));
    }
    async _resolveLocalVideoPlaybackObjectUrl(_0x3f4c15, _0x4af16f = "") {
      if (!shouldUseSharedLocalVideoBlob()) {
        return "";
      }
      const _0x598900 = String(_0x4af16f || "").trim() || "ai-video:" + this.nodeId + ":slot:main";
      return acquireLocalVideoPlaybackObjectUrl(_0x3f4c15, _0x598900);
    }
    _getActiveCachedVideoThumbIds(_0x3ecba4 = null) {
      const nodes = store.getState()?.nodes;
      const _0xab4776 = nodes && typeof nodes === "object";
      const _0xae6cb8 = _0x3ecba4 && typeof _0x3ecba4 === "object" ? _0x3ecba4 : _0xab4776 ? nodes[this.nodeId] || {} : this._data || {};
      const _0x3d441f = Array.isArray(_0xae6cb8.videos) ? _0xae6cb8.videos : [];
      const _0x4b4246 = _0x3d441f.length > 0 ? _0x3d441f : [_0xae6cb8];
      const set = new Set();
      for (const _0x3048a7 of _0x4b4246) {
        const _0x4d296f = String(_0x3048a7?.thumbId || "").trim();
        if (!_0x4d296f || String(_0x3048a7?.error || "").trim() || this._isVideoMarkedUnavailable(_0x3048a7) || this._resolveVideoPlaybackUrl(_0x3048a7)) {
          continue;
        }
        set.add(_0x4d296f);
      }
      return set;
    }
    _isCachedVideoThumbIdCurrent(_0x17d171) {
      const _0x467365 = String(_0x17d171 || "").trim();
      if (!_0x467365 || this._videoObjectUrlsDisposed === true) {
        return false;
      }
      const nodes = store.getState()?.nodes;
      const _0x532d21 = nodes && typeof nodes === "object" ? nodes[this.nodeId] : this._data;
      if (!_0x532d21) {
        return false;
      }
      return this._getActiveCachedVideoThumbIds(_0x532d21).has(_0x467365);
    }
    _isCachedVideoThumbIdCurrentForSlot(_0x571f97, _0x1027ae) {
      const _0xced274 = String(_0x571f97 || "").trim();
      if (!_0xced274 || this._videoObjectUrlsDisposed === true) {
        return false;
      }
      const nodes = store.getState()?.nodes;
      const _0xc86231 = nodes && typeof nodes === "object" ? nodes[this.nodeId] : this._data;
      if (!_0xc86231) {
        return false;
      }
      const _0x223196 = Array.isArray(_0xc86231.videos) ? _0xc86231.videos : [];
      const _0x2b09c9 = Math.max(0, Math.trunc(Number(_0x1027ae) || 0));
      const _0xd0b16c = _0x223196.length > 0 ? _0x223196[_0x2b09c9] || null : _0x2b09c9 === 0 ? _0xc86231 : null;
      return Boolean(_0xd0b16c && String(_0xd0b16c.thumbId || "").trim() === _0xced274 && !String(_0xd0b16c.error || "").trim() && !this._isVideoMarkedUnavailable(_0xd0b16c) && !this._resolveVideoPlaybackUrl(_0xd0b16c));
    }
    _getCachedVideoObjectUrlConsumers() {
      const set = new Set();
      const _0x47d584 = _0x2871fa => {
        if (_0x2871fa) {
          set.add(_0x2871fa);
        }
      };
      _0x47d584(this.videoEl);
      _0x47d584(this._activeFullscreenVideoEl);
      for (const _0x2357dd of this._multiLayerEls || []) {
        _0x47d584(_0x2357dd);
      }
      for (const _0x4887e8 of this.previewEl?.querySelectorAll?.("video") || []) {
        _0x47d584(_0x4887e8);
      }
      for (const _0x266e60 of this._expandPanel?.querySelectorAll?.("video") || []) {
        _0x47d584(_0x266e60);
      }
      return set;
    }
    _isCachedVideoObjectUrlReferenced(_0x27b2e9, _0x34aea6) {
      const _0x26d128 = String(_0x34aea6 || "").trim();
      if (!_0x27b2e9 || !_0x26d128) {
        return false;
      }
      return [_0x27b2e9.getAttribute?.("src"), _0x27b2e9.currentSrc, _0x27b2e9.src, _0x27b2e9.dataset?.desktopMediaSourceUrl].some(_0x4e419b => String(_0x4e419b || "").trim() === _0x26d128);
    }
    _detachCachedVideoObjectUrlConsumers(_0x420cdf) {
      const _0x26a9c4 = [...this._getCachedVideoObjectUrlConsumers()].filter(_0x2663f2 => this._isCachedVideoObjectUrlReferenced(_0x2663f2, _0x420cdf));
      if (this._activeFullscreenVideoEl && _0x26a9c4.includes(this._activeFullscreenVideoEl)) {
        this._activeFullscreenCleanup?.();
      }
      for (const element_116b76 of _0x26a9c4) {
        const _0x41fdc6 = Math.max(0, Math.trunc(Number(element_116b76?.dataset?.idx) || 0));
        resetVideoFramePresentation(element_116b76);
        try {
          element_116b76.pause?.();
        } catch {}
        clearDesktopMediaPlaybackSourceMetadata(element_116b76);
        element_116b76.removeAttribute?.("src");
        try {
          element_116b76.load?.();
        } catch {}
        releaseLocalVideoPlaybackObjectUrlOwner("ai-video:" + this.nodeId + ":slot:" + _0x41fdc6);
      }
      return _0x26a9c4.length;
    }
    _releaseCachedVideoObjectUrl(_0x218c70, _0x54f247) {
      const _0x2c0dd6 = String(_0x218c70 || "").trim();
      const _0x19d0f8 = String(_0x54f247 || "").trim();
      if (_0x2c0dd6) {
        this._cachedVideoUrls?.delete?.(_0x2c0dd6);
      }
      if (!_0x19d0f8) {
        return false;
      }
      this._detachCachedVideoObjectUrlConsumers(_0x19d0f8);
      return revokeTrackedMediaObjectUrl(_0x19d0f8);
    }
    _syncCachedVideoObjectUrls(_0x2c95bc = null) {
      if (!(this._cachedVideoUrls instanceof Map)) {
        this._cachedVideoUrls = new Map();
      }
      const _0x4aee89 = this._getActiveCachedVideoThumbIds(_0x2c95bc);
      let _0x1d9028 = 0;
      for (const [_0x556050, _0xfdaaa] of [...this._cachedVideoUrls.entries()]) {
        if (_0x4aee89.has(_0x556050)) {
          continue;
        }
        _0x1d9028 += this._releaseCachedVideoObjectUrl(_0x556050, _0xfdaaa) ? 1 : 0;
      }
      return _0x1d9028;
    }
    _releaseAllCachedVideoObjectUrls({
      invalidatePending = false
    } = {}) {
      if (invalidatePending) {
        this._videoObjectUrlLifecycleEpoch = Number(this._videoObjectUrlLifecycleEpoch || 0) + 1;
        this._cachedVideoUrlLoads?.clear?.();
      }
      let _0x3766fb = 0;
      for (const [_0x395076, _0x5c93cb] of [...(this._cachedVideoUrls?.entries?.() || [])]) {
        _0x3766fb += this._releaseCachedVideoObjectUrl(_0x395076, _0x5c93cb) ? 1 : 0;
      }
      this._cachedVideoUrls?.clear?.();
      return _0x3766fb;
    }
    async _resolveCachedVideoObjectUrl(_0x10d9f7) {
      const _0x669cd3 = String(_0x10d9f7 || "").trim();
      if (!_0x669cd3 || !this._isCachedVideoThumbIdCurrent(_0x669cd3)) {
        return "";
      }
      if (!(this._cachedVideoUrls instanceof Map)) {
        this._cachedVideoUrls = new Map();
      }
      const _0x378932 = String(this._cachedVideoUrls.get(_0x669cd3) || "").trim();
      if (_0x378932) {
        return _0x378932;
      }
      if (!(this._cachedVideoUrlLoads instanceof Map)) {
        this._cachedVideoUrlLoads = new Map();
      }
      const _0x817737 = this._cachedVideoUrlLoads.get(_0x669cd3);
      if (_0x817737) {
        return _0x817737;
      }
      const _0x42badd = Number(this._videoObjectUrlLifecycleEpoch || 0);
      const _0x449ae6 = Promise.resolve().then(() => getImage(_0x669cd3)).then(_0x775e6c => {
        if (!_0x775e6c || this._videoObjectUrlsDisposed === true || Number(this._videoObjectUrlLifecycleEpoch || 0) !== _0x42badd || !this._isCachedVideoThumbIdCurrent(_0x669cd3)) {
          return "";
        }
        const _0x1c03d8 = String(this._cachedVideoUrls.get(_0x669cd3) || "").trim();
        if (_0x1c03d8) {
          return _0x1c03d8;
        }
        const trackedMediaObjectUrl = createTrackedMediaObjectUrl(_0x775e6c, {
          kind: "video",
          ownerId: "ai-video:" + this.nodeId + ":result-cache",
          sourceUrl: _0x669cd3
        });
        if (!trackedMediaObjectUrl) {
          return "";
        }
        if (this._videoObjectUrlsDisposed === true || Number(this._videoObjectUrlLifecycleEpoch || 0) !== _0x42badd || !this._isCachedVideoThumbIdCurrent(_0x669cd3) || this._cachedVideoUrls.has(_0x669cd3)) {
          revokeTrackedMediaObjectUrl(trackedMediaObjectUrl);
          return String(this._cachedVideoUrls.get(_0x669cd3) || "").trim();
        }
        this._cachedVideoUrls.set(_0x669cd3, trackedMediaObjectUrl);
        return trackedMediaObjectUrl;
      }).catch(() => "").finally(() => {
        if (this._cachedVideoUrlLoads.get(_0x669cd3) === _0x449ae6) {
          this._cachedVideoUrlLoads.delete(_0x669cd3);
        }
      });
      this._cachedVideoUrlLoads.set(_0x669cd3, _0x449ae6);
      return _0x449ae6;
    }
    _disposeCachedVideoObjectUrls() {
      this._videoObjectUrlsDisposed = true;
      return this._releaseAllCachedVideoObjectUrls({
        invalidatePending: true
      });
    }
    _releaseLocalVideoPlaybackObjectUrl() {
      this._localPlaybackBlobToken = Number(this._localPlaybackBlobToken || 0) + 1;
      this._localPlaybackBlobFetchController?.abort?.();
      this._localPlaybackBlobFetchController = null;
      this._localPlaybackBlobPromise = null;
      this._localPlaybackBlobPromiseSource = "";
      const _0x52f9c1 = String(this._localPlaybackObjectUrl || "").trim();
      this._localPlaybackObjectUrl = "";
      this._localPlaybackObjectSource = "";
      const _0x20f3ea = releaseLocalVideoPlaybackObjectUrlOwnerScope("ai-video:" + this.nodeId) > 0;
      if (_0x52f9c1) {
        revokeTrackedMediaObjectUrl(_0x52f9c1);
      }
      return _0x20f3ea || !!_0x52f9c1;
    }
    _restorePreviewHoverPlaybackTime(element_582cc3, _0x59e46b) {
      const _hoverPlaybackResumeState = this._hoverPlaybackResumeState;
      const _0x36ec62 = String(_0x59e46b || "").trim();
      if (!_hoverPlaybackResumeState || !element_582cc3 || !_0x36ec62 || _hoverPlaybackResumeState.source !== _0x36ec62) {
        return false;
      }
      const _0x8ea2eb = () => {
        if (this._hoverPlaybackResumeState !== _hoverPlaybackResumeState || !isMediaElementPlaybackSource(element_582cc3, _0x36ec62)) {
          return false;
        }
        const _0x6c1b42 = Number(element_582cc3.duration || 0);
        if (!Number.isFinite(_0x6c1b42) || _0x6c1b42 <= 0) {
          return false;
        }
        const _0x4cb0b2 = Math.min(Math.max(0, Number(_hoverPlaybackResumeState.time || 0)), Math.max(0, _0x6c1b42 - 0.05));
        try {
          element_582cc3.currentTime = _0x4cb0b2;
        } catch {
          return false;
        }
        this._hoverPlaybackResumeState = null;
        return true;
      };
      if (_0x8ea2eb()) {
        return true;
      }
      const _0x2aa709 = () => {
        if (!_0x8ea2eb()) {
          return;
        }
        element_582cc3.removeEventListener?.("loadedmetadata", _0x2aa709);
        element_582cc3.removeEventListener?.("canplay", _0x2aa709);
      };
      element_582cc3.addEventListener?.("loadedmetadata", _0x2aa709);
      element_582cc3.addEventListener?.("canplay", _0x2aa709);
      return true;
    }
    _restoreIdlePreviewPoster(element_34ae89) {
      if (!element_34ae89) {
        return false;
      }
      const _0x372054 = this._resolveDeferredVideoPosterUrl();
      if (_0x372054) {
        element_34ae89.poster = _0x372054;
        setVideoResultElementVisible(this._placeholderEl, false);
      } else {
        element_34ae89.removeAttribute?.("poster");
        setVideoResultElementVisible(this._placeholderEl, true);
      }
      this._removeDeferredVideoPosterPreview();
      this._setVideoOverlaysVisible?.(false);
      return !!_0x372054;
    }
    _releaseIdlePreviewHoverPlaybackMedia() {
      const element_38f6ec = this._getActivePreviewVideoEl?.();
      if (!element_38f6ec || this._isHovered === true || this._isManualControl === true || this._isManualLoopPlayback === true || this._isProgressSeeking === true || this._isProgressDragging === true || element_38f6ec.paused === false) {
        return false;
      }
      const _data = this._data || {};
      const _0x4e6fc5 = Array.isArray(_data.videos) ? _data.videos : [];
      const _0x148a77 = Math.max(0, Math.min(Math.max(0, _0x4e6fc5.length - 1), Math.trunc(Number(_data.mainVideoIndex) || 0)));
      const _0x53cd04 = this._resolveVideoPlaybackUrl(_0x4e6fc5[_0x148a77] || _0x4e6fc5[0]);
      const _0x59f597 = Number(element_38f6ec.currentTime || 0);
      this._hoverPlaybackResumeState = _0x53cd04 && Number.isFinite(_0x59f597) && _0x59f597 > 0 ? {
        source: _0x53cd04,
        time: _0x59f597
      } : null;
      this._videoSourceAttachToken = Number(this._videoSourceAttachToken || 0) + 1;
      this._videoSourceAttachTokens?.set?.(element_38f6ec, Number(this._videoSourceAttachTokens?.get?.(element_38f6ec) || 0) + 1);
      this._releaseLocalVideoPlaybackObjectUrl();
      this._previewPostersClearedForPlayback = new WeakMap();
      resetVideoFramePresentation(element_38f6ec);
      clearDesktopMediaPlaybackSourceMetadata(element_38f6ec);
      this._restoreIdlePreviewPoster(element_38f6ec);
      element_38f6ec.preload = "none";
      element_38f6ec.removeAttribute?.("src");
      try {
        element_38f6ec.load?.();
      } catch {}
      return true;
    }
    prepareRendererMediaFallbackForSuspend() {
      if (this._showDeferredVideoPosterPreview() !== true) {
        return false;
      }
      const _deferredPosterImgEl = this._deferredPosterImgEl;
      if (!_deferredPosterImgEl) {
        return false;
      }
      _deferredPosterImgEl.loading = "eager";
      try {
        _deferredPosterImgEl.fetchPriority = "high";
      } catch {}
      return _deferredPosterImgEl.isConnected !== false && _deferredPosterImgEl.complete === true && Number(_deferredPosterImgEl.naturalWidth || 0) > 0;
    }
    hasPresentedRendererMedia() {
      const _data = this._data || {};
      const _0x4ff254 = Array.isArray(_data.videos) ? _data.videos : [];
      const _0x57f607 = Math.max(0, Math.min(Math.max(0, _0x4ff254.length - 1), Math.trunc(Number(_data.mainVideoIndex) || 0)));
      const _0x904c7a = this._multiLayerEls?.[_0x57f607] || null;
      return !!_0x904c7a && !!getVideoCurrentSource(_0x904c7a) && !!isVideoResultFrameReady(_0x904c7a);
    }
    suspendRendererMedia() {
      this._videoRenderEpoch = Number(this._videoRenderEpoch || 0) + 1;
      this._videoSourceAttachToken = Number(this._videoSourceAttachToken || 0) + 1;
      this._isHovered = false;
      this._previewHoverActivationPending = false;
      this._hoverManualPause = false;
      this._isManualControl = false;
      this._autoPlayToken = Number(this._autoPlayToken || 0) + 1;
      this._setVideoOverlaysVisible?.(false);
      this._releaseLocalVideoPlaybackObjectUrl();
      this._previewPostersClearedForPlayback = new WeakMap();
      for (const element_9ac3e7 of this.previewEl?.querySelectorAll?.("video") || []) {
        resetVideoFramePresentation(element_9ac3e7);
        try {
          element_9ac3e7.pause?.();
        } catch {}
        element_9ac3e7.removeAttribute?.("src");
        try {
          element_9ac3e7.load?.();
        } catch {}
      }
      this._releaseAllCachedVideoObjectUrls({
        invalidatePending: true
      });
      this._rendererMediaDeferred = true;
      this._rendererEagerVideoPreview = false;
      this._deferredVideoViewRefreshPending = true;
      this._showDeferredVideoPosterPreview();
    }
    _resolveDeferredVideoPosterUrl() {
      const _data = this._data || {};
      const _0x48d5e5 = Array.isArray(_data.videos) ? _data.videos : [];
      const _0x2eb30f = Number(_data.mainVideoIndex);
      const _0xaad44f = Number.isFinite(_0x2eb30f) ? Math.max(0, Math.trunc(_0x2eb30f)) : 0;
      const _0x3c9952 = _0x48d5e5[_0xaad44f] || _0x48d5e5[0] || null;
      if (isTaskFailed(_data) || isTaskCancelled(_data) || String(_0x3c9952?.error || "").trim()) {
        return "";
      }
      return this._resolveVideoResultPosterUrl(_0x3c9952, {
        nodeData: _data,
        allowNodeFallback: _0x48d5e5.length <= 1
      });
    }
    _resolveVideoResultPosterUrl(_0x13e4cf, {
      nodeData = this._data || {},
      allowNodeFallback = false
    } = {}) {
      const _0x166288 = _0x4fb5e1 => [_0x4fb5e1?.posterUrl, _0x4fb5e1?.thumbUrl, _0x4fb5e1?.thumbnailUrl, _0x4fb5e1?.previewUrl, _0x4fb5e1?.videoThumbSrc, localPathToUrl(_0x4fb5e1?.posterLocalPath), localPathToUrl(_0x4fb5e1?.thumbLocalPath), localPathToUrl(_0x4fb5e1?.thumbnailLocalPath), localPathToUrl(_0x4fb5e1?.previewLocalPath)];
      const _0x2ae661 = [..._0x166288(_0x13e4cf), ...(allowNodeFallback ? _0x166288(nodeData) : [])];
      for (const _0x48c5ad of _0x2ae661) {
        const _0x2f09aa = String(_0x48c5ad || "").trim();
        if (!isLikelyPosterImageUrl(_0x2f09aa)) {
          continue;
        }
        const _0x112325 = this._resolveMediaUrl(_0x2f09aa);
        if (_0x112325) {
          return _0x112325;
        }
      }
      return "";
    }
    _removeDeferredVideoPosterPreview() {
      this._deferredPosterImgEl?.remove?.();
      this._deferredPosterImgEl = null;
    }
    _showDeferredVideoPosterPreview() {
      const _0x4ee06e = this._resolveDeferredVideoPosterUrl();
      if (!_0x4ee06e || !this.previewEl) {
        this._removeDeferredVideoPosterPreview();
        const _0x641c46 = this._mustRenderTerminalVideoState?.(this._data) === true;
        setVideoResultElementVisible(this._placeholderEl, !_0x641c46);
        this._setVideoOverlaysVisible?.(false);
        return false;
      }
      let _deferredPosterImgEl = this._deferredPosterImgEl;
      if (!_deferredPosterImgEl || _deferredPosterImgEl.parentNode !== this.previewEl) {
        _deferredPosterImgEl = document.createElement("img");
        _deferredPosterImgEl.classList?.add?.("v2-media-preview", "ai-video-deferred-poster");
        _deferredPosterImgEl.draggable = false;
        _deferredPosterImgEl.alt = "";
        _deferredPosterImgEl.decoding = "async";
        _deferredPosterImgEl.loading = "lazy";
        try {
          _deferredPosterImgEl.fetchPriority = "auto";
        } catch {}
        this.previewEl.appendChild(_deferredPosterImgEl);
        this._deferredPosterImgEl = _deferredPosterImgEl;
      }
      const src = _deferredPosterImgEl.getAttribute?.("src") || _deferredPosterImgEl.src || "";
      if (src !== _0x4ee06e) {
        if (typeof _deferredPosterImgEl.setAttribute === "function") {
          _deferredPosterImgEl.setAttribute("src", _0x4ee06e);
        }
        _deferredPosterImgEl.src = _0x4ee06e;
      }
      setVideoResultElementVisible(this._placeholderEl, false);
      this._setVideoOverlaysVisible?.(false);
      if (!isVideoResultViewportBusy()) {
        ensureThumbDecoded?.(_0x4ee06e);
      }
      return true;
    }
    _resolveVideoMetaSrcFromVideoData(_0x11e4a6) {
      if (!_0x11e4a6) {
        return "";
      }
      const _0x9325f6 = localPathToUrl(_0x11e4a6.displayLocalPath);
      if (_0x9325f6) {
        return _0x9325f6;
      }
      const _0x549373 = localPathToUrl(_0x11e4a6.localPath);
      if (_0x549373) {
        return _0x549373;
      }
      const _0x550d57 = String(_0x11e4a6.videoUrl || "").trim();
      if (!_0x550d57) {
        return "";
      }
      if (_0x550d57.startsWith("blob:") || _0x550d57.startsWith("data:")) {
        return "";
      }
      return localPathToUrl(urlToLocalPath(_0x550d57));
    }
    _getVideoSourceKey(_0x5c07ed) {
      if (!_0x5c07ed || typeof _0x5c07ed !== "object") {
        return "";
      }
      return String(_0x5c07ed.localPath || "").trim() || String(_0x5c07ed.videoUrl || "").trim() || String(_0x5c07ed.src || "").trim() || String(_0x5c07ed.thumbId || "").trim();
    }
    _getVideoResultIdentityKey(asset) {
      if (!asset || typeof asset !== "object") {
        return "";
      }
      const _0x1a91b6 = [asset.thumbId, asset.assetId, asset.displayLocalPath, asset.localPath, asset.videoUrl, asset.src].map(_0x42f613 => String(_0x42f613 || "").trim());
      if (_0x1a91b6.some(Boolean)) {
        return JSON.stringify(_0x1a91b6);
      } else {
        return "";
      }
    }
    _closeFullscreenForStaleResult(_0x4196ec = null) {
      const _0x443659 = String(this._activeFullscreenResultIdentity || "").trim();
      const _0x3fc965 = String(this._pendingFullscreenResultIdentity || "").trim();
      if (!_0x443659 && !_0x3fc965) {
        return false;
      }
      const _0x4bf5fb = _0x4196ec && typeof _0x4196ec === "object" ? _0x4196ec : this._data || {};
      const _0x596aa7 = Array.isArray(_0x4bf5fb.videos) ? _0x4bf5fb.videos : [];
      const _0x303912 = _0x596aa7.length > 0 ? _0x596aa7 : [_0x4bf5fb];
      const set = new Set(_0x303912.filter(_0x5e735b => !String(_0x5e735b?.error || "").trim() && !this._isVideoMarkedUnavailable(_0x5e735b)).map(_0x4feea1 => this._getVideoResultIdentityKey(_0x4feea1)).filter(Boolean));
      let _0x42a4fb = false;
      if (_0x3fc965 && !set.has(_0x3fc965)) {
        this._fullscreenOpenEpoch = Number(this._fullscreenOpenEpoch || 0) + 1;
        this._pendingFullscreenResultIdentity = "";
        _0x42a4fb = true;
      }
      if (_0x443659 && this._activeFullscreenCleanup && !set.has(_0x443659)) {
        this._activeFullscreenCleanup();
        _0x42a4fb = true;
      }
      return _0x42a4fb;
    }
    _isVideoMarkedUnavailable(_0xed6016) {
      const _0x34d9c0 = this._getVideoSourceKey(_0xed6016);
      if (!_0x34d9c0) {
        return false;
      }
      const _0x936ebc = String(_0xed6016?.mediaUnavailableSource || "").trim();
      return _0xed6016?.mediaUnavailable === true && _0x936ebc === _0x34d9c0;
    }
    _isVideoThumbMarkedUnavailable(_0x29f0d9, _0x118053 = "") {
      const _0x4f2259 = String(_0x118053 || this._resolveVideoMetaSrcFromVideoData(_0x29f0d9)).trim();
      if (!_0x4f2259) {
        return false;
      }
      return String(_0x29f0d9?.videoThumbUnavailableSource || "").trim() === _0x4f2259;
    }
    _markVideoThumbUnavailable(_0x2fb707, _0x8b6e83, _0x367382 = "") {
      const _0x326bc3 = String(_0x367382 || this._resolveVideoMetaSrcFromVideoData(_0x8b6e83)).trim();
      if (!_0x326bc3) {
        return;
      }
      const _0x5b5c47 = store.getState().nodes[this.nodeId];
      if (!_0x5b5c47) {
        return;
      }
      const _0xb2d06d = Array.isArray(_0x5b5c47.videos) ? _0x5b5c47.videos : [];
      const _0x33dc13 = Number(_0x5b5c47.mainVideoIndex);
      const _0x4a5886 = Number.isFinite(_0x33dc13) ? Math.max(0, Math.trunc(_0x33dc13)) : 0;
      const _0x2a0f65 = {};
      if (_0x2fb707 < 0 || _0x2fb707 === _0x4a5886) {
        _0x2a0f65.videoThumbUnavailableSource = _0x326bc3;
        _0x2a0f65.thumbUrl = "";
      }
      if (_0x2fb707 >= 0 && _0x2fb707 < _0xb2d06d.length) {
        const _0x27fb85 = _0xb2d06d[_0x2fb707];
        if (_0x27fb85 && typeof _0x27fb85 === "object") {
          const _0x7da9a2 = _0xb2d06d.slice();
          _0x7da9a2[_0x2fb707] = {
            ..._0x27fb85,
            videoThumbUnavailableSource: _0x326bc3,
            thumbUrl: ""
          };
          _0x2a0f65.videos = _0x7da9a2;
        }
      }
      if (Object.keys(_0x2a0f65).length) {
        store.updateNodeData(this.nodeId, _0x2a0f65);
      }
    }
    _markVideoUnavailable(_0x56c5d7, _0x281ba8) {
      const _0x5b90f2 = this._getVideoSourceKey(_0x281ba8);
      if (!_0x5b90f2) {
        return;
      }
      const _0x27fc56 = store.getState().nodes[this.nodeId];
      if (!_0x27fc56) {
        return;
      }
      const _0x5bc607 = Array.isArray(_0x27fc56.videos) ? _0x27fc56.videos : [];
      const _0x15b819 = Number(_0x27fc56.mainVideoIndex);
      const _0x2f5be5 = Number.isFinite(_0x15b819) ? Math.max(0, Math.trunc(_0x15b819)) : 0;
      const _0x224dc7 = {
        mediaUnavailable: true,
        mediaUnavailableSource: _0x5b90f2
      };
      if (_0x56c5d7 < 0 || _0x56c5d7 === _0x2f5be5) {
        _0x224dc7.thumbUrl = "";
      }
      if (_0x56c5d7 >= 0 && _0x56c5d7 < _0x5bc607.length) {
        const _0x5056a4 = _0x5bc607[_0x56c5d7];
        if (_0x5056a4 && typeof _0x5056a4 === "object") {
          const _0x4f9892 = _0x5bc607.slice();
          _0x4f9892[_0x56c5d7] = {
            ..._0x5056a4,
            mediaUnavailable: true,
            mediaUnavailableSource: _0x5b90f2,
            thumbUrl: ""
          };
          _0x224dc7.videos = _0x4f9892;
        }
      }
      store.updateNodeData(this.nodeId, _0x224dc7);
    }
    _clearVideoUnavailable(_0x3501d6, _0x3a59d1) {
      const _0x224bc3 = this._getVideoSourceKey(_0x3a59d1);
      if (!_0x224bc3) {
        return;
      }
      const _0x1876dd = store.getState().nodes[this.nodeId];
      if (!_0x1876dd) {
        return;
      }
      const _0x1bbd58 = {};
      if (_0x1876dd.mediaUnavailable === true && String(_0x1876dd.mediaUnavailableSource || "") === _0x224bc3) {
        _0x1bbd58.mediaUnavailable = false;
        _0x1bbd58.mediaUnavailableSource = "";
      }
      const _0x32df0c = Array.isArray(_0x1876dd.videos) ? _0x1876dd.videos : [];
      if (_0x3501d6 >= 0 && _0x3501d6 < _0x32df0c.length) {
        const _0x37f8c0 = _0x32df0c[_0x3501d6];
        if (_0x37f8c0 && typeof _0x37f8c0 === "object" && _0x37f8c0.mediaUnavailable === true && String(_0x37f8c0.mediaUnavailableSource || "") === _0x224bc3) {
          const _0x588175 = _0x32df0c.slice();
          _0x588175[_0x3501d6] = {
            ..._0x37f8c0,
            mediaUnavailable: false,
            mediaUnavailableSource: ""
          };
          _0x1bbd58.videos = _0x588175;
        }
      }
      if (Object.keys(_0x1bbd58).length) {
        store.updateNodeData(this.nodeId, _0x1bbd58);
      }
    }
    _shouldFetchVideoMetaForNodeInfo() {
      try {
        const _0x4a5e8a = typeof store.getStateRaw === "function" ? store.getStateRaw() : store.getState();
        return _0x4a5e8a?.ui?.showVideoMeta === true;
      } catch {
        return false;
      }
    }
    requestVideoMetaForNodeInfo(_0x48b4d1 = this._data) {
      const _0x2ede12 = Array.isArray(_0x48b4d1?.videos) ? _0x48b4d1.videos : [];
      if (!_0x2ede12.length) {
        return null;
      }
      const _0x4a2a72 = Number(_0x48b4d1?.mainVideoIndex);
      const _0x4722f2 = Number.isFinite(_0x4a2a72) ? Math.max(0, Math.trunc(_0x4a2a72)) : 0;
      const _0x268184 = _0x2ede12[Math.min(_0x4722f2, _0x2ede12.length - 1)] || _0x2ede12[0] || null;
      if (!_0x268184 || this._isVideoMarkedUnavailable(_0x268184)) {
        return null;
      }
      if (String(_0x268184.error || "").trim()) {
        return null;
      }
      const _0x1452e8 = this._resolveVideoMetaSrcFromVideoData(_0x268184);
      if (!_0x1452e8) {
        return null;
      }
      const _0x5ccee4 = Date.now();
      if (this._videoMetaInfoRequestSrc === _0x1452e8 && _0x5ccee4 - Number(this._videoMetaInfoRequestAt || 0) < 5000) {
        return this._metaFetchPromise || null;
      }
      this._videoMetaInfoRequestSrc = _0x1452e8;
      this._videoMetaInfoRequestAt = _0x5ccee4;
      return this._maybeFetchVideoMeta(_0x1452e8);
    }
    async _maybeFetchVideoMeta(_0xcd4fd) {
      if (!this._shouldFetchVideoMetaForNodeInfo()) {
        return;
      }
      const _0x23f652 = String(_0xcd4fd || "").trim();
      if (!_0x23f652) {
        return;
      }
      const _0x3bba62 = store.getState().nodes[this.nodeId];
      if (!_0x3bba62) {
        return;
      }
      const _0x3bd4f7 = String(_0x3bba62.videoMetaSrc || "");
      const isFinite = Number.isFinite(Number(_0x3bba62.videoFps)) && Number(_0x3bba62.videoFps) > 0 && Number.isFinite(Number(_0x3bba62.videoFrameCount)) && Number(_0x3bba62.videoFrameCount) > 0;
      if (isFinite && _0x3bd4f7 === _0x23f652) {
        return;
      }
      if (this._metaFetchPromise && this._metaFetchSrc === _0x23f652) {
        return this._metaFetchPromise;
      }
      if (_0x3bd4f7 && _0x3bd4f7 !== _0x23f652) {
        store.updateNodeData(this.nodeId, {
          videoMetaSrc: _0x23f652,
          videoFps: null,
          videoFrameCount: null,
          videoDuration: null,
          videoWidth: null,
          videoHeight: null
        });
      }
      const _0x36a5fe = ++this._nodeInfoMetaFetchToken;
      const _0x5457e9 = (async () => {
        try {
          const videoMetaFromServer = await api.fetchVideoMetaFromServer(_0x23f652);
          if (_0x36a5fe !== this._nodeInfoMetaFetchToken) {
            return;
          }
          if (!videoMetaFromServer || videoMetaFromServer.success !== true) {
            return;
          }
          const _0x15afd1 = Number(videoMetaFromServer.fps);
          const _0x535d26 = Number(videoMetaFromServer.frameCount);
          const _0x11d723 = Number(videoMetaFromServer.duration);
          const _0x29cd7a = Number(videoMetaFromServer.width);
          const _0xad455a = Number(videoMetaFromServer.height);
          const _0x40adcd = {
            videoMetaSrc: _0x23f652
          };
          if (Number.isFinite(_0x15afd1) && _0x15afd1 > 0) {
            _0x40adcd.videoFps = _0x15afd1;
          }
          if (Number.isFinite(_0x535d26) && _0x535d26 > 0) {
            _0x40adcd.videoFrameCount = Math.round(_0x535d26);
          }
          if (Number.isFinite(_0x11d723) && _0x11d723 > 0) {
            _0x40adcd.videoDuration = _0x11d723;
          }
          if (Number.isFinite(_0x29cd7a) && _0x29cd7a > 0) {
            _0x40adcd.videoWidth = Math.round(_0x29cd7a);
          }
          if (Number.isFinite(_0xad455a) && _0xad455a > 0) {
            _0x40adcd.videoHeight = Math.round(_0xad455a);
          }
          const _0x3b020c = store.getState().nodes[this.nodeId];
          if (!_0x3b020c) {
            return;
          }
          const _0x241366 = String(_0x3b020c.videoMetaSrc || "") !== String(_0x40adcd.videoMetaSrc || "") || Number(_0x3b020c.videoFps || 0) !== Number(_0x40adcd.videoFps || 0) || Number(_0x3b020c.videoFrameCount || 0) !== Number(_0x40adcd.videoFrameCount || 0) || Number(_0x3b020c.videoDuration || 0) !== Number(_0x40adcd.videoDuration || 0) || Number(_0x3b020c.videoWidth || 0) !== Number(_0x40adcd.videoWidth || 0) || Number(_0x3b020c.videoHeight || 0) !== Number(_0x40adcd.videoHeight || 0);
          if (_0x241366) {
            store.updateNodeData(this.nodeId, _0x40adcd);
          }
        } catch {} finally {
          if (this._metaFetchPromise === _0x5457e9) {
            this._metaFetchPromise = null;
            this._metaFetchSrc = "";
          }
        }
      })();
      this._metaFetchSrc = _0x23f652;
      this._metaFetchPromise = _0x5457e9;
      return _0x5457e9;
    }
    _createStatusCard(_0x139ad9, _0x179313) {
      const element = document.createElement("div");
      const _0x3c73c5 = Number(_0x179313) === 0;
      element.className = "gen-status-card " + (_0x3c73c5 ? "is-success" : "is-neutral");
      const element2 = document.createElement("div");
      element2.className = "gen-status-card-icon";
      element2.innerHTML = "<svg width=\"24\" height=\"24\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\"><circle cx=\"12\" cy=\"12\" r=\"10\"/><path d=\"" + (_0x3c73c5 ? "M8 12l2.5 2.5L16 9" : "M12 8v5") + "\" />" + (_0x3c73c5 ? "" : "<line x1=\"12\" y1=\"16\" x2=\"12.01\" y2=\"16\" />") + "</svg>";
      const element3 = document.createElement("span");
      element3.className = "gen-status-card-message";
      element3.textContent = String(_0x139ad9 || "");
      element.appendChild(element2);
      element.appendChild(element3);
      return element;
    }
    _ensureStatusOverlayEl() {
      if (this._statusOverlayEl) {
        return this._statusOverlayEl;
      }
      this._statusOverlayEl = document.createElement("div");
      this._statusOverlayEl.className = "dreamina-status-overlay";
      this.previewEl.appendChild(this._statusOverlayEl);
      return this._statusOverlayEl;
    }
    _clearStatusOverlay() {
      if (!this._statusOverlayEl) {
        return;
      }
      this._statusOverlayEl.remove();
      this._statusOverlayEl = null;
    }
    _getGenerationFailureMessage(_0x358bdc = this._data) {
      if (!_0x358bdc || typeof _0x358bdc !== "object") {
        return "";
      }
      const isTaskFailed2 = isTaskFailed(_0x358bdc) || isTaskCancelled(_0x358bdc);
      if (!isTaskFailed2) {
        return "";
      }
      return getTaskMessage(_0x358bdc) || videoResultRenderText("generationFailed");
    }
    _mustRenderTerminalVideoState(_0x4bd1a1 = this._data) {
      const _0x56c715 = _0x4bd1a1 && typeof _0x4bd1a1 === "object" ? _0x4bd1a1 : {};
      const _0x2aadd0 = Array.isArray(_0x56c715.videos) ? _0x56c715.videos : [];
      const _0x15e1b9 = Math.max(0, Math.trunc(Number(_0x56c715.mainVideoIndex) || 0));
      const _0x3a31d1 = _0x2aadd0[_0x15e1b9] || _0x2aadd0[0] || null;
      return !!this._getGenerationFailureMessage(_0x56c715) || !!String(_0x3a31d1?.error || "").trim();
    }
    _createErrorCard(_0xac4aed) {
      return createVideoGenerationErrorCard(_0xac4aed);
    }
    _formatDreaminaElapsed(_0x4ebcea) {
      const _0x332ec9 = Math.max(0, Math.floor(Number(_0x4ebcea || 0) / 1000));
      const _0x4ee1c7 = Math.floor(_0x332ec9 / 60);
      const _0x57519b = _0x332ec9 % 60;
      if (_0x4ee1c7 > 0) {
        return videoResultRenderText("elapsedMinutesSeconds", {
          minutes: _0x4ee1c7,
          seconds: String(_0x57519b).padStart(2, "0")
        });
      }
      return videoResultRenderText("elapsedSeconds", {
        seconds: _0x57519b
      });
    }
    async _loadAndDisplayVideo() {
      const _data = store.getState().nodes?.[this.nodeId] || this._data || {};
      if (isSegmentRetakeEditing(_data)) {
        return;
      }
      const _0x5de942 = Number(this._videoRenderEpoch || 0) + 1;
      this._videoRenderEpoch = _0x5de942;
      this._closeFullscreenForStaleResult(_data);
      this._syncCachedVideoObjectUrls(_data);
      let _0x155a0e = Number(this._videoSourceAttachToken || 0);
      const _0x2b6a36 = () => Number(this._videoRenderEpoch || 0) === _0x5de942 && Number(this._videoSourceAttachToken || 0) === _0x155a0e && (this._isHovered === true || this._isManualControl === true);
      const _data2 = this._data || {};
      const _0x22c8c2 = this._mustRenderTerminalVideoState(_data2);
      if (this._rendererMediaDeferred === true && !_0x22c8c2) {
        this._deferredVideoViewRefreshPending = true;
        this._showDeferredVideoPosterPreview();
        return;
      }
      if (this._deferredPosterImgEl && !_0x22c8c2) {
        this._showDeferredVideoPosterPreview();
      } else {
        this._removeDeferredVideoPosterPreview();
      }
      const videos = this._data.videos || [];
      if (videos.length === 0 && (this._data.videoUrl || this._data.localPath || this._data.thumbId)) {
        videos.push({
          videoUrl: this._data.videoUrl,
          thumbId: this._data.thumbId,
          localPath: this._data.localPath
        });
      }
      const _0x2e729f = (this._data.rhStatusMessage || "").trim();
      const rhStatusCode = this._data.rhStatusCode;
      const _0x5631ce = this._getGenerationFailureMessage(this._data);
      if (_0x5631ce && videos.length === 0) {
        this._videoSourceAttachToken = Number(this._videoSourceAttachToken || 0) + 1;
        this._releaseLocalVideoPlaybackObjectUrl();
        if (this.videoEl) {
          setVideoResultElementVisible(this.videoEl, false);
          this.videoEl.removeAttribute?.("src");
          this.videoEl.load?.();
        }
        setVideoResultElementVisible(this._placeholderEl, false);
        this._setVideoOverlaysVisible(false);
        if (this._multiVideosContainer) {
          this._multiVideosContainer.remove();
          this._multiVideosContainer = null;
        }
        const element_20bfb1 = this._ensureStatusOverlayEl();
        element_20bfb1.innerHTML = "";
        element_20bfb1.appendChild(this._createErrorCard(_0x5631ce));
        return;
      }
      if (_0x2e729f && videos.length === 0) {
        this._videoSourceAttachToken = Number(this._videoSourceAttachToken || 0) + 1;
        this._releaseLocalVideoPlaybackObjectUrl();
        if (this.videoEl) {
          setVideoResultElementVisible(this.videoEl, false);
          this.videoEl.removeAttribute?.("src");
          this.videoEl.load?.();
        }
        setVideoResultElementVisible(this._placeholderEl, false);
        this._setVideoOverlaysVisible(false);
        if (this._multiVideosContainer) {
          this._multiVideosContainer.remove();
          this._multiVideosContainer = null;
        }
        const element_6131e2 = this._ensureStatusOverlayEl();
        element_6131e2.innerHTML = "";
        element_6131e2.appendChild(this._createStatusCard(_0x2e729f, rhStatusCode));
        return;
      }
      this._clearStatusOverlay();
      const _0xccb66f = videos.length;
      if (_0xccb66f === 0) {
        this._videoSourceAttachToken = Number(this._videoSourceAttachToken || 0) + 1;
        this._releaseLocalVideoPlaybackObjectUrl();
        if (this.videoEl) {
          setVideoResultElementVisible(this.videoEl, false);
          this.videoEl.removeAttribute?.("src");
          this.videoEl.load?.();
        }
        setVideoResultElementVisible(this._placeholderEl, true);
        this._setVideoOverlaysVisible(false);
        if (this._multiVideosContainer) {
          this._multiVideosContainer.remove();
          this._multiVideosContainer = null;
        }
        return;
      }
      const mainVideoIndex = this._data.mainVideoIndex || 0;
      const _0x39cfbc = this._rendererThinVideoHydration === true;
      const _0x93da11 = this._lastVideoRenderWasThin === true;
      const _0x2df8ff = _0xccb66f > 1;
      const _0x39ae9b = !_0x39cfbc && _0x2df8ff && !!this._data.isVideosExpanded;
      const _0x3535f1 = Math.max(0, Math.min(_0xccb66f - 1, Math.trunc(Number(mainVideoIndex) || 0)));
      const _0x1e5636 = videos[Math.max(0, Math.min(_0xccb66f - 1, Math.trunc(Number(mainVideoIndex) || 0)))] || videos[0] || null;
      const _0x32045f = !!String(_0x1e5636?.error || "").trim();
      const _0x462d12 = this._isVideoMarkedUnavailable(_0x1e5636);
      const _0x15f2e7 = this._resolveVideoMetaSrcFromVideoData(_0x1e5636);
      if (_0x15f2e7 && !_0x462d12 && !_0x32045f) {
        this._maybeFetchVideoMeta(_0x15f2e7);
      }
      const _0x27c77c = (_0x5423f9, _0x244636) => {
        if (isVideoResultViewportBusy()) {
          return;
        }
        if (this._isVideoMarkedUnavailable(_0x244636)) {
          return;
        }
        const _0x3597a7 = this._resolveVideoMetaSrcFromVideoData(_0x244636);
        if (!_0x3597a7) {
          return;
        }
        if (!_0x3597a7.startsWith("/output/") && !_0x3597a7.startsWith("/data/")) {
          return;
        }
        if (this._isVideoThumbMarkedUnavailable(_0x244636, _0x3597a7)) {
          return;
        }
        const _0x145a40 = store.getState().nodes?.[this.nodeId] || {};
        const _0x336db8 = ["waiting", "processing"].includes(String(_0x145a40.mediaTaskStatus || "")) && ["videoFirstFrame", "videoPoster"].includes(String(_0x145a40.mediaTaskKind || ""));
        if (String(_0x244636?.videoThumbSrc || "").trim() === _0x3597a7) {
          if (String(_0x244636?.thumbUrl || "").trim() || _0x336db8) {
            return;
          }
        }
        const _0x9f3b22 = "out|" + this.nodeId + "|" + _0x5423f9 + "|" + _0x3597a7;
        if (this._videoThumbPending.has(_0x9f3b22)) {
          return;
        }
        this._videoThumbPending.add(_0x9f3b22);
        const _0x143991 = store.getState().nodes?.[this.nodeId];
        const _0x3436a = Array.isArray(_0x143991?.videos) ? _0x143991.videos : [];
        if (_0x5423f9 >= 0 && _0x5423f9 < _0x3436a.length) {
          const _0x3d65cd = _0x3436a[_0x5423f9];
          if (_0x3d65cd && typeof _0x3d65cd === "object" && String(_0x3d65cd.videoThumbSrc || "").trim() !== _0x3597a7) {
            const _0x4c0040 = _0x3436a.slice();
            _0x4c0040[_0x5423f9] = {
              ..._0x3d65cd,
              videoThumbSrc: _0x3597a7
            };
            store.updateNodeData(this.nodeId, {
              videos: _0x4c0040
            });
          }
        }
        api.fetchVideoFirstFrameThumbFromServer(_0x3597a7, {
          nodeId: this.nodeId,
          assetId: String(_0x244636?.assetId || _0x244636?.thumbId || "")
        }).then(_0x587c4f => {
          const _0x1a287f = String(_0x587c4f?.thumbUrl || _0x587c4f?.url || "").trim();
          if (!_0x1a287f) {
            return;
          }
          const state = store.getState();
          const _0x458ec8 = state.nodes?.[this.nodeId];
          if (!_0x458ec8) {
            return;
          }
          const _0x4d8df1 = Array.isArray(_0x458ec8.videos) ? _0x458ec8.videos : [];
          if (!(_0x5423f9 >= 0) || !(_0x5423f9 < _0x4d8df1.length)) {
            return;
          }
          const _0x125dfd = _0x4d8df1[_0x5423f9];
          if (!_0x125dfd || typeof _0x125dfd !== "object") {
            return;
          }
          const _0x102b35 = {
            ..._0x125dfd,
            videoThumbSrc: _0x3597a7,
            videoThumbUnavailableSource: ""
          };
          if (!String(_0x102b35.thumbUrl || "").trim() && _0x1a287f) {
            _0x102b35.thumbUrl = _0x1a287f;
          }
          const _0x4dd99f = _0x4d8df1.slice();
          _0x4dd99f[_0x5423f9] = _0x102b35;
          const _0x1d93af = {
            videos: _0x4dd99f
          };
          const _0x51640f = Number(_0x458ec8.mainVideoIndex);
          const _0x1348c7 = Number.isFinite(_0x51640f) ? Math.max(0, Math.trunc(_0x51640f)) : 0;
          if (_0x5423f9 === _0x1348c7) {
            _0x1d93af.videoThumbUnavailableSource = "";
          }
          if (_0x5423f9 === _0x1348c7) {
            if (!String(_0x458ec8.thumbUrl || "").trim() && _0x1a287f) {
              _0x1d93af.thumbUrl = _0x1a287f;
            }
          }
          store.updateNodeData(this.nodeId, _0x1d93af);
        }).catch(() => {
          const _data3 = store.getState().nodes?.[this.nodeId] || this._data || {};
          const _0x12029e = Array.isArray(_data3.videos) ? _data3.videos : [];
          const _0x2a201a = _0x12029e[_0x5423f9] || _0x244636 || {};
          const _0x28c0f2 = this._resolveVideoMetaSrcFromVideoData(_0x2a201a);
          if (_0x28c0f2 === _0x3597a7) {
            this._markVideoThumbUnavailable(_0x5423f9, _0x2a201a, _0x3597a7);
          }
        }).finally(() => {
          this._videoThumbPending.delete(_0x9f3b22);
        });
      };
      const _0x3d8371 = videos.map(_0x1aaacb => (_0x1aaacb.videoUrl || "") + "|" + (_0x1aaacb.localPath || "") + "|" + (_0x1aaacb.displayLocalPath || "") + "|" + (_0x1aaacb.thumbId || "") + "|" + (_0x1aaacb.error || "")).join("||");
      const _0x30af93 = _0x3d8371 !== this._lastVideosKeyStr;
      const _0x3c65e5 = mainVideoIndex !== this._lastMainIdx;
      const _0x13d076 = _0x39ae9b !== this._lastIsExpanded;
      const _0x3be0ea = _0x93da11 && !_0x39cfbc;
      const _0x3740a5 = !this._expandPanel || _0x30af93 || _0x3c65e5 || _0x13d076;
      this._lastVideosKeyStr = _0x3d8371;
      this._lastMainIdx = mainVideoIndex;
      this._lastIsExpanded = _0x39ae9b;
      this._lastVideoRenderWasThin = _0x39cfbc;
      if (!this._multiVideosContainer) {
        this._multiVideosContainer = document.createElement("div");
        this._multiVideosContainer.className = "multi-video-container";
        this.previewEl.appendChild(this._multiVideosContainer);
      }
      const _0x4c68bc = new Array(_0xccb66f).fill("");
      const _0x20edb1 = new Array(_0xccb66f).fill("");
      const _0x1d1c76 = [];
      const _0x348e21 = this._isHovered === true || this._isManualControl === true;
      const _0x370a5d = this._isManualControl === true ? "auto" : "metadata";
      for (let _0x298de9 = 0; _0x298de9 < _0xccb66f; _0x298de9++) {
        const _0x3f78d0 = videos[_0x298de9] || {};
        const _0x4c3a46 = this._isVideoMarkedUnavailable(_0x3f78d0);
        if (!_0x4c3a46) {
          _0x20edb1[_0x298de9] = this._resolveVideoResultPosterUrl(_0x3f78d0, {
            nodeData: this._data,
            allowNodeFallback: _0xccb66f <= 1 && _0x298de9 === _0x3535f1
          });
        }
        const _0x54e854 = _0x298de9 === _0x3535f1;
        const _0x493395 = _0x39ae9b || _0x54e854 && _0x348e21;
        if (_0x493395 && !_0x4c3a46) {
          let _0x200d59 = this._resolveVideoPlaybackUrl(_0x3f78d0);
          if (!_0x200d59 && _0x3f78d0.thumbId) {
            const _0x27092c = String(_0x3f78d0.thumbId || "");
            const _0x4c9626 = _0x27092c ? this._cachedVideoUrls.get(_0x27092c) : "";
            if (_0x4c9626) {
              _0x200d59 = _0x4c9626;
            } else {
              _0x1d1c76.push({
                i: _0x298de9,
                thumbId: _0x27092c
              });
            }
          }
          _0x4c68bc[_0x298de9] = _0x200d59;
        }
      }
      const set = new Set(_0x1d1c76.map(_0xe35505 => _0xe35505.i));
      const _0x5e8279 = _0x32045f || !_0x462d12 && (!!_0x4c68bc[_0x3535f1] || !!_0x20edb1[_0x3535f1]);
      setVideoResultElementVisible(this._placeholderEl, !_0x5e8279);
      this._setVideoOverlaysVisible(!_0x32045f && _0x5e8279 && !_0x39ae9b);
      if (!_0x32045f && _0x20edb1[_0x3535f1]) {
        if (!isVideoResultViewportBusy()) {
          ensureThumbDecoded(_0x20edb1[_0x3535f1]);
        }
      } else if (!_0x32045f) {
        _0x27c77c(_0x3535f1, _0x1e5636);
      }
      const _0x467609 = _0x486d96 => {
        if (this._isExpandedPickClosing) {
          return;
        }
        this._isExpandedPickClosing = true;
        const _0x5f0401 = this._root.querySelectorAll(".multi-flyout-panel > div");
        const _0x36ca02 = () => {
          const _0x556779 = videos[_0x486d96];
          if (!_0x556779 || typeof _0x556779 !== "object") {
            return {
              w: 0,
              h: 0,
              d: 0
            };
          }
          const _0x520d85 = Number(_0x556779.videoWidth || 0);
          const _0x31d41a = Number(_0x556779.videoHeight || 0);
          const _0x47fc8d = Number(_0x556779.duration);
          return {
            w: Number.isFinite(_0x520d85) ? _0x520d85 : 0,
            h: Number.isFinite(_0x31d41a) ? _0x31d41a : 0,
            d: _0x47fc8d
          };
        };
        const _0x302a78 = () => {
          const _0x5819ec = _0x36ca02();
          const _0x1f1710 = {
            ...buildSelectedVideoResultPresentationPatch(videos, _0x486d96)
          };
          if (_0x5819ec.w > 0 && _0x5819ec.h > 0) {
            _0x1f1710.selectedVideoWidth = _0x5819ec.w;
            _0x1f1710.selectedVideoHeight = _0x5819ec.h;
            _0x1f1710.videoWidth = _0x5819ec.w;
            _0x1f1710.videoHeight = _0x5819ec.h;
          }
          if (Number.isFinite(_0x5819ec.d) && _0x5819ec.d > 0) {
            _0x1f1710.videoDuration = _0x5819ec.d;
          }
          return _0x1f1710;
        };
        if (_0x5f0401.length > 0) {
          const offsetTop = this.previewEl.offsetTop;
          const _0x21e352 = 0;
          const _0x11a200 = offsetTop;
          _0x5f0401.forEach(_0x15a589 => {
            applyVideoResultGeometryAnimationStyle(_0x15a589, {
              transition: "all 0.35s cubic-bezier(0.6, -0.28, 0.735, 0.045)",
              opacity: "0",
              transform: "scale(0.01) rotate(-45deg)",
              filter: "blur(10px)",
              top: _0x11a200 + "px",
              left: _0x21e352 + "px"
            });
          });
          setTimeout(() => {
            store.updateNodeData(this.nodeId, _0x302a78());
            this._isExpandedPickClosing = false;
          }, 350);
        } else {
          store.updateNodeData(this.nodeId, _0x302a78());
          this._isExpandedPickClosing = false;
        }
      };
      const _0x2862b5 = (element_4dd454, _0x39812b) => {
        element_4dd454.innerHTML = _0x39812b ? "<span>" + _0xccb66f + " 个</span><svg width=\"16\" height=\"16\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\"><polyline points=\"9 18 15 12 9 6\"></polyline></svg>" : "<span>" + _0xccb66f + " 个</span><svg width=\"16\" height=\"16\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\"><polyline points=\"6 9 12 15 18 9\"></polyline></svg>";
        element_4dd454.classList?.toggle?.("is-expanded", _0x39812b === true);
      };
      if (_0x30af93 || !this._multiStackWrap || _0x3be0ea) {
        const _0x5e39fc = _0x3be0ea && !_0x32045f ? this._multiLayerEls?.[_0x3535f1] || null : null;
        if (_0x30af93 || !_0x5e39fc) {
          this._videoSourceAttachToken = Number(this._videoSourceAttachToken || 0) + 1;
          _0x155a0e = Number(this._videoSourceAttachToken || 0);
        }
        if (!_0x5e39fc) {
          this._multiVideosContainer.innerHTML = "";
          this._multiStackWrap = document.createElement("div");
          this._multiStackWrap.className = "multi-stack-wrap ai-video-result-stack";
        } else {
          this._multiToggleBtn?.remove?.();
        }
        this._multiLayerEls = [];
        this._multiErrorEls = [];
        this._multiToggleBtn = null;
        for (let _0x33a70b = _0xccb66f - 1; _0x33a70b >= 0; _0x33a70b--) {
          if (_0x39cfbc && _0x33a70b !== _0x3535f1) {
            continue;
          }
          if (_0x5e39fc && _0x33a70b === _0x3535f1) {
            this._multiLayerEls[_0x33a70b] = _0x5e39fc;
            continue;
          }
          const _0x493ab6 = String(videos[_0x33a70b]?.error || "").trim();
          if (_0x493ab6) {
            const _0x1b895d = this._createErrorCard(_0x493ab6);
            _0x1b895d.className = ((_0x1b895d.className || "") + " ai-video-result-error-layer").trim();
            this._multiErrorEls[_0x33a70b] = _0x1b895d;
            this._multiStackWrap.appendChild(_0x1b895d);
            continue;
          }
          const element = document.createElement("video");
          element.dataset.idx = String(_0x33a70b);
          if (_0x20edb1[_0x33a70b]) {
            element.poster = _0x20edb1[_0x33a70b];
          }
          const _0x536307 = _0x33a70b === _0x3535f1 && _0x348e21 && !_0x20edb1[_0x33a70b];
          if (_0x536307 && _0x4c68bc[_0x33a70b]) {
            const _0x108ba6 = await this._resolveLocalVideoPlaybackObjectUrl(_0x4c68bc[_0x33a70b], "ai-video:" + this.nodeId + ":slot:" + _0x33a70b);
            if (Number(this._videoRenderEpoch || 0) !== _0x5de942) {
              return;
            }
            await attachMediaElementPlaybackSource(element, _0x4c68bc[_0x33a70b], {
              playbackUrl: _0x108ba6,
              preload: _0x370a5d,
              warmRanges: false,
              load: false,
              shouldAssign: _0x2b6a36
            });
            if (!_0x2b6a36()) {
              return;
            }
            this._restorePreviewHoverPlaybackTime(element, _0x4c68bc[_0x33a70b]);
          }
          element.autoplay = false;
          element.loop = false;
          element.muted = true;
          element.playsInline = true;
          element.preload = _0x536307 ? _0x370a5d : "none";
          element.draggable = false;
          element.addEventListener("dragstart", event_231062 => event_231062.preventDefault());
          element.classList.add("v2-media-preview", "ai-video-result-layer");
          this._attachPreviewVideoRecovery(element, "preview");
          const _0x16d7f0 = () => {
            const _data3 = store.getState().nodes[this.nodeId] || this._data || {};
            const _0x53132d = Number(_data3.mainVideoIndex) || 0;
            const _0x47981b = Math.max(0, Math.trunc(_0x53132d));
            return _0x33a70b === _0x47981b;
          };
          const _0x41032a = (_0x3deda1, _0x3ef066, _0x287ceb) => {
            const _0x1b449f = store.getState().nodes[this.nodeId];
            if (!_0x1b449f) {
              return;
            }
            const _0x2775e3 = Array.isArray(_0x1b449f.videos) ? _0x1b449f.videos : [];
            const _0x5b8593 = _0x2775e3[_0x33a70b] || null;
            if (!_0x5b8593 || typeof _0x5b8593 !== "object") {
              return;
            }
            const _0x204301 = {
              ..._0x5b8593
            };
            let _0x56d751 = false;
            if (_0x3deda1 > 0 && Number(_0x204301.videoWidth || 0) !== _0x3deda1) {
              _0x204301.videoWidth = _0x3deda1;
              _0x56d751 = true;
            }
            if (_0x3ef066 > 0 && Number(_0x204301.videoHeight || 0) !== _0x3ef066) {
              _0x204301.videoHeight = _0x3ef066;
              _0x56d751 = true;
            }
            if (Number.isFinite(_0x287ceb) && _0x287ceb > 0 && Number(_0x204301.duration || 0) !== _0x287ceb) {
              _0x204301.duration = _0x287ceb;
              _0x56d751 = true;
            }
            if (!_0x56d751) {
              return;
            }
            const _0x5831ca = _0x2775e3.slice();
            _0x5831ca[_0x33a70b] = _0x204301;
            const _0x1d3ad5 = {
              videos: _0x5831ca
            };
            if (_0x16d7f0()) {
              if (_0x3deda1 > 0 && Number(_0x1b449f.videoWidth || 0) !== _0x3deda1) {
                _0x1d3ad5.videoWidth = _0x3deda1;
              }
              if (_0x3ef066 > 0 && Number(_0x1b449f.videoHeight || 0) !== _0x3ef066) {
                _0x1d3ad5.videoHeight = _0x3ef066;
              }
              if (_0x3deda1 > 0 && Number(_0x1b449f.selectedVideoWidth || 0) !== _0x3deda1) {
                _0x1d3ad5.selectedVideoWidth = _0x3deda1;
              }
              if (_0x3ef066 > 0 && Number(_0x1b449f.selectedVideoHeight || 0) !== _0x3ef066) {
                _0x1d3ad5.selectedVideoHeight = _0x3ef066;
              }
              if (Number.isFinite(_0x287ceb) && _0x287ceb > 0 && Number(_0x1b449f.videoDuration || 0) !== _0x287ceb) {
                _0x1d3ad5.videoDuration = _0x287ceb;
              }
              Object.assign(_0x1d3ad5, this._buildRhAiAppVideoResultDisplayPatch(_0x1b449f, _0x3deda1, _0x3ef066, getVideoResultMediaKey(_0x204301, _0x1b449f)));
            }
            store.updateNodeData(this.nodeId, _0x1d3ad5);
          };
          element.addEventListener("loadedmetadata", () => {
            this._clearVideoUnavailable(_0x33a70b, videos[_0x33a70b]);
            const videoWidth = element.videoWidth || 0;
            const videoHeight = element.videoHeight || 0;
            const _0x235a14 = Number(element.duration);
            _0x41032a(videoWidth, videoHeight, _0x235a14);
            if (_0x16d7f0()) {
              this._syncVideoControlsFromVideo(element);
            }
          });
          element.addEventListener("error", () => {
            const _data3 = store.getState().nodes[this.nodeId] || this._data || {};
            const _0x2e437a = Array.isArray(_data3.videos) ? _data3.videos : [];
            const _0x42e950 = _0x2e437a[_0x33a70b] || videos[_0x33a70b] || {};
            const _0x2bb52 = Number(_data3.mainVideoIndex);
            const _0x2dd346 = Number.isFinite(_0x2bb52) ? Math.max(0, Math.trunc(_0x2bb52)) : 0;
            if (_0x33a70b === _0x2dd346) {
              element.removeAttribute("poster");
              element.removeAttribute("src");
              try {
                element.load?.();
              } catch {}
              setVideoResultElementVisible(this._placeholderEl, true);
              this._setVideoOverlaysVisible(false);
              this._hideCenterIndicator();
              this._syncVideoControlsFromVideo(null);
            }
            this._markVideoUnavailable(_0x33a70b, _0x42e950);
          });
          element.addEventListener("timeupdate", () => {
            if (_0x16d7f0()) {
              this._clearPreviewPosterForVisibleFrame(element);
              this._syncVideoControlsFromVideo(element);
            }
          });
          const _0x5c9a1d = () => {
            if (_0x16d7f0()) {
              this._clearPreviewPosterForVisibleFrame(element);
            }
          };
          element.addEventListener("loadeddata", _0x5c9a1d);
          element.addEventListener("canplay", _0x5c9a1d);
          element.addEventListener("playing", _0x5c9a1d);
          element.addEventListener("pause", () => {
            if (_0x16d7f0()) {
              this._showPausedCenterIndicator();
              this._syncVideoControlsFromVideo(element);
            }
          });
          element.addEventListener("play", () => {
            if (_0x16d7f0()) {
              this._hideCenterIndicator();
              this._syncVideoControlsFromVideo(element);
            }
          });
          element.addEventListener("ended", () => {
            if (_0x16d7f0()) {
              this._handlePreviewVideoEnded(element);
            }
          });
          element.addEventListener("click", event_311552 => {
            const _0x20d637 = store.getState().nodes[this.nodeId];
            if (_0x20d637.isVideosExpanded) {
              event_311552.stopPropagation();
              _0x467609(this._lastMainIdx || 0);
              return;
            }
            if (event_311552.detail && event_311552.detail > 1) {
              return;
            }
            event_311552.stopPropagation();
            if (VideoKeyingController.isActiveFor(this.nodeId)) {
              return;
            }
            if (this._videoClickTimer) {
              clearTimeout(this._videoClickTimer);
            }
            this._videoClickTimer = setTimeout(() => {
              this._videoClickTimer = null;
              const _0x57a37a = store.getState().nodes[this.nodeId];
              if (_0x57a37a?.isVideosExpanded) {
                return;
              }
              if (VideoKeyingController.isActiveFor(this.nodeId)) {
                return;
              }
              this._toggleVideoPlayPause(element);
            }, 180);
          });
          element.addEventListener("dblclick", event_340d30 => {
            event_340d30.stopPropagation();
            if (VideoKeyingController.isActiveFor(this.nodeId)) {
              return;
            }
            if (this._videoClickTimer) {
              clearTimeout(this._videoClickTimer);
              this._videoClickTimer = null;
            }
            const _lastMainIdx = this._lastMainIdx || 0;
            const _0xf437bc = store.getState().nodes[this.nodeId];
            const videos2 = _0xf437bc.videos || [];
            const _0x474c94 = videos2[_lastMainIdx] || videos2[0];
            this._openFullScreenFromVideo(_0x474c94, element);
          });
          this._multiLayerEls[_0x33a70b] = element;
          if (element.parentNode !== this._multiStackWrap) {
            this._multiStackWrap.appendChild(element);
          }
        }
        if (_0x2df8ff && !_0x39cfbc) {
          this._multiToggleBtn = document.createElement("div");
          this._multiToggleBtn.className = "multi-toggle-btn";
          this._multiToggleBtn.addEventListener("pointerdown", event_20d038 => {
            if (event_20d038.button !== 0) {
              return;
            }
            event_20d038.preventDefault();
            event_20d038.stopPropagation();
            const _0x3c482e = store.getState().nodes[this.nodeId];
            const _0x59a765 = !!_0x3c482e.isVideosExpanded;
            if (_0x59a765) {
              const _0x532992 = this._root.querySelectorAll(".multi-flyout-panel > div");
              if (_0x532992.length > 0) {
                const offsetTop = this.previewEl.offsetTop;
                const _0x25b3ee = 0;
                const _0x255bfc = offsetTop;
                _0x532992.forEach(_0x57d2a5 => {
                  applyVideoResultGeometryAnimationStyle(_0x57d2a5, {
                    transition: "all 0.35s cubic-bezier(0.6, -0.28, 0.735, 0.045)",
                    opacity: "0",
                    transform: "scale(0.01) rotate(-45deg)",
                    filter: "blur(10px)",
                    top: _0x255bfc + "px",
                    left: _0x25b3ee + "px"
                  });
                });
                setTimeout(() => {
                  store.updateNodeData(this.nodeId, {
                    isVideosExpanded: false
                  });
                }, 350);
              } else {
                store.updateNodeData(this.nodeId, {
                  isVideosExpanded: false
                });
              }
            } else {
              store.updateNodeData(this.nodeId, {
                isVideosExpanded: true
              });
            }
          });
          this._multiToggleBtn.addEventListener("mouseenter", () => _0x2862b5(this._multiToggleBtn, true));
          this._multiToggleBtn.addEventListener("mouseleave", () => {
            const _0x2ea451 = store.getState().nodes[this.nodeId];
            _0x2862b5(this._multiToggleBtn, !!_0x2ea451.isVideosExpanded);
          });
          this._multiToggleBtn.addEventListener("click", event_2cdba8 => {
            event_2cdba8.preventDefault();
            event_2cdba8.stopPropagation();
          });
          this._multiStackWrap.appendChild(this._multiToggleBtn);
        }
        if (this._multiStackWrap.parentNode !== this._multiVideosContainer) {
          this._multiVideosContainer.appendChild(this._multiStackWrap);
        }
      }
      for (const _0x33e542 of _0x1d1c76) {
        const i = _0x33e542.i;
        const _0x640ed6 = String(_0x33e542.thumbId || "");
        if (!_0x640ed6 || this._cachedVideoUrls.has(_0x640ed6)) {
          continue;
        }
        this._resolveCachedVideoObjectUrl(_0x640ed6).then(_0x387ec8 => {
          if (Number(this._videoRenderEpoch || 0) !== _0x5de942) {
            return;
          }
          if (!_0x387ec8 || !this._isCachedVideoThumbIdCurrentForSlot(_0x640ed6, i)) {
            return;
          }
          const _0x5c6656 = this._multiLayerEls?.[i];
          if (!_0x5c6656 || !_0x5c6656.isConnected) {
            return;
          }
          if (!_0x39ae9b && i !== _0x3535f1) {
            return;
          }
          _0x5c6656.src = _0x387ec8;
          try {
            _0x5c6656.load?.();
          } catch {}
          if (i === _0x3535f1 && this._placeholderEl && isVideoResultElementVisible(this._placeholderEl)) {
            setVideoResultElementVisible(this._placeholderEl, false);
            this._setVideoOverlaysVisible(true);
          }
        }).catch(() => {});
      }
      if (this._multiToggleBtn) {
        _0x2862b5(this._multiToggleBtn, _0x39ae9b);
      }
      this._applyMuteStateToPreviewVideos();
      for (let _0x1e4766 = 0; _0x1e4766 < _0xccb66f; _0x1e4766++) {
        const _0xa8513b = _0x1e4766 === mainVideoIndex;
        const element_4232bf = this._multiLayerEls[_0x1e4766];
        const _0x498017 = this._multiErrorEls[_0x1e4766];
        if (element_4232bf) {
          const _0x1cde22 = _0x4c68bc[_0x1e4766] || "";
          const _0x26e84c = _0x20edb1[_0x1e4766] || "";
          const _0x46057f = String(element_4232bf.getAttribute("src") || "").trim();
          const _0x19d708 = _0xa8513b && _0x348e21;
          const _0x1dd27f = _0x19d708 ? _0x370a5d : "none";
          const isVideoResultFrameReady2 = isVideoResultFrameReady(element_4232bf, _0x1cde22);
          const _0x1907c2 = _0xa8513b && !_0x19d708 && isVideoResultFrameReady2 && !!_0x46057f;
          const _0xd2bbf6 = this._isPreviewPosterClearedForPlayback(element_4232bf);
          const _0x613267 = !!_0x26e84c && !_0xd2bbf6 && !isVideoResultFrameReady2;
          if (_0x613267 && element_4232bf.poster !== _0x26e84c) {
            element_4232bf.poster = _0x26e84c;
          } else if ((!_0x26e84c || _0xd2bbf6 || isVideoResultFrameReady2) && element_4232bf.poster) {
            element_4232bf.removeAttribute("poster");
          }
          if (element_4232bf.preload !== _0x1dd27f) {
            element_4232bf.preload = _0x1dd27f;
            if (_0x1dd27f === "auto" && _0x46057f && element_4232bf.paused && !this._isHovered && !this._isManualControl && Number(element_4232bf.readyState || 0) < 2) {
              try {
                element_4232bf.load?.();
              } catch {}
            }
          }
          if (_0x19d708) {
            if (!_0xa8513b && _0x26e84c && !_0x1cde22 && _0x46057f && element_4232bf.paused && !this._isHovered && !this._isManualControl) {
              element_4232bf.removeAttribute("src");
              element_4232bf.load?.();
            }
            if (_0x1cde22 && _0x46057f !== _0x1cde22 && !isMediaElementPlaybackSource(element_4232bf, _0x1cde22)) {
              const _0x2c38ae = await this._resolveLocalVideoPlaybackObjectUrl(_0x1cde22, "ai-video:" + this.nodeId + ":slot:" + _0x1e4766);
              if (Number(this._videoRenderEpoch || 0) !== _0x5de942) {
                return;
              }
              globalThis.window?.__runtimeCompareMark?.("ai-video-playback:attach", {
                nodeId: this.nodeId,
                slotIndex: _0x1e4766,
                sourceUrl: _0x1cde22,
                playbackUrl: _0x2c38ae
              });
              await attachMediaElementPlaybackSource(element_4232bf, _0x1cde22, {
                playbackUrl: _0x2c38ae,
                preload: _0x1dd27f,
                warmRanges: false,
                load: false,
                shouldAssign: _0x2b6a36,
                onSourceAssigned: () => {
                  this._clearPreviewPosterForVisibleFrame(element_4232bf);
                }
              });
              if (!_0x2b6a36()) {
                return;
              }
              this._restorePreviewHoverPlaybackTime(element_4232bf, _0x1cde22);
              this._clearPreviewPosterForVisibleFrame(element_4232bf);
            } else if (!_0x1cde22 && !_0x46057f && !_0x26e84c) {
              const _0x3eefa8 = videos[_0x1e4766] || {};
              const _0x58a765 = String(_0x3eefa8.thumbId || "");
              if (_0x58a765 && (_0x39ae9b || _0x1e4766 === _0x3535f1)) {
                if (this._cachedVideoUrls.has(_0x58a765)) {
                  element_4232bf.src = this._cachedVideoUrls.get(_0x58a765);
                } else if (!set.has(_0x1e4766)) {
                  this._resolveCachedVideoObjectUrl(_0x58a765).then(_0x164233 => {
                    if (Number(this._videoRenderEpoch || 0) !== _0x5de942) {
                      return;
                    }
                    if (!_0x164233 || !element_4232bf.isConnected || this._multiLayerEls?.[_0x1e4766] !== element_4232bf || !this._isCachedVideoThumbIdCurrentForSlot(_0x58a765, _0x1e4766)) {
                      return;
                    }
                    element_4232bf.src = _0x164233;
                    try {
                      element_4232bf.load?.();
                    } catch {}
                    if (_0x1e4766 === _0x3535f1) {
                      if (this._placeholderEl && isVideoResultElementVisible(this._placeholderEl)) {
                        setVideoResultElementVisible(this._placeholderEl, false);
                        this._setVideoOverlaysVisible(!_0x39ae9b);
                      }
                    }
                  }).catch(() => {});
                }
              }
            }
            if (_0xa8513b && _0x1cde22 && isMediaElementPlaybackSource(element_4232bf, _0x1cde22)) {
              this._clearPreviewPosterForVisibleFrame(element_4232bf);
            }
          } else if (_0x46057f && !_0x1907c2) {
            element_4232bf.removeAttribute("src");
            element_4232bf.load?.();
          }
          setVideoResultLayerActive(element_4232bf, _0xa8513b, _0xa8513b ? _0xccb66f + 1 : _0x1e4766);
        }
        if (_0x498017) {
          setVideoResultLayerActive(_0x498017, _0xa8513b, _0xa8513b ? _0xccb66f + 1 : _0x1e4766);
        }
      }
      const _0x41e98a = this._multiLayerEls[mainVideoIndex];
      if (_0x41e98a) {
        const videoWidth = _0x41e98a.videoWidth || 0;
        const videoHeight = _0x41e98a.videoHeight || 0;
        const _0x4ba22e = Number(_0x41e98a.duration);
        const _0x503bf7 = store.getState().nodes[this.nodeId];
        if (_0x503bf7) {
          const _0x517aab = {};
          if (videoWidth > 0 && Number(_0x503bf7.videoWidth || 0) !== videoWidth) {
            _0x517aab.videoWidth = videoWidth;
          }
          if (videoHeight > 0 && Number(_0x503bf7.videoHeight || 0) !== videoHeight) {
            _0x517aab.videoHeight = videoHeight;
          }
          if (videoWidth > 0 && Number(_0x503bf7.selectedVideoWidth || 0) !== videoWidth) {
            _0x517aab.selectedVideoWidth = videoWidth;
          }
          if (videoHeight > 0 && Number(_0x503bf7.selectedVideoHeight || 0) !== videoHeight) {
            _0x517aab.selectedVideoHeight = videoHeight;
          }
          if (Number.isFinite(_0x4ba22e) && _0x4ba22e > 0 && Number(_0x503bf7.videoDuration || 0) !== _0x4ba22e) {
            _0x517aab.videoDuration = _0x4ba22e;
          }
          Object.assign(_0x517aab, this._buildRhAiAppVideoResultDisplayPatch(_0x503bf7, videoWidth, videoHeight, getVideoResultMediaKey(_0x503bf7, _0x503bf7)));
          if (Object.keys(_0x517aab).length) {
            store.updateNodeData(this.nodeId, _0x517aab);
          }
        }
      }
      if (_0x41e98a && _0x41e98a.paused) {
        this._showPausedCenterIndicator();
      } else {
        this._hideCenterIndicator();
      }
      this._syncVideoControlsFromVideo(_0x41e98a || null);
      if (_0x39ae9b) {
        this._root.classList?.add?.("is-video-result-expanded");
        if (!_0x3740a5) {
          return;
        }
        const _0x5f4530 = _0xccb66f <= 2 ? _0xccb66f : 2;
        const _0x4d3c1b = Math.ceil(_0xccb66f / _0x5f4530);
        const _0x310e71 = 12;
        const offsetWidth = this.previewEl.offsetWidth;
        const offsetHeight = this.previewEl.offsetHeight;
        const offsetTop = this.previewEl.offsetTop;
        const _0x2257ad = _0x4d3c1b - 1;
        const _0x43566f = 0;
        const _0x53e3c5 = [];
        for (let _0x1bfe1e = 0; _0x1bfe1e < _0xccb66f; _0x1bfe1e++) {
          if (_0x1bfe1e !== mainVideoIndex) {
            _0x53e3c5.push({
              video: videos[_0x1bfe1e],
              url: _0x4c68bc[_0x1bfe1e],
              origIdx: _0x1bfe1e
            });
          }
        }
        if (this._expandPanel && this._expandPanel.parentNode) {
          this._expandPanel.parentNode.removeChild(this._expandPanel);
        }
        this._expandPanel = document.createElement("div");
        this._expandPanel.className = "multi-flyout-panel";
        const _0x595f3f = [];
        for (let _0x1f5469 = 0; _0x1f5469 < _0x4d3c1b; _0x1f5469++) {
          for (let _0x541472 = 0; _0x541472 < _0x5f4530; _0x541472++) {
            if (_0x1f5469 === _0x2257ad && _0x541472 === _0x43566f) {
              continue;
            }
            _0x595f3f.push({
              r: _0x1f5469,
              c: _0x541472
            });
          }
        }
        if (_0x4d3c1b === 2 && _0x5f4530 === 2) {
          _0x595f3f.length = 0;
          _0x595f3f.push({
            r: 1,
            c: 1
          });
          _0x595f3f.push({
            r: 0,
            c: 0
          });
          _0x595f3f.push({
            r: 0,
            c: 1
          });
        }
        for (let _0x2e8255 = 0; _0x2e8255 < _0x53e3c5.length; _0x2e8255++) {
          if (_0x2e8255 >= _0x595f3f.length) {
            break;
          }
          const r = _0x595f3f[_0x2e8255].r;
          const c = _0x595f3f[_0x2e8255].c;
          const {
            video: video,
            url: url,
            origIdx: origIdx
          } = _0x53e3c5[_0x2e8255];
          const _0xbc9930 = offsetTop + (r - _0x2257ad) * (offsetHeight + _0x310e71);
          const _0x374768 = c * (offsetWidth + _0x310e71);
          const _0x4b7e87 = offsetTop;
          const _0x4bde66 = 0;
          const element = document.createElement("div");
          element.className = "ai-video-expanded-result-cell";
          applyVideoResultGeometryAnimationStyle(element, {
            top: _0x4b7e87 + "px",
            left: _0x4bde66 + "px",
            width: offsetWidth + "px",
            height: offsetHeight + "px",
            opacity: "0",
            transform: "scale(0.2) rotate(-30deg)",
            filter: "blur(8px)",
            zIndex: String(12000 - _0x2e8255)
          });
          requestAnimationFrame(() => {
            setTimeout(() => {
              applyVideoResultGeometryAnimationStyle(element, {
                opacity: "1",
                top: _0xbc9930 + "px",
                left: _0x374768 + "px",
                transform: "scale(1) rotate(0deg)",
                filter: "blur(0px)"
              });
            }, _0x2e8255 * 60);
          });
          if (video.error) {
            const _0x308720 = this._createErrorCard(video.error);
            element.appendChild(_0x308720);
          } else {
            const element2 = document.createElement("video");
            element2.className = "ai-video-expanded-result-video";
            element2.dataset.idx = String(origIdx);
            element2.autoplay = false;
            element2.loop = false;
            element2.muted = true;
            element2.playsInline = true;
            const _0x5b34bb = _0x20edb1[origIdx] || "";
            if (_0x5b34bb) {
              element2.poster = _0x5b34bb;
            }
            element2.preload = url ? "auto" : "none";
            if (url) {
              element2.src = url;
            }
            attachVideoPlaybackRecovery(element2, {
              label: "ai-video:" + this.nodeId + ":expanded:" + origIdx,
              ensureSrc: () => this._ensureVideoSrcFor(element2, {
                forPlayback: true
              }),
              shouldRecover: () => element2.isConnected !== false && !element2.paused
            });
            element.appendChild(element2);
            if (!url && !_0x5b34bb && String(video?.thumbId || "").trim()) {
              this._ensureVideoSrcFor(element2, {
                forPlayback: true
              });
            }
          }
          const _0x46de9a = event_19de3b => {
            if (event_19de3b.type === "pointerdown" && event_19de3b.button !== 0) {
              return;
            }
            event_19de3b.preventDefault();
            event_19de3b.stopPropagation();
            _0x467609(origIdx);
          };
          element.addEventListener("pointerdown", _0x46de9a);
          element.addEventListener("click", _0x46de9a);
          element.addEventListener("dblclick", event_216f58 => {
            event_216f58.preventDefault();
            event_216f58.stopPropagation();
          });
          this._expandPanel.appendChild(element);
        }
        this._root.appendChild(this._expandPanel);
      } else {
        this._root.classList?.remove?.("is-video-result-expanded");
        if (this._expandPanel && this._expandPanel.parentNode) {
          this._expandPanel.parentNode.removeChild(this._expandPanel);
          this._expandPanel = null;
        }
      }
    }
    hydrateRendererThinVideoPresentation() {
      if (this._rendererThinVideoHydration !== true) {
        return false;
      }
      this._rendererThinVideoHydration = false;
      return this._loadAndDisplayVideo();
    }
    _resolveVideoDataPlaybackUrl(_0x5daada) {
      if (!_0x5daada) {
        return "";
      }
      return this._resolveMediaUrl(localPathToUrl(_0x5daada.displayLocalPath)) || this._resolveMediaUrl(localPathToUrl(_0x5daada.localPath)) || this._resolveMediaUrl(_0x5daada.videoUrl) || "";
    }
    async _openFullScreenFromVideo(_0x25fccf, element_21d8a5 = null) {
      try {
        this._activeFullscreenCleanup?.();
      } catch {}
      this._activeFullscreenCleanup = null;
      this._activeFullscreenVideoEl = null;
      this._activeFullscreenResultIdentity = "";
      const _0x49def0 = Number(this._fullscreenOpenEpoch || 0) + 1;
      this._fullscreenOpenEpoch = _0x49def0;
      const _0x2fada1 = () => Number(this._fullscreenOpenEpoch || 0) === _0x49def0;
      const _0x342f51 = this._getVideoResultIdentityKey(_0x25fccf);
      this._pendingFullscreenResultIdentity = _0x342f51;
      const _0x3d596e = () => {
        if (_0x2fada1() && this._pendingFullscreenResultIdentity === _0x342f51) {
          this._pendingFullscreenResultIdentity = "";
        }
      };
      const element = document.createElement("div");
      element.className = "ai-video-fullscreen-overlay";
      const videoCurrentSource = getVideoCurrentSource(element_21d8a5);
      const _0x4be03f = this._isManualLoopPlayback === true;
      if (element_21d8a5 && videoCurrentSource) {
        const parentNode = element_21d8a5.parentNode;
        const nextSibling = element_21d8a5.nextSibling;
        const _isManualControl = this._isManualControl;
        const _hoverManualPause = this._hoverManualPause;
        const _0x22c98a = {
          controls: element_21d8a5.controls,
          loop: element_21d8a5.loop,
          muted: element_21d8a5.muted,
          position: element_21d8a5.style.position,
          top: element_21d8a5.style.top,
          left: element_21d8a5.style.left,
          width: element_21d8a5.style.width,
          height: element_21d8a5.style.height,
          maxWidth: element_21d8a5.style.maxWidth,
          maxHeight: element_21d8a5.style.maxHeight,
          objectFit: element_21d8a5.style.objectFit,
          borderRadius: element_21d8a5.style.borderRadius,
          pointerEvents: element_21d8a5.style.pointerEvents,
          transform: element_21d8a5.style.transform,
          opacity: element_21d8a5.style.opacity,
          zIndex: element_21d8a5.style.zIndex,
          boxShadow: element_21d8a5.style.boxShadow
        };
        this._isManualControl = true;
        this._hoverManualPause = false;
        element_21d8a5.controls = true;
        element_21d8a5.loop = _0x4be03f;
        element_21d8a5.muted = !!this._isMuted;
        element_21d8a5.classList?.add?.("ai-video-fullscreen-source");
        applyVideoResultGeometryAnimationStyle(element_21d8a5, {
          position: "static",
          top: "",
          left: "",
          width: "auto",
          height: "auto",
          maxWidth: "90%",
          maxHeight: "90%",
          objectFit: "contain",
          borderRadius: "8px",
          pointerEvents: "auto",
          transform: "none",
          opacity: "1",
          zIndex: "",
          boxShadow: "0 0 50px var(--black-95)"
        });
        attachVideoPlaybackRecovery(element_21d8a5, {
          label: "ai-video:" + this.nodeId + ":fullscreen",
          minBufferAhead: 0.5,
          readyTimeoutMs: 350,
          recoveryDebounceMs: 150,
          recoveryCooldownMs: 500,
          shouldRecover: () => element_21d8a5.isConnected !== false && !element_21d8a5.paused
        });
        let _0x531bed = false;
        const _0x285217 = () => {
          if (_0x531bed) {
            return;
          }
          _0x531bed = true;
          document.removeEventListener?.("keydown", _0x312ee7, true);
          try {
            try {
              element_21d8a5.pause();
            } catch {}
            element_21d8a5.controls = _0x22c98a.controls;
            element_21d8a5.loop = _0x22c98a.loop;
            element_21d8a5.muted = _0x22c98a.muted;
            element_21d8a5.classList?.remove?.("ai-video-fullscreen-source");
            applyVideoResultGeometryAnimationStyle(element_21d8a5, {
              position: _0x22c98a.position,
              top: _0x22c98a.top,
              left: _0x22c98a.left,
              width: _0x22c98a.width,
              height: _0x22c98a.height,
              maxWidth: _0x22c98a.maxWidth,
              maxHeight: _0x22c98a.maxHeight,
              objectFit: _0x22c98a.objectFit,
              borderRadius: _0x22c98a.borderRadius,
              pointerEvents: _0x22c98a.pointerEvents,
              transform: _0x22c98a.transform,
              opacity: _0x22c98a.opacity,
              zIndex: _0x22c98a.zIndex,
              boxShadow: _0x22c98a.boxShadow
            });
          } catch {}
          if (parentNode) {
            const _0x21ffff = nextSibling?.parentNode === parentNode ? nextSibling : null;
            try {
              parentNode.insertBefore(element_21d8a5, _0x21ffff);
            } catch {
              try {
                parentNode.appendChild(element_21d8a5);
              } catch {}
            }
          }
          try {
            element.remove();
          } catch {}
          this._isManualControl = _isManualControl;
          this._hoverManualPause = _hoverManualPause;
          if (this._activeFullscreenCleanup === _0x285217) {
            this._activeFullscreenCleanup = null;
            this._activeFullscreenVideoEl = null;
            this._activeFullscreenResultIdentity = "";
          }
          try {
            this._attachPreviewVideoRecovery(element_21d8a5, "preview");
          } catch {}
        };
        const _0x312ee7 = event => {
          if (event?.key !== "Escape") {
            return;
          }
          event.preventDefault?.();
          event.stopPropagation?.();
          _0x285217();
        };
        element.addEventListener("click", _0xeec00c => {
          if (_0xeec00c.target === element) {
            _0x285217();
          }
        });
        element.appendChild(element_21d8a5);
        document.body.appendChild(element);
        document.addEventListener?.("keydown", _0x312ee7, true);
        this._activeFullscreenCleanup = _0x285217;
        this._activeFullscreenVideoEl = element_21d8a5;
        this._activeFullscreenResultIdentity = _0x342f51;
        _0x3d596e();
        playVideoWithRecovery(element_21d8a5, {
          label: "ai-video:" + this.nodeId + ":fullscreen",
          minBufferAhead: 0.5,
          readyTimeoutMs: 350,
          recoveryDebounceMs: 150,
          recoveryCooldownMs: 500,
          shouldRecover: () => element_21d8a5.isConnected !== false && !element_21d8a5.paused
        });
        return;
      }
      const element2 = document.createElement("video");
      let _0x1df040 = "";
      let _0x222ec2 = false;
      const _0x57ce66 = this._resolveVideoDataPlaybackUrl(_0x25fccf);
      const _0x1ba967 = String(_0x25fccf?.thumbId || "");
      const _0x4d5313 = Number(element_21d8a5?.currentTime || 0);
      const _0x57c05f = () => {
        if (!(_0x4d5313 > 0)) {
          return;
        }
        const _0x5aa648 = Number(element2.duration);
        const _0x503e6f = Number.isFinite(_0x5aa648) && _0x5aa648 > 0 ? Math.min(_0x4d5313, Math.max(0, _0x5aa648 - 0.05)) : _0x4d5313;
        try {
          element2.currentTime = _0x503e6f;
        } catch {}
      };
      element2.addEventListener("loadedmetadata", _0x57c05f, {
        once: true
      });
      const _0x1acad4 = videoCurrentSource || _0x57ce66;
      if (_0x1acad4) {
        try {
          await attachMediaElementPlaybackSource(element2, _0x1acad4, {
            preload: "auto",
            warmRanges: false,
            load: false,
            shouldAssign: _0x2fada1
          });
        } catch {
          _0x3d596e();
          return;
        }
        if (!_0x2fada1()) {
          clearDesktopMediaPlaybackSourceMetadata(element2);
          element2.removeAttribute?.("src");
          try {
            element2.load?.();
          } catch {}
          return;
        }
      } else if (_0x1ba967) {
        getImage(_0x1ba967).then(_0x2b571b => {
          if (!_0x2b571b || _0x222ec2 || !_0x2fada1() || element2.isConnected === false) {
            return;
          }
          const trackedMediaObjectUrl = createTrackedMediaObjectUrl(_0x2b571b, {
            kind: "video",
            ownerId: "ai-video:" + this.nodeId + ":fullscreen",
            sourceUrl: _0x1ba967
          });
          if (!trackedMediaObjectUrl) {
            return;
          }
          if (_0x222ec2 || !_0x2fada1() || element2.isConnected === false) {
            revokeTrackedMediaObjectUrl(trackedMediaObjectUrl);
            return;
          }
          _0x1df040 = trackedMediaObjectUrl;
          element2.src = _0x1df040;
          _0x57c05f();
          playVideoWithRecovery(element2, {
            label: "ai-video:" + this.nodeId + ":fullscreen",
            minBufferAhead: 0.5,
            readyTimeoutMs: 350,
            recoveryDebounceMs: 150,
            recoveryCooldownMs: 500,
            shouldRecover: () => element2.isConnected !== false && !element2.paused
          });
        }).catch(() => {});
      }
      attachVideoPlaybackRecovery(element2, {
        label: "ai-video:" + this.nodeId + ":fullscreen",
        minBufferAhead: 0.5,
        readyTimeoutMs: 350,
        recoveryDebounceMs: 150,
        recoveryCooldownMs: 500,
        shouldRecover: () => element2.isConnected !== false && !element2.paused
      });
      element2.preload = "auto";
      element2.controls = true;
      element2.autoplay = true;
      element2.loop = _0x4be03f;
      element2.muted = !!this._isMuted;
      element2.className = "ai-video-fullscreen-video";
      if (!_0x2fada1()) {
        return;
      }
      element.appendChild(element2);
      const _0xc23011 = () => {
        if (_0x222ec2) {
          return;
        }
        _0x222ec2 = true;
        document.removeEventListener?.("keydown", _0x16f95, true);
        try {
          element2.pause();
        } catch {}
        detachVideoPlaybackRecovery(element2);
        clearDesktopMediaPlaybackSourceMetadata(element2);
        element2.removeAttribute?.("src");
        try {
          element2.load?.();
        } catch {}
        element.remove();
        if (_0x1df040) {
          revokeTrackedMediaObjectUrl(_0x1df040);
          _0x1df040 = "";
        }
        if (this._activeFullscreenCleanup === _0xc23011) {
          this._activeFullscreenCleanup = null;
          this._activeFullscreenVideoEl = null;
          this._activeFullscreenResultIdentity = "";
        }
      };
      const _0x16f95 = event => {
        if (event?.key !== "Escape") {
          return;
        }
        event.preventDefault?.();
        event.stopPropagation?.();
        _0xc23011();
      };
      element.addEventListener("click", _0xbb6b34 => {
        if (_0xbb6b34.target === element) {
          _0xc23011();
        }
      });
      document.body.appendChild(element);
      document.addEventListener?.("keydown", _0x16f95, true);
      this._activeFullscreenCleanup = _0xc23011;
      this._activeFullscreenVideoEl = element2;
      this._activeFullscreenResultIdentity = _0x342f51;
      _0x3d596e();
      if (_0x1acad4) {
        playVideoWithRecovery(element2, {
          label: "ai-video:" + this.nodeId + ":fullscreen",
          minBufferAhead: 0.5,
          readyTimeoutMs: 350,
          recoveryDebounceMs: 150,
          recoveryCooldownMs: 500,
          shouldRecover: () => element2.isConnected !== false && !element2.paused
        });
      }
    }
  }
  return _0x1f8e5a.prototype;
}
