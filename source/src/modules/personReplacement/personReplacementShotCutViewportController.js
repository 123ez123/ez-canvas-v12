import { getMediaClipTimelineNextZoom, getMediaClipTimelineTrackWidthPx, getMediaClipTimelineZoomScrollLeft } from "../../components/media-clip/mediaClipTimelineModel.js";
import { PERSON_REPLACEMENT_CUT_BASE_VIEWPORT_WIDTH_PX, canSplitPersonReplacementShotCutRange, getPersonReplacementShotCutDisplayDuration, getPersonReplacementShotCutPositionAtTimelineSec, getPersonReplacementShotCutTotalDuration } from "./personReplacementShotCutModel.js";
import { getPersonReplacementShotCutRulerFrameRate, renderPersonReplacementShotCutRulerTicks } from "./personReplacementShotCutRendering.js";
function clamp(_0x446104, _0xb3bfc3, _0x5a64bf, _0x4a03c7 = _0xb3bfc3) {
  const _0x5e63c5 = Number(_0x446104);
  if (Number.isFinite(_0x5e63c5)) {
    return Math.min(_0x5a64bf, Math.max(_0xb3bfc3, _0x5e63c5));
  } else {
    return _0x4a03c7;
  }
}
function formatPreciseClock(_0x289fe3) {
  const _0x5459ef = Math.max(0, Number(_0x289fe3) || 0);
  const _0x24c397 = Math.floor(_0x5459ef / 60);
  const _0x1c709c = _0x5459ef - _0x24c397 * 60;
  return String(_0x24c397).padStart(2, "0") + ":" + _0x1c709c.toFixed(2).padStart(5, "0");
}
export function createPersonReplacementShotCutViewportController({
  session: _0xef9ec0,
  getRoot = () => null,
  renderIcon = () => ""
} = {}) {
  if (!_0xef9ec0?.workspaceState) {
    throw new TypeError("Shot cut viewport requires a session.");
  }
  const workspaceState = _0xef9ec0.workspaceState;
  const _0x3ca114 = () => workspaceState.isSubmitting || workspaceState.isSmartDetecting;
  const _0x5c70f7 = () => _0x3ca114() || workspaceState.isKeyframeCapturing;
  const _0x5aedcf = () => {
    const root = getRoot();
    const personReplacementShotCutTotalDuration = getPersonReplacementShotCutTotalDuration(workspaceState.draft);
    const personReplacementShotCutDisplayDuration = getPersonReplacementShotCutDisplayDuration(workspaceState.draft);
    const _0x35e6d5 = clamp(workspaceState.playheadSec, 0, personReplacementShotCutTotalDuration, 0);
    workspaceState.playheadSec = _0x35e6d5;
    if (!workspaceState.playheadElement) {
      workspaceState.playheadElement = root?.querySelector?.("[data-person-replacement-shot-cut-playhead]") || null;
    }
    workspaceState.playheadElement?.style?.setProperty?.("left", (personReplacementShotCutDisplayDuration > 0 ? _0x35e6d5 / personReplacementShotCutDisplayDuration * 100 : 0) + "%");
    if (!workspaceState.clockElement) {
      workspaceState.clockElement = root?.querySelector?.("[data-person-replacement-shot-cut-current-time]") || null;
    }
    if (workspaceState.clockElement) {
      workspaceState.clockElement.textContent = formatPreciseClock(_0x35e6d5);
    }
    const element_30dff1 = root?.querySelector?.("[data-person-replacement-action='split-shot-cut']");
    if (element_30dff1) {
      const personReplacementShotCutPositionAtTimelineSec = getPersonReplacementShotCutPositionAtTimelineSec(workspaceState.draft, _0x35e6d5);
      const _0x4ff18b = workspaceState.draft[personReplacementShotCutPositionAtTimelineSec.shotIndex];
      const _0x24af47 = Boolean(_0x4ff18b && canSplitPersonReplacementShotCutRange(_0x4ff18b, personReplacementShotCutPositionAtTimelineSec.sourceTimeSec - (Number(_0x4ff18b.startSec) || 0)));
      const isSubmitting = workspaceState.isSubmitting || workspaceState.isSmartDetecting || !_0x24af47;
      element_30dff1.disabled = isSubmitting;
      if (isSubmitting) {
        element_30dff1.setAttribute?.("disabled", "");
      } else {
        element_30dff1.removeAttribute?.("disabled");
      }
    }
  };
  const _0xe3789a = () => {
    const element_430dba = getRoot()?.querySelector?.("[data-person-replacement-action='undo-shot-cut']");
    if (!element_430dba) {
      return;
    }
    const isSubmitting = workspaceState.isSubmitting || workspaceState.isSmartDetecting || workspaceState.undoStack.length === 0;
    element_430dba.disabled = isSubmitting;
    if (isSubmitting) {
      element_430dba.setAttribute?.("disabled", "");
    } else {
      element_430dba.removeAttribute?.("disabled");
    }
  };
  const _0x359b3a = (_0x2b819b, {
    recordHistory = true
  } = {}) => {
    if (!Array.isArray(_0x2b819b)) {
      return false;
    }
    const _0x4987d7 = _0xef9ec0.commitDraft(_0x2b819b, {
      recordHistory: recordHistory
    });
    if (!_0x4987d7) {
      return false;
    }
    _0xe3789a();
    return true;
  };
  const _0x512485 = (_0x295df6 = "reset", {
    clientX = Number.NaN
  } = {}) => {
    if (!workspaceState.isOpen) {
      return false;
    }
    const root = getRoot();
    const element_5c4aa1 = root?.querySelector?.("[data-person-replacement-shot-timeline-scroll]");
    const element_5b0bd4 = root?.querySelector?.("[data-person-replacement-shot-cut-timeline]");
    if (!element_5c4aa1 || !element_5b0bd4) {
      return false;
    }
    const _0x5dc1c2 = Math.max(0.08, Number(workspaceState.timelineZoom) || 1);
    const _0xdfa4b3 = _0x295df6 === "reset" ? 1 : getMediaClipTimelineNextZoom({
      currentZoom: _0x5dc1c2,
      delta: _0x295df6 === "in" ? -1 : 1,
      minZoom: 0.08,
      maxZoom: 6
    });
    const _0x21cda8 = element_5c4aa1.getBoundingClientRect?.() || {
      left: 0,
      width: element_5c4aa1.clientWidth || 0
    };
    const _0x502093 = Math.max(1, Number(element_5c4aa1.clientWidth) || Number(_0x21cda8.width) || 1);
    const _0x343262 = clamp(Number.isFinite(Number(clientX)) ? Number(clientX) - Number(_0x21cda8.left || 0) : _0x502093 / 2, 0, _0x502093, _0x502093 / 2);
    const personReplacementShotCutDisplayDuration = getPersonReplacementShotCutDisplayDuration(workspaceState.draft);
    const mediaClipTimelineTrackWidthPx = getMediaClipTimelineTrackWidthPx({
      durationSec: getPersonReplacementShotCutTotalDuration(workspaceState.draft),
      viewportWidthPx: PERSON_REPLACEMENT_CUT_BASE_VIEWPORT_WIDTH_PX,
      zoom: _0x5dc1c2
    });
    const _0x312316 = clamp((Math.max(0, Number(element_5c4aa1.scrollLeft) || 0) + _0x343262) / Math.max(1, mediaClipTimelineTrackWidthPx) * personReplacementShotCutDisplayDuration, 0, personReplacementShotCutDisplayDuration, 0);
    const mediaClipTimelineTrackWidthPx2 = getMediaClipTimelineTrackWidthPx({
      durationSec: getPersonReplacementShotCutTotalDuration(workspaceState.draft),
      viewportWidthPx: PERSON_REPLACEMENT_CUT_BASE_VIEWPORT_WIDTH_PX,
      zoom: _0xdfa4b3
    });
    const mediaClipTimelineZoomScrollLeft = getMediaClipTimelineZoomScrollLeft({
      anchorSec: _0x312316,
      anchorX: _0x343262,
      durationSec: personReplacementShotCutDisplayDuration,
      trackWidthPx: mediaClipTimelineTrackWidthPx2,
      nextContentWidthPx: mediaClipTimelineTrackWidthPx2,
      viewportWidthPx: _0x502093
    });
    workspaceState.timelineZoom = _0xdfa4b3;
    element_5b0bd4.style?.setProperty?.("--media-clip-track-content-width", mediaClipTimelineTrackWidthPx2 + "px");
    element_5b0bd4.style?.setProperty?.("--media-clip-timeline-content-width", mediaClipTimelineTrackWidthPx2 + "px");
    const _0x2c9487 = element_5b0bd4.querySelector?.(".person-replacement-shot-cut-ruler");
    if (_0x2c9487) {
      _0x2c9487.innerHTML = renderPersonReplacementShotCutRulerTicks(getPersonReplacementShotCutTotalDuration(workspaceState.draft), mediaClipTimelineTrackWidthPx2, personReplacementShotCutDisplayDuration, getPersonReplacementShotCutRulerFrameRate(workspaceState.draft));
    }
    element_5c4aa1.scrollLeft = Math.max(0, Math.min(Math.max(0, mediaClipTimelineTrackWidthPx2 - _0x502093), Number(mediaClipTimelineZoomScrollLeft) || 0));
    _0x5aedcf();
    return Math.abs(_0xdfa4b3 - _0x5dc1c2) > 0.0001;
  };
  const _0x431bde = _0x35f1ec => {
    if (!workspaceState.isOpen || _0x3ca114()) {
      return false;
    }
    workspaceState.soundEnabled = !workspaceState.soundEnabled;
    const _0x3a7673 = getRoot()?.querySelector?.("[data-person-replacement-shot-cut-video]");
    if (_0x3a7673) {
      _0x3a7673.muted = !workspaceState.soundEnabled;
    }
    const _0x4790a2 = workspaceState.soundEnabled ? "关闭声音" : "打开声音";
    _0x35f1ec?.classList?.toggle?.("is-sound-enabled", workspaceState.soundEnabled);
    _0x35f1ec?.setAttribute?.("aria-pressed", String(workspaceState.soundEnabled));
    _0x35f1ec?.setAttribute?.("aria-label", _0x4790a2);
    _0x35f1ec?.setAttribute?.("data-tooltip", _0x4790a2);
    if (_0x35f1ec) {
      _0x35f1ec.innerHTML = renderIcon(workspaceState.soundEnabled ? "soundOn" : "soundOff");
    }
    return true;
  };
  return Object.freeze({
    applyTimelineZoom: _0x512485,
    commitDraft: _0x359b3a,
    isBusy: _0x3ca114,
    isDraftMutationBusy: _0x5c70f7,
    syncPlayhead: _0x5aedcf,
    syncUndoButton: _0xe3789a,
    toggleSound: _0x431bde
  });
}
