import { getMediaClipTimelineRangeRect } from "../../components/media-clip/mediaClipTimelineModel.js";
import { formatDurationLabel } from "../../components/media-clip/mediaClipUtils.js";
import { PERSON_REPLACEMENT_CUT_MIN_SEC, createPersonReplacementShotCutUpdateRequest, getPersonReplacementShotCutDisplayDuration, getPersonReplacementShotCutPositionAtTimelineSec, getPersonReplacementShotCutTotalDuration, hasPersonReplacementShotCutUpdateChanges } from "./personReplacementShotCutModel.js";
function normalizeText(_0x29aa87, _0x9cfd61 = "") {
  const _0x1a67aa = String(_0x29aa87 ?? "").trim();
  return _0x1a67aa || _0x9cfd61;
}
function clone(_0x52d0c9) {
  if (_0x52d0c9 && typeof _0x52d0c9 === "object") {
    return JSON.parse(JSON.stringify(_0x52d0c9));
  } else {
    return _0x52d0c9;
  }
}
function clamp(_0x34b78c, _0x4b61c1, _0x44bc7f, _0x174ba9 = _0x4b61c1) {
  const _0x25d49b = Number(_0x34b78c);
  if (Number.isFinite(_0x25d49b)) {
    return Math.min(_0x44bc7f, Math.max(_0x4b61c1, _0x25d49b));
  } else {
    return _0x174ba9;
  }
}
export function createPersonReplacementShotCutInteractionController({
  session: _0x1dad05,
  previewController: _0x1f3b8c,
  viewportController: _0x3ceefc,
  editorController: _0x14aa8e,
  getRoot = () => null,
  getProject = () => ({}),
  documentObject = globalThis.document,
  windowObject = globalThis,
  isDestroyed = () => false,
  requestRender = () => {},
  onShotCutDetectionRequested = null,
  onShotCutRangesRequested = null,
  runRequest = (_0x4571e9, _0x4ed059) => _0x4571e9?.(_0x4ed059),
  updateSmartClipSettings = () => {}
} = {}) {
  if (!_0x1dad05?.workspaceState) {
    throw new TypeError("Shot cut interactions require a session.");
  }
  if (!_0x1f3b8c || !_0x3ceefc || !_0x14aa8e) {
    throw new TypeError("Shot cut interactions require preview, viewport, and editor owners.");
  }
  const workspaceState = _0x1dad05.workspaceState;
  const _0x54d598 = (_0x77fe17, _0x5e0834) => {
    const _0x51fae9 = _0x5e0834?.getBoundingClientRect?.();
    const _0x2c9501 = Number(_0x51fae9?.width);
    if (!(_0x2c9501 > 0)) {
      return workspaceState.playheadSec;
    }
    const personReplacementShotCutDisplayDuration = getPersonReplacementShotCutDisplayDuration(workspaceState.draft);
    const _0x20fab1 = clamp((Number(_0x77fe17?.clientX) - Number(_0x51fae9?.left || 0)) / _0x2c9501, 0, 1, 0);
    return clamp(_0x20fab1 * personReplacementShotCutDisplayDuration, 0, getPersonReplacementShotCutTotalDuration(workspaceState.draft), workspaceState.playheadSec);
  };
  const _0x6c0a37 = () => {
    if (workspaceState.isKeyframeCapturing || workspaceState.hoverPreviewRaf || !workspaceState.hoverPreviewActive) {
      return;
    }
    const _0x53dab8 = () => {
      workspaceState.hoverPreviewRaf = 0;
      if (workspaceState.isKeyframeCapturing || !workspaceState.hoverPreviewActive || !workspaceState.isOpen) {
        return;
      }
      const _0x33cb93 = getRoot()?.querySelector?.("[data-person-replacement-shot-cut-video]");
      if (_0x1f3b8c.isPlaybackActive(_0x33cb93)) {
        return;
      }
      const _0x3e856c = Number(workspaceState.hoverPreviewRequest);
      if (!Number.isFinite(_0x3e856c)) {
        return;
      }
      const personReplacementShotCutPositionAtTimelineSec = getPersonReplacementShotCutPositionAtTimelineSec(workspaceState.draft, _0x3e856c);
      if (personReplacementShotCutPositionAtTimelineSec.shotIndex < 0) {
        return;
      }
      _0x1f3b8c.preview(personReplacementShotCutPositionAtTimelineSec.shotId, personReplacementShotCutPositionAtTimelineSec.sourceTimeSec, {
        timelineSec: personReplacementShotCutPositionAtTimelineSec.timelineSec,
        hover: true
      });
    };
    const requestAnimationFrame = windowObject?.requestAnimationFrame || globalThis.requestAnimationFrame;
    if (typeof requestAnimationFrame === "function") {
      workspaceState.hoverPreviewRaf = requestAnimationFrame(_0x53dab8);
    } else {
      workspaceState.hoverPreviewRaf = windowObject?.setTimeout?.(_0x53dab8, 16) || 0;
    }
  };
  const _0x27e8be = _0x48401f => {
    const root = getRoot();
    const _0x56bcc6 = _0x48401f?.target?.closest?.("[data-person-replacement-shot-cut-timeline]");
    const element_36bbeb = root?.querySelector?.("[data-person-replacement-shot-cut-hover-playhead]");
    if (workspaceState.boundaryDrag || workspaceState.isKeyframeCapturing) {
      workspaceState.hoverPreviewActive = false;
      workspaceState.hoverPreviewTimeSec = null;
      _0x1f3b8c.cancelHoverPreview();
      if (element_36bbeb) {
        element_36bbeb.hidden = true;
        element_36bbeb.classList?.remove?.("is-visible");
      }
      return false;
    }
    if (!workspaceState.isOpen || !_0x56bcc6 || !element_36bbeb) {
      if (element_36bbeb) {
        element_36bbeb.hidden = true;
        element_36bbeb.classList?.remove?.("is-visible");
      }
      return false;
    }
    const _0x10f706 = _0x54d598(_0x48401f, _0x56bcc6);
    const personReplacementShotCutDisplayDuration = getPersonReplacementShotCutDisplayDuration(workspaceState.draft);
    element_36bbeb.hidden = false;
    element_36bbeb.style?.setProperty?.("left", (personReplacementShotCutDisplayDuration > 0 ? _0x10f706 / personReplacementShotCutDisplayDuration * 100 : 0) + "%");
    element_36bbeb.classList?.add?.("is-visible");
    workspaceState.hoverPreviewActive = true;
    workspaceState.hoverPreviewTimeSec = _0x10f706;
    const _0x268813 = root?.querySelector?.("[data-person-replacement-shot-cut-video]");
    if (!_0x1f3b8c.isPlaybackActive(_0x268813)) {
      workspaceState.hoverPreviewRequest = _0x10f706;
      _0x6c0a37();
    }
    return true;
  };
  const _0x3c3e82 = _0x381648 => {
    const root = getRoot();
    const _0x41179c = _0x381648?.target?.closest?.("[data-person-replacement-shot-cut-timeline]");
    if (_0x41179c && _0x381648?.relatedTarget && _0x41179c.contains?.(_0x381648.relatedTarget)) {
      return false;
    }
    const element_50d771 = root?.querySelector?.("[data-person-replacement-shot-cut-hover-playhead]");
    if (workspaceState.boundaryDrag) {
      workspaceState.hoverPreviewActive = false;
      workspaceState.hoverPreviewTimeSec = null;
      _0x1f3b8c.cancelHoverPreview();
      if (element_50d771) {
        element_50d771.hidden = true;
        element_50d771.classList?.remove?.("is-visible");
      }
      return false;
    }
    const hoverPreviewActive = workspaceState.hoverPreviewActive;
    workspaceState.hoverPreviewActive = false;
    workspaceState.hoverPreviewTimeSec = null;
    _0x1f3b8c.cancelHoverPreview();
    if (element_50d771) {
      element_50d771.hidden = true;
      element_50d771.classList?.remove?.("is-visible");
    }
    const _0x4a62aa = root?.querySelector?.("[data-person-replacement-shot-cut-video]");
    if (hoverPreviewActive && _0x4a62aa?.paused !== false) {
      const personReplacementShotCutPositionAtTimelineSec = getPersonReplacementShotCutPositionAtTimelineSec(workspaceState.draft, workspaceState.playheadSec);
      if (personReplacementShotCutPositionAtTimelineSec.shotIndex >= 0) {
        _0x1f3b8c.preview(personReplacementShotCutPositionAtTimelineSec.shotId, personReplacementShotCutPositionAtTimelineSec.sourceTimeSec, {
          timelineSec: workspaceState.playheadSec
        });
      }
    }
    return Boolean(element_50d771 || hoverPreviewActive);
  };
  const _0x4ca8bf = (_0x3199d6 = null) => {
    const element_19b5b0 = getRoot()?.querySelector?.("[data-person-replacement-shot-cut-track]");
    if (!element_19b5b0) {
      return;
    }
    const personReplacementShotCutTotalDuration = getPersonReplacementShotCutTotalDuration(workspaceState.draft);
    let _0x56c3d8 = 0;
    workspaceState.draft.forEach((_0x532271, _0x389efa) => {
      const _0xb4a1d0 = Math.max(PERSON_REPLACEMENT_CUT_MIN_SEC, Number(_0x532271.durationSec) || 0);
      const mediaClipTimelineRangeRect = getMediaClipTimelineRangeRect({
        startSec: _0x56c3d8,
        endSec: _0x56c3d8 + _0xb4a1d0,
        durationSec: personReplacementShotCutTotalDuration,
        minWidthPct: 0
      });
      const _0x28c0a2 = element_19b5b0.querySelector?.("[data-person-replacement-cut-shot-index=\"" + _0x389efa + "\"]");
      _0x28c0a2?.style?.setProperty?.("left", mediaClipTimelineRangeRect.leftPct + "%");
      _0x28c0a2?.style?.setProperty?.("width", mediaClipTimelineRangeRect.widthPct + "%");
      _0x56c3d8 += _0xb4a1d0;
      const _0x577928 = _0x28c0a2?.querySelector?.("[data-person-replacement-cut-duration=\"" + _0x389efa + "\"]");
      if (_0x577928) {
        _0x577928.textContent = formatDurationLabel(_0xb4a1d0);
      }
    });
    element_19b5b0.querySelectorAll?.("[data-person-replacement-cut-boundary-index]")?.forEach?.(element_2e3fef => {
      const _0x5eb882 = Math.trunc(Number(element_2e3fef.dataset?.personReplacementCutBoundaryIndex));
      const _0x2efba6 = workspaceState.draft[_0x5eb882];
      if (!(_0x5eb882 > 0) || !_0x2efba6) {
        return;
      }
      element_2e3fef.classList?.toggle?.("is-dragging", _0x5eb882 === _0x3199d6);
      element_2e3fef.setAttribute?.("aria-valuenow", _0x2efba6.startSec.toFixed(4));
    });
    _0x3ceefc.syncPlayhead();
  };
  const _0x3fdcc4 = (_0x1445c8, _0x284621, {
    preview = true,
    active = null,
    recordHistory = true,
    preservePlayhead = false
  } = {}) => {
    const _0x3bb349 = Math.trunc(Number(_0x1445c8));
    const startSec = workspaceState.draft[_0x3bb349]?.startSec;
    const _0x39cf7c = _0x1dad05.moveBoundary(_0x3bb349, _0x284621, {
      recordHistory: recordHistory
    });
    const _0x39b667 = workspaceState.draft[_0x3bb349];
    if (!_0x39cf7c || !_0x39b667 || _0x39b667.startSec === startSec) {
      _0x4ca8bf(active);
      return false;
    }
    _0x4ca8bf(active);
    if (preview) {
      _0x1f3b8c.preview(_0x39b667.shotId, _0x39b667.startSec, {
        preservePlayhead: preservePlayhead
      });
    }
    return true;
  };
  const _0x3f0756 = (_0x2c75fd, _0x246176, _0x50ec31) => {
    const _0x31d3af = Math.trunc(Number(_0x246176));
    const _0x3286d3 = _0x50ec31?.getBoundingClientRect?.();
    const _0x10c0d3 = Number(_0x3286d3?.width);
    if (!(_0x10c0d3 > 0)) {
      return workspaceState.draft[_0x31d3af]?.startSec;
    }
    const personReplacementShotCutDisplayDuration = getPersonReplacementShotCutDisplayDuration(workspaceState.draft);
    let _0x5b0552 = _0x31d3af - 1;
    while (_0x5b0552 > 0 && workspaceState.draft[_0x5b0552 - 1]?.sourceId === workspaceState.draft[_0x31d3af]?.sourceId) {
      _0x5b0552 -= 1;
    }
    const _0x441964 = workspaceState.draft.slice(0, _0x5b0552).reduce((_0x5947f1, _0x3d1aba) => _0x5947f1 + _0x3d1aba.durationSec, 0);
    const _0x34f480 = Number(workspaceState.draft[_0x5b0552]?.startSec) || 0;
    const _0x3c8cbf = clamp((Number(_0x2c75fd?.clientX) - Number(_0x3286d3.left || 0)) / _0x10c0d3, 0, 1, 0);
    return _0x34f480 + _0x3c8cbf * personReplacementShotCutDisplayDuration - _0x441964;
  };
  const _0x1c50bd = (event_35d392, element_bb36bd) => {
    if (!workspaceState.isOpen || _0x3ceefc.isDraftMutationBusy() || !element_bb36bd) {
      return false;
    }
    const _0x5eb6d6 = Math.trunc(Number(element_bb36bd.dataset?.personReplacementCutBoundaryIndex));
    const _0x9be9d4 = element_bb36bd.closest?.("[data-person-replacement-shot-cut-track]");
    if (!(_0x5eb6d6 > 0) || !_0x9be9d4) {
      return false;
    }
    event_35d392.preventDefault?.();
    try {
      element_bb36bd.focus?.({
        preventScroll: true
      });
    } catch {
      element_bb36bd.focus?.();
    }
    _0x1dad05.stopBoundaryDrag();
    workspaceState.hoverPreviewActive = false;
    workspaceState.hoverPreviewTimeSec = null;
    _0x1f3b8c.cancelHoverPreview();
    const element_ef51da = getRoot()?.querySelector?.("[data-person-replacement-shot-cut-hover-playhead]");
    if (element_ef51da) {
      element_ef51da.hidden = true;
      element_ef51da.classList?.remove?.("is-visible");
    }
    element_bb36bd.classList?.add?.("is-dragging");
    documentObject?.body?.classList?.add?.("person-replacement-cut-resizing");
    try {
      element_bb36bd.setPointerCapture?.(event_35d392.pointerId);
    } catch {}
    const _0x38d4a2 = event_2ede98 => {
      event_2ede98.preventDefault?.();
      const _0x454bd7 = _0x3fdcc4(_0x5eb6d6, _0x3f0756(event_2ede98, _0x5eb6d6, _0x9be9d4), {
        active: _0x5eb6d6,
        recordHistory: !workspaceState.boundaryDrag?.historyCaptured,
        preservePlayhead: true
      });
      if (_0x454bd7 && workspaceState.boundaryDrag) {
        workspaceState.boundaryDrag.historyCaptured = true;
      }
    };
    const _0x315aad = _0x3da676 => {
      _0x3da676?.preventDefault?.();
      _0x1dad05.stopBoundaryDrag();
      _0x4ca8bf();
    };
    const _0x52afa2 = () => {
      windowObject?.removeEventListener?.("pointermove", _0x38d4a2, true);
      windowObject?.removeEventListener?.("pointerup", _0x315aad, true);
      windowObject?.removeEventListener?.("pointercancel", _0x315aad, true);
      try {
        element_bb36bd.releasePointerCapture?.(event_35d392.pointerId);
      } catch {}
      element_bb36bd.classList?.remove?.("is-dragging");
    };
    workspaceState.boundaryDrag = {
      boundaryIndex: _0x5eb6d6,
      cleanup: _0x52afa2,
      historyCaptured: false
    };
    windowObject?.addEventListener?.("pointermove", _0x38d4a2, true);
    windowObject?.addEventListener?.("pointerup", _0x315aad, true);
    windowObject?.addEventListener?.("pointercancel", _0x315aad, true);
    _0x38d4a2(event_35d392);
    return true;
  };
  const _0x55d711 = () => {
    if (!workspaceState.isOpen || _0x3ceefc.isDraftMutationBusy()) {
      return false;
    }
    if (!_0x1dad05.resetDraft()) {
      return false;
    }
    try {
      _0x14aa8e.syncReverseDraftToProject();
    } catch (error_ad76d6) {
      windowObject?.showToast?.(error_ad76d6?.message || "重置倒放状态失败，请重试。", "error");
      return false;
    }
    const project = getProject();
    workspaceState.previewShotId = project.workspace.selectedShotId || workspaceState.draft[0]?.shotId || "";
    requestRender();
    _0x1f3b8c.preview(workspaceState.previewShotId, workspaceState.draft.find(_0x46994c => _0x46994c.shotId === workspaceState.previewShotId)?.startSec);
    return true;
  };
  const _0x38882a = () => {
    if (!workspaceState.isOpen || _0x3ceefc.isDraftMutationBusy()) {
      return false;
    }
    if (!_0x1dad05.undo()) {
      return false;
    }
    try {
      _0x14aa8e.syncReverseDraftToProject();
    } catch (error_2a75e0) {
      windowObject?.showToast?.(error_2a75e0?.message || "撤回倒放状态失败，请重试。", "error");
      return false;
    }
    const personReplacementShotCutTotalDuration = getPersonReplacementShotCutTotalDuration(workspaceState.draft);
    workspaceState.playheadSec = clamp(workspaceState.playheadSec, 0, personReplacementShotCutTotalDuration, 0);
    const personReplacementShotCutPositionAtTimelineSec = getPersonReplacementShotCutPositionAtTimelineSec(workspaceState.draft, workspaceState.playheadSec);
    workspaceState.previewShotId = personReplacementShotCutPositionAtTimelineSec.shotId || workspaceState.draft[0]?.shotId || "";
    requestRender();
    if (personReplacementShotCutPositionAtTimelineSec.shotIndex >= 0) {
      _0x1f3b8c.preview(personReplacementShotCutPositionAtTimelineSec.shotId, personReplacementShotCutPositionAtTimelineSec.sourceTimeSec, {
        timelineSec: personReplacementShotCutPositionAtTimelineSec.timelineSec
      });
    }
    return true;
  };
  const _0x4d3344 = () => {
    if (!workspaceState.isOpen || _0x3ceefc.isDraftMutationBusy() || typeof onShotCutDetectionRequested !== "function") {
      return false;
    }
    workspaceState.isSmartDetectOpen = false;
    workspaceState.isSmartDetecting = true;
    const _0x59699a = ++workspaceState.smartDetectionToken;
    const text = normalizeText(getProject().id);
    const _0x15a127 = () => !isDestroyed() && workspaceState.isOpen && _0x59699a === workspaceState.smartDetectionToken && normalizeText(getProject().id) === text;
    requestRender();
    let _0x869135;
    try {
      const project = getProject();
      _0x869135 = onShotCutDetectionRequested({
        mode: project.settings.smartClipMode,
        fps: project.settings.smartClipFps
      }, {
        project: clone(project)
      });
    } catch (error_132922) {
      _0x869135 = Promise.reject(error_132922);
    }
    Promise.resolve(_0x869135).then(_0x33a473 => {
      if (!_0x15a127()) {
        return;
      }
      const _0x2af3e0 = Array.isArray(_0x33a473?.ranges) ? _0x33a473.ranges : [];
      if (!_0x2af3e0.length) {
        throw new Error("智能检测未返回可用切口");
      }
      const _0x2aedde = _0x3ceefc.commitDraft(_0x2af3e0);
      workspaceState.isSmartDetecting = false;
      workspaceState.isSmartDetectOpen = false;
      if (!_0x2aedde) {
        requestRender();
        windowObject?.showToast?.("智能检测结果与当前切口一致。", "info");
        return;
      }
      workspaceState.playheadSec = 0;
      workspaceState.previewShotId = _0x2af3e0[0]?.shotId || "";
      requestRender();
      _0x1f3b8c.preview(workspaceState.previewShotId, Number(_0x2af3e0[0]?.startSec) || 0, {
        timelineSec: 0
      });
      windowObject?.showToast?.("智能检测完成，已覆盖为 " + _0x2af3e0.length + " 个片段。", "success");
    }).catch(_0x738696 => {
      if (!_0x15a127()) {
        return;
      }
      workspaceState.isSmartDetecting = false;
      workspaceState.isSmartDetectOpen = true;
      requestRender();
      _0x1f3b8c.preview(workspaceState.previewShotId, workspaceState.draft.find(_0x124080 => _0x124080.shotId === workspaceState.previewShotId)?.startSec);
      windowObject?.showToast?.(_0x738696?.message || "智能检测失败，请重试。", "error");
    });
    return true;
  };
  const _0x216244 = ({
    submissionKind = "cuts",
    closeOnSuccess = true,
    rollback = null,
    successMessage = "",
    errorMessage = "镜头切口更新失败，请重试。"
  } = {}) => {
    workspaceState.isSubmitting = submissionKind;
    requestRender();
    const project = getProject();
    const _0x6e8203 = runRequest(onShotCutRangesRequested, createPersonReplacementShotCutUpdateRequest(project.shots, workspaceState.draft, workspaceState.previewShotId));
    Promise.resolve(_0x6e8203).then(() => {
      workspaceState.isSubmitting = false;
      if (closeOnSuccess) {
        _0x14aa8e.close({
          animate: true,
          renderWorkspace: true
        });
      } else {
        workspaceState.initialDraft = clone(workspaceState.draft);
        workspaceState.undoStack = [];
        requestRender();
        _0x1f3b8c.seekTimeline(workspaceState.playheadSec);
        if (successMessage) {
          windowObject?.showToast?.(successMessage, "success");
        }
      }
    }).catch(_0x178a1a => {
      workspaceState.isSubmitting = false;
      if (rollback) {
        workspaceState.draft = rollback.draft;
        workspaceState.undoStack = rollback.undoStack;
      }
      requestRender();
      _0x1f3b8c.seekTimeline(workspaceState.playheadSec);
      windowObject?.showToast?.(_0x178a1a?.message || errorMessage, "error");
    });
    return true;
  };
  const _0x54dc6d = () => {
    const project = getProject();
    if (!workspaceState.isOpen || _0x3ceefc.isDraftMutationBusy() || !hasPersonReplacementShotCutUpdateChanges(project.shots, workspaceState.draft)) {
      return false;
    }
    return _0x216244();
  };
  _0x1dad05.configureActionHandlers({
    open: () => _0x14aa8e.open(),
    toggleSmartDetect: () => {
      if (!workspaceState.isSubmitting && !workspaceState.isSmartDetecting) {
        workspaceState.isSmartDetectOpen = !workspaceState.isSmartDetectOpen;
        _0x1dad05.setSmartDetectOpen(workspaceState.isSmartDetectOpen);
        requestRender();
      }
    },
    setSmartDetectMode: ({
      target: _0x515ef1
    }) => updateSmartClipSettings({
      settings: {
        smartClipMode: _0x515ef1.dataset.smartClipMode
      }
    }, {
      notify: true
    }),
    confirmSmartDetect: () => _0x4d3344(),
    toggleSound: ({
      target: _0x1524d5
    }) => _0x3ceefc.toggleSound(_0x1524d5),
    toggleReverse: () => _0x14aa8e.toggleReverse(),
    captureKeyframe: () => {
      _0x14aa8e.captureKeyframeAtPlayhead();
    },
    undo: () => _0x38882a(),
    reset: () => _0x55d711(),
    cancel: () => _0x14aa8e.close({
      animate: true,
      renderWorkspace: true
    }),
    confirm: () => _0x54dc6d(),
    togglePlayback: () => _0x1f3b8c.togglePlayback(),
    step: ({
      target: _0x5f3874
    }) => _0x1f3b8c.stepTimeline(Number(_0x5f3874.dataset.personReplacementStepDirection) < 0 ? -1 : 1),
    zoom: ({
      target: _0x4e004d,
      event: event_13aef0
    }) => _0x3ceefc.applyTimelineZoom(_0x4e004d.dataset.personReplacementZoomDirection, {
      clientX: event_13aef0.clientX
    }),
    split: () => _0x14aa8e.splitAtPlayhead(),
    merge: () => _0x14aa8e.mergeSelected(),
    preview: ({
      target: element_52e3e6,
      event: event_4093d8
    }) => {
      const _0x2fb9b7 = workspaceState.draft[Math.trunc(Number(element_52e3e6.dataset.personReplacementCutShotIndex))];
      if (!_0x2fb9b7) {
        return;
      }
      const _0x1d2ddf = element_52e3e6.closest?.("[data-person-replacement-shot-cut-timeline]");
      if (_0x1d2ddf && Number.isFinite(Number(event_4093d8.clientX))) {
        _0x1f3b8c.seekTimeline(_0x54d598(event_4093d8, _0x1d2ddf));
      } else {
        _0x1f3b8c.preview(_0x2fb9b7.shotId, _0x2fb9b7.startSec);
      }
    }
  });
  return Object.freeze({
    applyBoundaryTime: _0x3fdcc4,
    beginBoundaryDrag: _0x1c50bd,
    confirmDraft: _0x54dc6d,
    getTimelineSecFromPointer: _0x54d598,
    hideHoverPlayhead: _0x3c3e82,
    resetDraft: _0x55d711,
    runSmartDetection: _0x4d3344,
    submitDraft: _0x216244,
    syncEditorDom: _0x4ca8bf,
    syncHoverPlayhead: _0x27e8be,
    undoDraft: _0x38882a
  });
}
