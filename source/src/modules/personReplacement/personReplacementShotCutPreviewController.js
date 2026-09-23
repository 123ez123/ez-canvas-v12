import { localPathToUrl } from "../../utils/localMediaPath.js";
import { PERSON_REPLACEMENT_CUT_DEFAULT_FPS, PERSON_REPLACEMENT_CUT_MIN_SEC, getPersonReplacementShotCutPositionAtTimelineSec, getPersonReplacementShotCutTimelineSec, getPersonReplacementShotCutTotalDuration } from "./personReplacementShotCutModel.js";
import { syncPersonReplacementVideoStageFrame } from "./personReplacementVideoPresentation.js";
function normalizeText(_0x2a5719) {
  return String(_0x2a5719 ?? "").trim();
}
function normalizeMediaUrl(_0x202cef) {
  const text = normalizeText(_0x202cef);
  if (!text) {
    return "";
  }
  return localPathToUrl(text) || text;
}
function clamp(_0x5020b4, _0x35a6c6, _0xf55a4e, _0x2c2922 = _0x35a6c6) {
  const _0x47c69b = Number(_0x5020b4);
  if (Number.isFinite(_0x47c69b)) {
    return Math.min(_0xf55a4e, Math.max(_0x35a6c6, _0x47c69b));
  } else {
    return _0x2c2922;
  }
}
export function createPersonReplacementShotCutPreviewController({
  session: _0xf2467a,
  mediaController: _0x2a4eff,
  viewportController: _0x17b206,
  getRoot = () => null,
  getProject = () => ({})
} = {}) {
  if (!_0xf2467a?.workspaceState || !_0xf2467a?.playback) {
    throw new TypeError("Shot cut preview requires a playback session.");
  }
  if (!_0x2a4eff || !_0x17b206) {
    throw new TypeError("Shot cut preview requires media and viewport owners.");
  }
  const workspaceState = _0xf2467a.workspaceState;
  const playback = _0xf2467a.playback;
  const _0x325fa7 = () => _0xf2467a.stopPlayback();
  const _0x3fd2de = _0x54b2cb => playback.isReverseActive() || _0x54b2cb?.paused === false;
  const _0x3b1d0f = () => {
    workspaceState.previewSeekToken += 1;
    _0xf2467a.cancelPreviewFrameWait();
  };
  const _0x2f3904 = () => _0xf2467a.clearPreviewMetadata();
  const _0x234605 = () => _0xf2467a.cancelHoverPreview();
  const _0x221e2d = (_0x4ef116 = {}) => {
    workspaceState.playheadSec = Number(_0x4ef116.timelineSec) || 0;
    workspaceState.previewShotId = normalizeText(_0x4ef116.shotId);
    _0x17b206.syncPlayhead();
  };
  const _0x2c55b6 = (_0x3dd3dc, _0x469129, _0x128b4b) => {
    if (!_0x469129 || _0x128b4b !== workspaceState.previewSeekToken || workspaceState.pendingPreviewSeek !== _0x469129 || _0x3dd3dc !== getRoot()?.querySelector?.("[data-person-replacement-shot-cut-video]")) {
      return false;
    }
    const _0x51f65f = Number(_0x469129.sourceSec);
    const _0x5f5b62 = Number(_0x469129.presentedSourceSec);
    const _0x4afa73 = Math.max(0.04, Number(_0x469129.toleranceSec) || 0);
    if (_0x469129.seeked !== true || !Number.isFinite(_0x51f65f) || !Number.isFinite(_0x5f5b62) || Math.abs(_0x5f5b62 - _0x51f65f) > _0x4afa73) {
      return false;
    }
    workspaceState.pendingPreviewSeek = null;
    workspaceState.previewFrameReadyToken = _0x128b4b;
    workspaceState.previewFrameCallbackId = null;
    workspaceState.previewFrameCallbackVideo = null;
    return true;
  };
  const _0x41e66b = (_0x109ad9, _0x328be0, _0x53ffbb) => {
    if (!_0x109ad9 || !_0x328be0 || _0x53ffbb !== workspaceState.previewSeekToken || workspaceState.pendingPreviewSeek !== _0x328be0) {
      return false;
    }
    _0xf2467a.cancelPreviewFrameWait();
    if (typeof _0x109ad9.requestVideoFrameCallback !== "function") {
      return false;
    }
    try {
      workspaceState.previewFrameCallbackVideo = _0x109ad9;
      workspaceState.previewFrameCallbackId = _0x109ad9.requestVideoFrameCallback((_0x179314, _0x471ffb = {}) => {
        if (_0x53ffbb !== workspaceState.previewSeekToken) {
          return;
        }
        workspaceState.previewFrameCallbackId = null;
        workspaceState.previewFrameCallbackVideo = null;
        const _0x37ab59 = Number(_0x471ffb?.mediaTime);
        _0x328be0.presentedSourceSec = Number.isFinite(_0x37ab59) ? _0x37ab59 : Number(_0x109ad9.currentTime);
        if (_0x2c55b6(_0x109ad9, _0x328be0, _0x53ffbb)) {
          _0xb17f7a(_0x109ad9);
        }
      });
      return true;
    } catch {
      workspaceState.previewFrameCallbackId = null;
      workspaceState.previewFrameCallbackVideo = null;
      return false;
    }
  };
  const _0x2ef093 = (_0x15b0db, _0xf13b33, {
    timelineSec = null,
    autoplay = false,
    hover = false,
    preservePlayhead = false
  } = {}) => {
    const text = normalizeText(_0x15b0db);
    const project = getProject();
    const _0x1e1760 = workspaceState.draft.find(_0x40d7ef => normalizeText(_0x40d7ef?.shotId) === text);
    const _0x486f0c = project.shots.find(_0x52a879 => _0x52a879.id === text) || project.shots.find(_0x178e82 => _0x178e82.id === normalizeText(_0x1e1760?.originShotId));
    const sourceMediaRef = _0x2a4eff.getSourceMediaRef(_0x486f0c?.sourceId);
    const root = getRoot();
    const element_2a7ff0 = root?.querySelector?.("[data-person-replacement-shot-cut-video]");
    if (!_0x486f0c || !sourceMediaRef || !element_2a7ff0) {
      return false;
    }
    const shotId = _0x1e1760?.shotId || _0x486f0c.id;
    const _0x151fc4 = Math.max(PERSON_REPLACEMENT_CUT_MIN_SEC, 1 / Math.max(1, Number(_0x1e1760?.outputFps) || PERSON_REPLACEMENT_CUT_DEFAULT_FPS));
    _0x3b1d0f();
    const previewSeekToken = workspaceState.previewSeekToken;
    const isFinite = timelineSec !== null && timelineSec !== undefined && Number.isFinite(Number(timelineSec));
    const _0x142940 = isFinite ? clamp(Number(timelineSec), 0, getPersonReplacementShotCutTotalDuration(workspaceState.draft), 0) : getPersonReplacementShotCutTimelineSec(workspaceState.draft, shotId, _0xf13b33);
    if (!hover) {
      workspaceState.hoverPreviewActive = false;
      workspaceState.hoverPreviewTimeSec = null;
      workspaceState.previewShotId = shotId;
      workspaceState.pendingPreviewSeek = {
        rangeId: shotId,
        sourceSec: Number(_0xf13b33) || 0,
        kind: preservePlayhead ? "boundary-preview" : "playhead",
        token: previewSeekToken,
        toleranceSec: Math.max(0.04, _0x151fc4 * 2),
        seeked: false,
        presentedSourceSec: Number.NaN
      };
      if (!preservePlayhead) {
        workspaceState.playheadSec = _0x142940;
        _0x17b206.syncPlayhead();
      }
      root?.querySelectorAll?.("[data-person-replacement-cut-shot-index]")?.forEach?.(element_41f362 => {
        const _0x9b0fbb = element_41f362.dataset?.shotId === shotId;
        element_41f362.classList?.toggle?.("is-previewing", _0x9b0fbb);
        element_41f362.setAttribute?.("aria-pressed", String(_0x9b0fbb));
        if (_0x9b0fbb) {
          element_41f362.setAttribute?.("data-selected-clip", "true");
        } else {
          element_41f362.removeAttribute?.("data-selected-clip");
        }
      });
    } else {
      workspaceState.pendingPreviewSeek = {
        rangeId: shotId,
        sourceSec: Number(_0xf13b33) || 0,
        kind: "hover",
        token: previewSeekToken,
        toleranceSec: Math.max(0.04, _0x151fc4 * 2),
        seeked: false,
        presentedSourceSec: Number.NaN
      };
    }
    const mediaUrl = normalizeMediaUrl(sourceMediaRef);
    const _0xe5ef97 = element_2a7ff0.dataset?.sourceId !== _0x486f0c.sourceId;
    let _0x477288 = false;
    const _0x36035b = () => {
      if (!autoplay || _0x1e1760?.isReversed === true || _0x477288) {
        return;
      }
      _0x477288 = true;
      try {
        const _0x2bb533 = _0x2a4eff.playPreviewVideo(element_2a7ff0);
        Promise.resolve(_0x2bb533).then(_0x3b62de => {
          if (_0x3b62de === false) {
            _0x477288 = false;
          }
        }, () => {
          _0x477288 = false;
        });
      } catch {
        _0x477288 = false;
      }
    };
    const _0x2964c6 = () => {
      _0x2f3904();
      syncPersonReplacementVideoStageFrame(element_2a7ff0);
      const pendingPreviewSeek = workspaceState.pendingPreviewSeek;
      let _0x38c510 = false;
      try {
        const _0x28f287 = Math.max(0, Number(_0xf13b33) || 0);
        if (!Number.isFinite(Number(element_2a7ff0.currentTime)) || Math.abs(Number(element_2a7ff0.currentTime) - _0x28f287) > 0.02) {
          element_2a7ff0.currentTime = _0x28f287;
          _0x38c510 = true;
        }
      } catch {}
      if (pendingPreviewSeek && !_0x38c510) {
        pendingPreviewSeek.seeked = element_2a7ff0.seeking !== true;
      }
      let _0x808a31 = false;
      if (pendingPreviewSeek && !_0x38c510 && !_0xe5ef97) {
        pendingPreviewSeek.presentedSourceSec = Number(element_2a7ff0.currentTime);
        _0x2c55b6(element_2a7ff0, pendingPreviewSeek, previewSeekToken);
      } else {
        _0x808a31 = _0x41e66b(element_2a7ff0, pendingPreviewSeek, previewSeekToken);
      }
      if (pendingPreviewSeek && !_0x808a31) {
        pendingPreviewSeek.presentedSourceSec = Number(element_2a7ff0.currentTime);
        _0x2c55b6(element_2a7ff0, pendingPreviewSeek, previewSeekToken);
      }
      if (autoplay && _0x1e1760?.isReversed === true) {
        playback.startReverse(element_2a7ff0, _0x142940);
      } else {
        _0x36035b();
      }
    };
    element_2a7ff0.preload = "auto";
    element_2a7ff0.muted = !workspaceState.soundEnabled;
    _0x2f3904();
    if (_0xe5ef97) {
      _0x325fa7();
      _0x2a4eff.attachPreviewMedia(element_2a7ff0, _0x486f0c.sourceId, mediaUrl);
      element_2a7ff0.addEventListener?.("loadedmetadata", _0x2964c6, {
        once: true
      });
      workspaceState.previewMetadataCleanup = () => {
        element_2a7ff0.removeEventListener?.("loadedmetadata", _0x2964c6);
      };
    } else if (Number(element_2a7ff0.readyState) >= 1) {
      _0x2964c6();
    } else {
      element_2a7ff0.addEventListener?.("loadedmetadata", _0x2964c6, {
        once: true
      });
      workspaceState.previewMetadataCleanup = () => {
        element_2a7ff0.removeEventListener?.("loadedmetadata", _0x2964c6);
      };
      _0x36035b();
    }
    if (autoplay && _0x1e1760?.isReversed !== true) {
      playback.startNative(element_2a7ff0);
    }
    return true;
  };
  const _0x5be8fe = (_0x35d0c1, {
    autoplay = false
  } = {}) => {
    if (!workspaceState.isOpen || _0x17b206.isBusy() || workspaceState.isKeyframeCapturing) {
      return false;
    }
    const personReplacementShotCutPositionAtTimelineSec = getPersonReplacementShotCutPositionAtTimelineSec(workspaceState.draft, _0x35d0c1);
    if (personReplacementShotCutPositionAtTimelineSec.shotIndex < 0) {
      return false;
    }
    return _0x2ef093(personReplacementShotCutPositionAtTimelineSec.shotId, personReplacementShotCutPositionAtTimelineSec.sourceTimeSec, {
      timelineSec: personReplacementShotCutPositionAtTimelineSec.timelineSec,
      autoplay: autoplay
    });
  };
  const _0x529a92 = () => {
    if (!workspaceState.isOpen || _0x17b206.isBusy() || workspaceState.isKeyframeCapturing) {
      return false;
    }
    const root = getRoot();
    const _0x2e10f8 = root?.querySelector?.("[data-person-replacement-shot-cut-video]");
    if (!_0x2e10f8) {
      return false;
    }
    if (_0x3fd2de(_0x2e10f8)) {
      _0x2e10f8.pause?.();
      _0x325fa7();
      return true;
    }
    const personReplacementShotCutTotalDuration = getPersonReplacementShotCutTotalDuration(workspaceState.draft);
    const personReplacementShotCutPositionAtTimelineSec = getPersonReplacementShotCutPositionAtTimelineSec(workspaceState.draft, workspaceState.playheadSec);
    const _0x24c7fb = Math.max(PERSON_REPLACEMENT_CUT_MIN_SEC, 1 / Math.max(1, Number(workspaceState.draft[personReplacementShotCutPositionAtTimelineSec.shotIndex]?.outputFps) || PERSON_REPLACEMENT_CUT_DEFAULT_FPS));
    if (workspaceState.playheadSec >= personReplacementShotCutTotalDuration - _0x24c7fb / 2) {
      workspaceState.playheadSec = 0;
    }
    workspaceState.hoverPreviewActive = false;
    workspaceState.hoverPreviewTimeSec = null;
    _0x234605();
    const element_a055c6 = root?.querySelector?.("[data-person-replacement-shot-cut-hover-playhead]");
    if (element_a055c6) {
      element_a055c6.hidden = true;
      element_a055c6.classList?.remove?.("is-visible");
    }
    return _0x5be8fe(workspaceState.playheadSec, {
      autoplay: true
    });
  };
  const _0x39fe03 = (_0x72a729, _0x1119fd = 1) => {
    const personReplacementShotCutPositionAtTimelineSec = getPersonReplacementShotCutPositionAtTimelineSec(workspaceState.draft, workspaceState.playheadSec);
    const _0x6c8c28 = Math.max(1, Number(workspaceState.draft[personReplacementShotCutPositionAtTimelineSec.shotIndex]?.outputFps) || PERSON_REPLACEMENT_CUT_DEFAULT_FPS);
    return _0x5be8fe(workspaceState.playheadSec + (Number(_0x72a729) < 0 ? -1 : 1) * Math.max(1, Number(_0x1119fd) || 1) / _0x6c8c28);
  };
  const _0xb17f7a = _0x250332 => {
    if (!workspaceState.isOpen || !_0x250332 || workspaceState.boundaryDrag) {
      return;
    }
    const pendingPreviewSeek = workspaceState.pendingPreviewSeek;
    const rangeId = pendingPreviewSeek?.rangeId || workspaceState.previewShotId;
    const index = workspaceState.draft.findIndex(_0x1df337 => normalizeText(_0x1df337?.shotId) === normalizeText(rangeId));
    const _0x4753ed = workspaceState.draft[index];
    if (!_0x4753ed) {
      return;
    }
    const _0xcce989 = Number(_0x250332.currentTime);
    if (!Number.isFinite(_0xcce989)) {
      return;
    }
    if (playback.isReverseActive()) {
      _0x17b206.syncPlayhead();
      return;
    }
    const _0x31539c = Math.max(PERSON_REPLACEMENT_CUT_MIN_SEC, 1 / Math.max(1, Number(_0x4753ed.outputFps) || PERSON_REPLACEMENT_CUT_DEFAULT_FPS));
    if (pendingPreviewSeek) {
      if (Number(pendingPreviewSeek.token) !== workspaceState.previewSeekToken) {
        return;
      }
      if (workspaceState.previewFrameReadyToken !== Number(pendingPreviewSeek.token)) {
        return;
      }
    }
    if (workspaceState.hoverPreviewActive && _0x250332.paused !== false) {
      return;
    }
    if (_0xcce989 >= Number(_0x4753ed.endSec) - _0x31539c / 2) {
      const _0xa0e3b1 = workspaceState.draft[index + 1];
      if (_0x250332.paused === false && _0xa0e3b1) {
        const personReplacementShotCutTimelineSec = getPersonReplacementShotCutTimelineSec(workspaceState.draft, _0xa0e3b1.shotId, _0xa0e3b1.startSec);
        _0x2ef093(_0xa0e3b1.shotId, _0xa0e3b1.startSec, {
          timelineSec: personReplacementShotCutTimelineSec,
          autoplay: true
        });
        return;
      }
      if (!_0xa0e3b1) {
        workspaceState.playheadSec = getPersonReplacementShotCutTotalDuration(workspaceState.draft);
        _0x250332.pause?.();
        _0x17b206.syncPlayhead();
        return;
      }
    }
    workspaceState.playheadSec = getPersonReplacementShotCutTimelineSec(workspaceState.draft, _0x4753ed.shotId, _0xcce989);
    _0x17b206.syncPlayhead();
  };
  return Object.freeze({
    armFrameWait: _0x41e66b,
    cancelFrameWait: _0x3b1d0f,
    cancelHoverPreview: _0x234605,
    clearPreviewMetadata: _0x2f3904,
    isPlaybackActive: _0x3fd2de,
    markFrameReady: _0x2c55b6,
    preview: _0x2ef093,
    seekTimeline: _0x5be8fe,
    stepTimeline: _0x39fe03,
    stopPlayback: _0x325fa7,
    syncPlaybackFromVideo: _0xb17f7a,
    syncTimelinePosition: _0x221e2d,
    togglePlayback: _0x529a92
  });
}
