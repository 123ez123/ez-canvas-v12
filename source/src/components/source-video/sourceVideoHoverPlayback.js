import { logVideoPlaybackEvent } from "../video-node/mediaPlaybackRecovery.js";
import { shouldKeepManualPlaybackPresentationActive } from "../shared/hoverVideoPlaybackLifecycle.js";
import { shouldActivateRendererMediaHoverPlayback } from "../../core/rendererDeferredMedia.js";
import { clearSourceVideoPlaybackFeedback } from "./sourceVideoPlaybackFeedback.js";
export function shouldActivateSourceVideoHoverPlayback(_0x11721c, _0x50c5cb) {
  const _0x5bc736 = typeof _0x11721c?.getStateRaw === "function" ? _0x11721c.getStateRaw() : _0x11721c?.getState?.();
  return shouldActivateRendererMediaHoverPlayback({
    viewport: _0x5bc736?.viewport,
    nodeCount: Number.isFinite(_0x5bc736?._nodeCount) ? _0x5bc736._nodeCount : Object.keys(_0x5bc736?.nodes || {}).length,
    isSelected: _0x5bc736?.selectedNodeIds?.includes?.(_0x50c5cb) === true
  });
}
export function syncSourceVideoPlaybackChromeVisibility(_0xff15, {
  forceHidden = false
} = {}) {
  const _0x400961 = forceHidden !== true && !!String(_0xff15?._currentSrc || "").trim() && (!!_0xff15?._isHovered || !!_0xff15?._isManualControl || !!_0xff15?._isManualLoopPlayback || !!_0xff15?._isSeeking);
  if (_0xff15?._controls?.style) {
    _0xff15._controls.style.opacity = _0x400961 ? "1" : "0";
    _0xff15._controls.style.pointerEvents = _0x400961 ? "auto" : "none";
  }
  if (_0xff15?._muteBtn?.style) {
    _0xff15._muteBtn.style.display = _0x400961 ? "flex" : "none";
    _0xff15._muteBtn.style.pointerEvents = _0x400961 ? "auto" : "none";
  }
  const _0x4d3165 = _0x400961 && (!!_0xff15?._isManualControl || !!_0xff15?._isManualLoopPlayback);
  if (_0xff15?._centerIndicator?.style) {
    _0xff15._centerIndicator.style.display = _0x4d3165 ? "flex" : "none";
  }
  if (!_0x4d3165 || _0xff15?._video?.paused === false) {
    _0xff15?._hideCenterIndicator?.();
  } else {
    _0xff15?._showPausedCenterIndicator?.();
  }
  return _0x400961;
}
export function deactivateSourceVideoHoverPlayback(_0x4ff404) {
  if (!_0x4ff404) {
    return false;
  }
  _0x4ff404._isHovered = false;
  const _video = _0x4ff404._video;
  const shouldKeepManualPlaybackPresentationActive2 = shouldKeepManualPlaybackPresentationActive(_0x4ff404, _video);
  if (!shouldKeepManualPlaybackPresentationActive2) {
    clearSourceVideoPlaybackFeedback(_0x4ff404);
  }
  if (!shouldKeepManualPlaybackPresentationActive2) {
    _0x4ff404._autoPlayToken++;
  }
  if (_video) {
    if (!shouldKeepManualPlaybackPresentationActive2) {
      _video.loop = false;
    }
    logVideoPlaybackEvent(_video, "hover-leave", {
      label: _0x4ff404._getPlaybackLabel("hover")
    });
    if (!shouldKeepManualPlaybackPresentationActive2) {
      _video.pause();
    }
  }
  _0x4ff404._hoverManualPause = false;
  if (!shouldKeepManualPlaybackPresentationActive2 && !_0x4ff404._isManualLoopPlayback) {
    _0x4ff404._isManualControl = false;
  }
  _0x4ff404._syncPlaybackChromeVisibility({
    forceHidden: !shouldKeepManualPlaybackPresentationActive2
  });
  _0x4ff404._syncRendererPlaybackPin();
  _0x4ff404._hoverPlaybackLifecycle?.deactivate?.({
    release: false
  });
  return !!_video;
}
export function releaseIdleSourceVideoHoverPlaybackMedia(_0x1cae64) {
  const _video = _0x1cae64?._video;
  if (!_video || _0x1cae64._isHovered === true || _0x1cae64._isManualControl === true || _0x1cae64._isManualLoopPlayback === true || _0x1cae64._isSeeking === true || _video.paused === false) {
    return false;
  }
  const _0x4de1a1 = String(_0x1cae64._currentSrc || "").trim();
  const _0xe84617 = Number(_video.currentTime || 0);
  _0x1cae64._replacePendingPlaybackResume(_0x4de1a1, _0xe84617);
  _0x1cae64._playbackSourceToken = Number(_0x1cae64._playbackSourceToken || 0) + 1;
  _0x1cae64._playbackSourcePromise = null;
  _0x1cae64._playbackSourcePromiseSource = "";
  _video.preload = "none";
  _0x1cae64._clearVideoElementSource();
  _0x1cae64._syncPosterFrameVisibility({
    force: !!_0x1cae64._lastPosterSrc
  });
  _0x1cae64._syncPlaybackChromeVisibility({
    forceHidden: true
  });
  return true;
}
