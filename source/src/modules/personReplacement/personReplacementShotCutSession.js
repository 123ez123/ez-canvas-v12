import { createPersonReplacementShotCutDraft, getPersonReplacementShotCutPositionAtTimelineSec, getPersonReplacementShotCutTimelineSec, getPersonReplacementShotCutTotalDuration, mergePersonReplacementShotCutRanges, movePersonReplacementShotCutBoundary, splitPersonReplacementShotCutAtTimelineSec } from "./personReplacementShotCutModel.js";
import { togglePersonReplacementShotReverseAtTimelineSec } from "./personReplacementShotReverse.js";
import { createPersonReplacementShotCutPlaybackController } from "./personReplacementShotCutPlaybackController.js";
const DEFAULT_TIMELINE_ZOOM = 1;
const SHOT_CUT_ACTIONS = Object.freeze({
  "edit-shot-cuts": "open",
  "toggle-shot-cut-smart-detect": "toggleSmartDetect",
  "set-shot-cut-smart-detect-mode": "setSmartDetectMode",
  "confirm-shot-cut-smart-detect": "confirmSmartDetect",
  "toggle-shot-cut-sound": "toggleSound",
  "toggle-shot-cut-reverse": "toggleReverse",
  "capture-shot-keyframe": "captureKeyframe",
  "undo-shot-cut": "undo",
  "reset-shot-cuts": "reset",
  "cancel-shot-cuts": "cancel",
  "confirm-shot-cuts": "confirm",
  "toggle-shot-cut-playback": "togglePlayback",
  "step-shot-cut": "step",
  "zoom-shot-cut-timeline": "zoom",
  "split-shot-cut": "split",
  "merge-shot-cuts": "merge",
  "preview-shot-cut": "preview"
});
function clone(_0x50dd75) {
  if (typeof structuredClone === "function") {
    try {
      return structuredClone(_0x50dd75);
    } catch {}
  }
  return JSON.parse(JSON.stringify(_0x50dd75));
}
function normalizeId(_0x3857ae) {
  return String(_0x3857ae ?? "").trim();
}
function resolveProjectIdentity(_0x2f80cd = {}) {
  return normalizeId(_0x2f80cd.id || _0x2f80cd.projectId || _0x2f80cd.sessionId);
}
function createInitialState() {
  return {
    isOpen: false,
    isOpening: false,
    motion: "",
    draft: [],
    initialDraft: [],
    undoStack: [],
    isSubmitting: false,
    isKeyframeCapturing: false,
    isSmartDetectOpen: false,
    isSmartDetecting: false,
    smartDetectionToken: 0,
    previewShotId: "",
    playheadSec: 0,
    hoverPreviewActive: false,
    hoverPreviewTimeSec: null,
    timelineZoom: DEFAULT_TIMELINE_ZOOM,
    soundEnabled: false,
    selectedShotIds: [],
    openingCleanup: null,
    motionTimer: 0,
    boundaryDrag: null,
    previewMetadataCleanup: null,
    bufferedWarmupCleanup: null,
    pendingPreviewSeek: null,
    hoverPreviewRaf: 0,
    hoverPreviewRequest: null,
    playheadElement: null,
    clockElement: null,
    bufferedVideo: null,
    bufferedSourceId: "",
    bufferedMediaRef: "",
    boundPreviewVideos: new WeakSet(),
    previewSeekToken: 0,
    previewFrameReadyToken: 0,
    previewFrameCallbackId: null,
    previewFrameCallbackVideo: null
  };
}
function clampTimelineSec(_0x4eee3b, _0x1ca4d2) {
  const personReplacementShotCutTotalDuration = getPersonReplacementShotCutTotalDuration(_0x4eee3b);
  return Math.min(personReplacementShotCutTotalDuration, Math.max(0, Number(_0x1ca4d2) || 0));
}
export function createPersonReplacementShotCutSession({
  initialProject = {},
  windowObject = globalThis,
  releasePreviewBuffer = () => {},
  stopPlayback = () => {},
  playbackControllerOptions = null,
  onBoundaryDragStopped = () => {},
  onReverseRequested = () => {},
  onDetectionRequested = () => []
} = {}) {
  const initialState = createInitialState();
  let projectIdentity = resolveProjectIdentity(initialProject);
  let _0x1de379 = false;
  let _0x15313 = null;
  let _0x222f6b = Object.freeze({});
  const _0xad38a8 = playbackControllerOptions ? createPersonReplacementShotCutPlaybackController(playbackControllerOptions) : null;
  const _0x19323f = () => !_0x1de379;
  const _0x3a024f = () => {
    initialState.openingCleanup?.();
    initialState.openingCleanup = null;
  };
  const _0x555a58 = () => {
    if (!initialState.motionTimer) {
      return false;
    }
    windowObject?.clearTimeout?.(initialState.motionTimer);
    initialState.motionTimer = 0;
    return true;
  };
  const _0x42295 = () => {
    initialState.boundaryDrag?.cleanup?.();
    initialState.boundaryDrag = null;
    onBoundaryDragStopped();
  };
  const _0x580833 = () => {
    initialState.previewMetadataCleanup?.();
    initialState.previewMetadataCleanup = null;
  };
  const _0x1a8364 = () => {
    initialState.bufferedWarmupCleanup?.();
    initialState.bufferedWarmupCleanup = null;
  };
  const _0x2f1613 = () => {
    if (initialState.hoverPreviewRaf) {
      try {
        windowObject?.cancelAnimationFrame?.(initialState.hoverPreviewRaf);
      } catch {}
      try {
        windowObject?.clearTimeout?.(initialState.hoverPreviewRaf);
      } catch {}
      initialState.hoverPreviewRaf = 0;
    }
    initialState.hoverPreviewRequest = null;
  };
  const _0x1d40c9 = () => {
    _0x1a8364();
    _0x15313?.();
    _0x15313 = null;
    if (initialState.bufferedVideo !== null) {
      const bufferedVideo = initialState.bufferedVideo;
      releasePreviewBuffer(bufferedVideo);
      try {
        bufferedVideo.pause?.();
      } catch {}
      try {
        bufferedVideo.removeAttribute?.("src");
        bufferedVideo.load?.();
      } catch {}
      initialState.bufferedVideo = null;
      initialState.bufferedSourceId = "";
      initialState.bufferedMediaRef = "";
      return true;
    }
    return false;
  };
  const _0x1b0853 = () => {
    _0xad38a8?.stop?.();
    stopPlayback();
    initialState.hoverPreviewActive = false;
    initialState.hoverPreviewTimeSec = null;
  };
  const _0x426fc4 = () => {
    const previewFrameCallbackVideo = initialState.previewFrameCallbackVideo;
    const previewFrameCallbackId = initialState.previewFrameCallbackId;
    if (previewFrameCallbackId != null && previewFrameCallbackVideo?.cancelVideoFrameCallback) {
      try {
        previewFrameCallbackVideo.cancelVideoFrameCallback(previewFrameCallbackId);
      } catch {}
    }
    initialState.previewFrameCallbackId = null;
    initialState.previewFrameCallbackVideo = null;
  };
  const _0x43e633 = ({
    releaseBuffer: _0xb56106 = true
  } = {}) => {
    _0x3a024f();
    _0x555a58();
    _0x42295();
    _0x580833();
    _0x1a8364();
    _0x2f1613();
    _0x426fc4();
    _0x1b0853();
    const bufferedVideo = initialState.bufferedVideo;
    const bufferedSourceId = initialState.bufferedSourceId;
    const bufferedMediaRef = initialState.bufferedMediaRef;
    if (_0xb56106) {
      _0x1d40c9();
    }
    const _0x3b8088 = initialState.smartDetectionToken + 1;
    const boundPreviewVideos = initialState.boundPreviewVideos;
    Object.assign(initialState, createInitialState(), {
      smartDetectionToken: _0x3b8088,
      boundPreviewVideos: boundPreviewVideos,
      ...(!_0xb56106 && bufferedVideo ? {
        bufferedVideo: bufferedVideo,
        bufferedSourceId: bufferedSourceId,
        bufferedMediaRef: bufferedMediaRef
      } : {})
    });
  };
  const _0x134711 = (_0x121346 = initialProject, _0x420b1c = null) => {
    if (!_0x19323f()) {
      return false;
    }
    const _0x20cd8e = Array.isArray(_0x420b1c) ? clone(_0x420b1c) : createPersonReplacementShotCutDraft(_0x121346);
    if (!_0x20cd8e.length) {
      return false;
    }
    projectIdentity = resolveProjectIdentity(_0x121346);
    _0x1b0853();
    const boundPreviewVideos = initialState.boundPreviewVideos;
    const bufferedVideo = initialState.bufferedVideo;
    const bufferedSourceId = initialState.bufferedSourceId;
    const bufferedMediaRef = initialState.bufferedMediaRef;
    Object.assign(initialState, createInitialState(), {
      isOpen: true,
      draft: _0x20cd8e,
      initialDraft: clone(_0x20cd8e),
      previewShotId: normalizeId(_0x121346?.workspace?.selectedShotId || _0x20cd8e[0]?.shotId),
      soundEnabled: initialState.soundEnabled,
      timelineZoom: initialState.timelineZoom,
      smartDetectionToken: initialState.smartDetectionToken + 1,
      boundPreviewVideos: boundPreviewVideos,
      ...(bufferedVideo ? {
        bufferedVideo: bufferedVideo,
        bufferedSourceId: bufferedSourceId,
        bufferedMediaRef: bufferedMediaRef
      } : {})
    });
    return true;
  };
  const _0x244132 = ({
    releaseBuffer: _0x1185ed = false
  } = {}) => {
    if (!_0x19323f()) {
      return false;
    }
    const isOpen = initialState.isOpen || initialState.isOpening || Boolean(initialState.motion);
    _0x43e633({
      releaseBuffer: _0x1185ed
    });
    return isOpen;
  };
  const _0x33a3fe = (_0x27ad8c = {}) => {
    if (!_0x19323f()) {
      return false;
    }
    const projectIdentity2 = resolveProjectIdentity(_0x27ad8c);
    if (projectIdentity2 === projectIdentity) {
      return false;
    }
    projectIdentity = projectIdentity2;
    _0x43e633({
      releaseBuffer: true
    });
    return true;
  };
  const _0x55f0b4 = (_0x438a56, {
    recordHistory = true
  } = {}) => {
    if (!_0x19323f() || !initialState.isOpen || !Array.isArray(_0x438a56)) {
      return false;
    }
    if (JSON.stringify(initialState.draft) === JSON.stringify(_0x438a56)) {
      return false;
    }
    if (recordHistory) {
      initialState.undoStack.push(clone(initialState.draft));
      if (initialState.undoStack.length > 50) {
        initialState.undoStack.shift();
      }
    }
    initialState.draft = clone(_0x438a56);
    const set = new Set(initialState.draft.map(_0x4e11fc => normalizeId(_0x4e11fc?.shotId)).filter(Boolean));
    initialState.selectedShotIds = initialState.selectedShotIds.filter(_0x3a22ab => set.has(_0x3a22ab));
    initialState.playheadSec = clampTimelineSec(initialState.draft, initialState.playheadSec);
    return true;
  };
  const _0x2ad128 = () => {
    if (!_0x19323f() || !initialState.isOpen || !initialState.undoStack.length) {
      return false;
    }
    initialState.draft = initialState.undoStack.pop();
    initialState.playheadSec = clampTimelineSec(initialState.draft, initialState.playheadSec);
    const personReplacementShotCutPositionAtTimelineSec = getPersonReplacementShotCutPositionAtTimelineSec(initialState.draft, initialState.playheadSec);
    initialState.previewShotId = personReplacementShotCutPositionAtTimelineSec.shotId || initialState.draft[0]?.shotId || "";
    initialState.selectedShotIds = [];
    return true;
  };
  const _0x3d9fdb = () => {
    if (!_0x19323f() || !initialState.isOpen) {
      return false;
    }
    const _0x339179 = _0x55f0b4(initialState.initialDraft);
    if (_0x339179) {
      initialState.selectedShotIds = [];
    }
    return _0x339179;
  };
  const _0x170570 = () => {
    if (!_0x19323f() || !initialState.isOpen) {
      return false;
    }
    const _0x3a9332 = splitPersonReplacementShotCutAtTimelineSec(initialState.draft, initialState.playheadSec);
    if (_0x3a9332 === initialState.draft || _0x3a9332.length === initialState.draft.length) {
      return false;
    }
    const personReplacementShotCutPositionAtTimelineSec = getPersonReplacementShotCutPositionAtTimelineSec(_0x3a9332, initialState.playheadSec);
    _0x55f0b4(_0x3a9332);
    initialState.previewShotId = personReplacementShotCutPositionAtTimelineSec.shotId || initialState.previewShotId;
    initialState.selectedShotIds = [];
    return true;
  };
  const _0x39e5ac = () => {
    if (!_0x19323f() || !initialState.isOpen) {
      return false;
    }
    const _0x11c291 = initialState.selectedShotIds.map(_0x3d7f58 => initialState.draft.findIndex(_0x5c320a => normalizeId(_0x5c320a?.shotId) === normalizeId(_0x3d7f58))).filter(_0x327319 => _0x327319 >= 0).sort((_0x3eed42, _0x4ca775) => _0x3eed42 - _0x4ca775);
    const _0x15f847 = _0x11c291[0];
    const _0x1dce19 = mergePersonReplacementShotCutRanges(initialState.draft, initialState.selectedShotIds, {
      preferredShotId: initialState.previewShotId
    });
    if (_0x1dce19 === initialState.draft || !_0x55f0b4(_0x1dce19)) {
      return false;
    }
    const _0x454d8c = initialState.draft[_0x15f847];
    initialState.selectedShotIds = [];
    initialState.previewShotId = normalizeId(_0x454d8c?.shotId);
    initialState.playheadSec = getPersonReplacementShotCutTimelineSec(initialState.draft, _0x454d8c?.shotId, _0x454d8c?.startSec);
    return true;
  };
  const _0x348991 = (_0x44c39c, _0x671ed5, {
    recordHistory = true
  } = {}) => {
    if (!_0x19323f() || !initialState.isOpen) {
      return false;
    }
    const _0x38df1b = movePersonReplacementShotCutBoundary(initialState.draft, _0x44c39c, _0x671ed5);
    return _0x55f0b4(_0x38df1b, {
      recordHistory: recordHistory
    });
  };
  const _0x486379 = async (_0x251fd8 = initialState.playheadSec) => {
    if (!_0x19323f() || !initialState.isOpen) {
      return false;
    }
    const _0x3a213b = clone(initialState.draft);
    const _0x4c228e = togglePersonReplacementShotReverseAtTimelineSec(initialState.draft, _0x251fd8);
    if (!_0x4c228e?.draft || !_0x55f0b4(_0x4c228e.draft)) {
      return false;
    }
    const _0x4b64a1 = initialState.draft[_0x4c228e.position?.shotIndex];
    try {
      await onReverseRequested({
        shotId: _0x4c228e.position?.shotId || _0x4b64a1?.shotId || "",
        originShotId: _0x4b64a1?.originShotId || _0x4b64a1?.shotId || "",
        isReversed: _0x4c228e.isReversed === true
      });
      return true;
    } catch (error_1bbec8) {
      initialState.draft = _0x3a213b;
      initialState.undoStack.pop();
      throw error_1bbec8;
    }
  };
  const _0x3f8f52 = async (_0x10d3d6 = {}) => {
    if (!_0x19323f() || !initialState.isOpen || initialState.isSmartDetecting) {
      return false;
    }
    const _0x7060c2 = ++initialState.smartDetectionToken;
    initialState.isSmartDetecting = true;
    initialState.isSmartDetectOpen = false;
    try {
      const _0x34bd00 = await onDetectionRequested(_0x10d3d6);
      if (_0x1de379 || !initialState.isOpen || _0x7060c2 !== initialState.smartDetectionToken || !Array.isArray(_0x34bd00) || !_0x34bd00.length) {
        return false;
      }
      _0x55f0b4(_0x34bd00);
      initialState.playheadSec = 0;
      initialState.previewShotId = _0x34bd00[0]?.shotId || "";
      initialState.selectedShotIds = [];
      return true;
    } finally {
      if (!_0x1de379 && _0x7060c2 === initialState.smartDetectionToken) {
        initialState.isSmartDetecting = false;
      }
    }
  };
  const _0x133897 = () => ({
    isOpen: initialState.isOpen,
    isOpening: initialState.isOpening,
    motion: initialState.motion,
    draft: clone(initialState.draft),
    initialDraft: clone(initialState.initialDraft),
    canUndo: initialState.undoStack.length > 0,
    isSubmitting: initialState.isSubmitting,
    isKeyframeCapturing: initialState.isKeyframeCapturing,
    isSmartDetectOpen: initialState.isSmartDetectOpen,
    isSmartDetecting: initialState.isSmartDetecting,
    previewShotId: initialState.previewShotId,
    playheadSec: initialState.playheadSec,
    hoverPreviewActive: initialState.hoverPreviewActive,
    hoverPreviewTimeSec: initialState.hoverPreviewTimeSec,
    timelineZoom: initialState.timelineZoom,
    soundEnabled: initialState.soundEnabled,
    selectedShotIds: [...initialState.selectedShotIds]
  });
  const _0x35e168 = (_0x3c248b = {}) => ({
    cutEditorOpen: initialState.isOpen,
    cutEditorOpening: initialState.isOpening,
    cutEditorMotion: initialState.motion,
    cutEditorDraft: initialState.draft,
    cutEditorSubmitting: initialState.isSubmitting,
    cutEditorKeyframeCapturing: initialState.isKeyframeCapturing,
    cutEditorSmartDetectOpen: initialState.isSmartDetectOpen,
    cutEditorSmartDetecting: initialState.isSmartDetecting,
    cutEditorPreviewShotId: initialState.previewShotId,
    cutEditorPlayheadSec: initialState.playheadSec,
    cutEditorTimelineZoom: initialState.timelineZoom,
    cutEditorSoundEnabled: initialState.soundEnabled,
    cutEditorSelectedShotIds: [...initialState.selectedShotIds],
    cutEditorBufferedMediaRef: initialState.bufferedVideo ? initialState.bufferedMediaRef : "",
    cutEditorCanUndo: initialState.undoStack.length > 0,
    ..._0x3c248b
  });
  const _0xe2dafe = () => {
    if (_0x1de379) {
      return;
    }
    _0x43e633({
      releaseBuffer: true
    });
    _0x1de379 = true;
  };
  const _0x21fa84 = (_0x4df50b = {}) => {
    if (!_0x19323f()) {
      return false;
    }
    _0x222f6b = Object.freeze({
      ..._0x4df50b
    });
    return true;
  };
  const _0xaedb79 = (_0x3f6cec, _0x83c51d = {}) => {
    if (!_0x19323f()) {
      return false;
    }
    const _0x5ed7d0 = SHOT_CUT_ACTIONS[normalizeId(_0x3f6cec)];
    if (!_0x5ed7d0) {
      return false;
    }
    const _0x535478 = _0x222f6b[_0x5ed7d0];
    if (typeof _0x535478 === "function") {
      _0x535478(_0x83c51d);
    }
    return true;
  };
  return Object.freeze({
    open: _0x134711,
    close: _0x244132,
    syncProject: _0x33a3fe,
    dispose: _0xe2dafe,
    commitDraft: _0x55f0b4,
    undo: _0x2ad128,
    resetDraft: _0x3d9fdb,
    splitAtPlayhead: _0x170570,
    mergeSelectedRanges: _0x39e5ac,
    moveBoundary: _0x348991,
    toggleReverse: _0x486379,
    beginSmartDetection: _0x3f8f52,
    getPresentation: _0x133897,
    getWorkspacePresentation: _0x35e168,
    configureActionHandlers: _0x21fa84,
    handleAction: _0xaedb79,
    playback: _0xad38a8,
    stopPlayback: _0x1b0853,
    workspaceState: initialState,
    clearMotionTimer: _0x555a58,
    stopBoundaryDrag: _0x42295,
    clearPreviewMetadata: _0x580833,
    clearBufferedWarmup: _0x1a8364,
    cancelHoverPreview: _0x2f1613,
    cancelPreviewFrameWait: _0x426fc4,
    setOpening(_0x475b0f) {
      if (_0x19323f()) {
        initialState.isOpening = Boolean(_0x475b0f);
      }
    },
    setMotion(_0x5538bc) {
      if (_0x19323f()) {
        initialState.motion = normalizeId(_0x5538bc);
      }
    },
    setSubmitting(_0x5f4e2f) {
      if (_0x19323f()) {
        initialState.isSubmitting = _0x5f4e2f || false;
      }
    },
    setKeyframeCapturing(_0x7aa4c9) {
      if (_0x19323f()) {
        initialState.isKeyframeCapturing = Boolean(_0x7aa4c9);
      }
    },
    setSmartDetectOpen(_0x1217e6) {
      if (_0x19323f()) {
        initialState.isSmartDetectOpen = Boolean(_0x1217e6);
      }
    },
    setPreviewShotId(_0x4b265e) {
      if (_0x19323f()) {
        initialState.previewShotId = normalizeId(_0x4b265e);
      }
    },
    setPlayheadSec(_0x3864a0) {
      if (_0x19323f()) {
        initialState.playheadSec = clampTimelineSec(initialState.draft, _0x3864a0);
      }
    },
    setHoverPreview({
      active = false,
      timeSec = null
    } = {}) {
      if (!_0x19323f()) {
        return;
      }
      initialState.hoverPreviewActive = Boolean(active);
      initialState.hoverPreviewTimeSec = active && Number.isFinite(Number(timeSec)) ? Number(timeSec) : null;
    },
    setTimelineZoom(_0x171d09) {
      if (_0x19323f()) {
        initialState.timelineZoom = Math.max(1, Number(_0x171d09) || DEFAULT_TIMELINE_ZOOM);
      }
    },
    setSoundEnabled(_0x1e37ba) {
      if (_0x19323f()) {
        initialState.soundEnabled = Boolean(_0x1e37ba);
      }
    },
    setSelectedShotIds(_0x20fb6f = []) {
      if (!_0x19323f()) {
        return;
      }
      const set = new Set(initialState.draft.map(_0x57b9eb => normalizeId(_0x57b9eb?.shotId)).filter(Boolean));
      initialState.selectedShotIds = [...new Set((Array.isArray(_0x20fb6f) ? _0x20fb6f : []).map(normalizeId).filter(_0x4f6b32 => set.has(_0x4f6b32)))];
    },
    attachPreviewBuffer(_0x1b786b, _0xc152e4 = null) {
      if (!_0x19323f()) {
        return false;
      }
      const _0x4f7498 = initialState.bufferedVideo !== _0x1b786b;
      if (_0x4f7498) {
        _0x1d40c9();
      }
      initialState.bufferedVideo = _0x1b786b || null;
      if (typeof _0xc152e4 === "function") {
        if (!_0x4f7498) {
          _0x15313?.();
        }
        _0x15313 = _0xc152e4;
      } else if (_0x4f7498) {
        _0x15313 = null;
      }
      return Boolean(initialState.bufferedVideo);
    },
    releasePreviewBuffer: _0x1d40c9
  });
}
