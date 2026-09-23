import { captureVideoFrameSnapshot, waitForVideoFrame } from "../../components/videoFrameCapture.js";
import { countEditablePersonReplacementShotCuts, createPersonReplacementShotCutDraft, getPersonReplacementShotCutPositionAtTimelineSec } from "./personReplacementShotCutModel.js";
import { hasSplittablePersonReplacementShotCut } from "./personReplacementShotCutRendering.js";
import { togglePersonReplacementShotReverseAtTimelineSec } from "./personReplacementShotReverse.js";
const PREVIEW_READY_TIMEOUT_MS = 30000;
function normalizeText(_0x1a8769) {
  return String(_0x1a8769 ?? "").trim();
}
function clone(_0x3be889) {
  if (typeof structuredClone === "function") {
    try {
      return structuredClone(_0x3be889);
    } catch {}
  }
  return JSON.parse(JSON.stringify(_0x3be889));
}
export function createPersonReplacementShotCutEditorController({
  session: _0xd6045,
  previewController: _0x1a8f72,
  mediaController: _0x4a756f,
  viewportController: _0xc991ca,
  getRoot = () => null,
  getProject = () => ({}),
  documentObject = globalThis.document,
  windowObject = globalThis,
  isDestroyed = () => false,
  requestRender = () => {},
  onShotKeyframeSelected = () => {},
  onShotReverseRequested = () => {},
  hideResultHistoryMenu = () => {},
  scrollShotCardIntoView = () => {}
} = {}) {
  if (!_0xd6045?.workspaceState || !_0xd6045?.playback) {
    throw new TypeError("Shot cut editor requires a session.");
  }
  if (!_0x1a8f72 || !_0x4a756f || !_0xc991ca) {
    throw new TypeError("Shot cut editor requires preview, media, and viewport owners.");
  }
  const workspaceState = _0xd6045.workspaceState;
  const playback = _0xd6045.playback;
  const _0x47d446 = () => {
    _0xd6045.close({
      releaseBuffer: false
    });
  };
  const _0x13fbe0 = (_0x369b2a, _0x54c138, _0x3fdbda = {}) => {
    const _0xaa79bc = onShotReverseRequested({
      ..._0x3fdbda,
      shotId: normalizeText(_0x369b2a),
      isReversed: _0x54c138 === true
    });
    _0xaa79bc?.completion?.catch?.(() => {});
    return _0xaa79bc;
  };
  const _0x52ba39 = () => {
    const project = getProject();
    for (const _0x3a9028 of workspaceState.draft) {
      const text = normalizeText(_0x3a9028?.shotId);
      const text2 = normalizeText(_0x3a9028?.originShotId);
      const _0x1d9c43 = project.shots.find(_0x131c4c => _0x131c4c.id === text) || project.shots.find(_0x74f0d4 => _0x74f0d4.id === text2);
      if (!_0x1d9c43 || Boolean(_0x1d9c43.isReversed) === Boolean(_0x3a9028?.isReversed)) {
        continue;
      }
      _0x13fbe0(_0x1d9c43.id, _0x3a9028?.isReversed === true);
    }
  };
  const _0x16a183 = () => {
    if (!workspaceState.isOpen || _0xc991ca.isDraftMutationBusy()) {
      return false;
    }
    const _0x375f67 = {
      draft: clone(workspaceState.draft),
      undoStack: clone(workspaceState.undoStack)
    };
    const playheadSec = workspaceState.playheadSec;
    const _0x38d6fb = getRoot()?.querySelector?.("[data-person-replacement-shot-cut-video]");
    const isReverseActive = playback.isReverseActive() || _0x38d6fb?.paused === false;
    const _0x41d665 = togglePersonReplacementShotReverseAtTimelineSec(workspaceState.draft, workspaceState.playheadSec);
    if (!_0x41d665 || !_0xc991ca.commitDraft(_0x41d665.draft)) {
      return false;
    }
    workspaceState.previewShotId = _0x41d665.position.shotId;
    try {
      _0x13fbe0(_0x41d665.position.shotId, _0x41d665.isReversed);
    } catch (error_12af28) {
      workspaceState.draft = _0x375f67.draft;
      workspaceState.undoStack = _0x375f67.undoStack;
      requestRender();
      _0x1a8f72.seekTimeline(playheadSec);
      windowObject?.showToast?.(error_12af28?.message || "视频倒放失败，请重试。", "error");
      return false;
    }
    requestRender();
    _0x1a8f72.seekTimeline(playheadSec, {
      autoplay: isReverseActive
    });
    windowObject?.showToast?.(_0x41d665.message, "success");
    return true;
  };
  const _0xca2f56 = () => {
    if (!workspaceState.isOpen || _0xc991ca.isDraftMutationBusy()) {
      return false;
    }
    if (!_0xd6045.splitAtPlayhead()) {
      windowObject?.showToast?.("请把播放头放在片段中间再裁剪。", "warn");
      return false;
    }
    const personReplacementShotCutPositionAtTimelineSec = getPersonReplacementShotCutPositionAtTimelineSec(workspaceState.draft, workspaceState.playheadSec);
    workspaceState.previewShotId = personReplacementShotCutPositionAtTimelineSec.shotId;
    requestRender();
    _0x1a8f72.preview(personReplacementShotCutPositionAtTimelineSec.shotId, personReplacementShotCutPositionAtTimelineSec.sourceTimeSec, {
      timelineSec: workspaceState.playheadSec
    });
    return true;
  };
  const _0x1f946f = () => {
    if (!workspaceState.isOpen || _0xc991ca.isDraftMutationBusy()) {
      return false;
    }
    if (!_0xd6045.mergeSelectedRanges()) {
      return false;
    }
    const _0x5c2923 = workspaceState.draft.find(_0x5e1286 => normalizeText(_0x5e1286?.shotId) === normalizeText(workspaceState.previewShotId));
    requestRender();
    if (_0x5c2923) {
      _0x1a8f72.preview(_0x5c2923.shotId, _0x5c2923.startSec, {
        timelineSec: workspaceState.playheadSec
      });
    }
    return true;
  };
  const _0x1c6901 = async () => {
    if (!workspaceState.isOpen || _0xc991ca.isBusy() || workspaceState.isKeyframeCapturing) {
      return false;
    }
    const personReplacementShotCutPositionAtTimelineSec = getPersonReplacementShotCutPositionAtTimelineSec(workspaceState.draft, workspaceState.playheadSec);
    const _0x2e51cd = workspaceState.draft[personReplacementShotCutPositionAtTimelineSec.shotIndex];
    const root = getRoot();
    const _0x1a1cbc = root?.querySelector?.("[data-person-replacement-shot-cut-video]");
    if (!_0x2e51cd || !_0x1a1cbc) {
      windowObject?.showToast?.("当前片段画面不可用。", "warn");
      return false;
    }
    const project = getProject();
    const _0x3dc364 = {
      projectId: normalizeText(project.id),
      rangeId: normalizeText(_0x2e51cd.shotId),
      originRangeId: normalizeText(_0x2e51cd.originShotId || _0x2e51cd.shotId),
      sourceId: normalizeText(_0x2e51cd.sourceId),
      sourceTimeSec: personReplacementShotCutPositionAtTimelineSec.sourceTimeSec,
      timelineSec: personReplacementShotCutPositionAtTimelineSec.timelineSec,
      seekToken: workspaceState.previewSeekToken,
      video: _0x1a1cbc
    };
    if (workspaceState.pendingPreviewSeek || workspaceState.previewFrameReadyToken !== _0x3dc364.seekToken || _0x1a1cbc.seeking === true || Math.abs(Number(_0x1a1cbc.currentTime) - _0x3dc364.sourceTimeSec) > 0.04) {
      windowObject?.showToast?.("当前画面仍在定位，请稍后再获取关键帧。", "info");
      return false;
    }
    workspaceState.isKeyframeCapturing = true;
    const _0x432c53 = root?.querySelectorAll?.(["[data-person-replacement-action='capture-shot-keyframe']", "[data-person-replacement-action='split-shot-cut']", "[data-person-replacement-action='toggle-shot-cut-reverse']", "[data-person-replacement-action='merge-shot-cuts']", "[data-person-replacement-action='undo-shot-cut']", "[data-person-replacement-action='reset-shot-cuts']", "[data-person-replacement-action='cancel-shot-cuts']", "[data-person-replacement-action='confirm-shot-cuts']"].join(", ")) || [];
    _0x432c53.forEach(element_4daf3a => element_4daf3a.setAttribute("disabled", ""));
    const _0x263e27 = root?.querySelector?.("[data-person-replacement-action='capture-shot-keyframe']");
    _0x263e27?.setAttribute?.("aria-busy", "true");
    _0x263e27?.classList?.add?.("is-loading");
    try {
      const _0x30447f = await waitForVideoFrame(_0x1a1cbc, {
        timeoutMs: 10000
      });
      if (!_0x30447f) {
        throw new Error("当前视频画面尚未加载完成");
      }
      const response_36cdbd = await captureVideoFrameSnapshot(_0x1a1cbc, {
        type: "image/png",
        fileNamePrefix: "person_replacement_" + (normalizeText(_0x2e51cd.shotId) || "shot")
      });
      const File = windowObject?.File || globalThis.File;
      let blob = response_36cdbd.blob;
      if (typeof File === "function") {
        blob = new File([response_36cdbd.blob], response_36cdbd.fileName, {
          type: response_36cdbd.type || "image/png"
        });
      } else {
        try {
          Object.defineProperty(blob, "name", {
            configurable: true,
            value: response_36cdbd.fileName
          });
        } catch {}
      }
      const _0x306542 = await onShotKeyframeSelected(blob, {
        shotId: _0x3dc364.rangeId,
        originShotId: _0x3dc364.originRangeId,
        keyframeTimeSec: _0x3dc364.sourceTimeSec,
        frame: {
          width: response_36cdbd.width,
          height: response_36cdbd.height
        }
      });
      const text = normalizeText(_0x306542?.keyframeRef || _0x306542?.localPath || _0x306542?.imageUrl || _0x306542?.url || _0x306542);
      if (!text) {
        throw new Error("关键帧保存结果缺少可用地址");
      }
      if (!workspaceState.isOpen || normalizeText(getProject().id) !== _0x3dc364.projectId || getRoot()?.querySelector?.("[data-person-replacement-shot-cut-video]") !== _0x3dc364.video) {
        return false;
      }
      const _0x4438cf = workspaceState.draft.find(_0x19d459 => normalizeText(_0x19d459?.shotId) === _0x3dc364.rangeId);
      if (!_0x4438cf || normalizeText(_0x4438cf.sourceId) !== _0x3dc364.sourceId) {
        return false;
      }
      _0xc991ca.commitDraft(workspaceState.draft.map(_0x3426df => normalizeText(_0x3426df?.shotId) === _0x3dc364.rangeId ? {
        ..._0x3426df,
        keyframeRef: text,
        keyframeTimeSec: _0x3dc364.sourceTimeSec,
        keyframeManuallySelected: true,
        frame: {
          width: response_36cdbd.width,
          height: response_36cdbd.height
        }
      } : _0x3426df));
      workspaceState.previewShotId = _0x3dc364.rangeId;
      workspaceState.playheadSec = _0x3dc364.timelineSec;
      workspaceState.isKeyframeCapturing = false;
      windowObject?.showToast?.("已将当前关键帧设为该片段的替换帧，应用切口后生效。", "success");
      requestRender();
      _0x1a8f72.preview(_0x3dc364.rangeId, _0x3dc364.sourceTimeSec, {
        timelineSec: _0x3dc364.timelineSec
      });
      return true;
    } catch (error_2adfea) {
      windowObject?.showToast?.(error_2adfea?.message || "获取关键帧失败，请重试。", "error");
      return false;
    } finally {
      if (workspaceState.isKeyframeCapturing) {
        workspaceState.isKeyframeCapturing = false;
        requestRender();
      }
    }
  };
  const _0x4fc1f1 = () => _0xd6045.clearMotionTimer();
  const _0x370aed = () => _0xd6045.stopBoundaryDrag();
  const _0x2e0b22 = (_0x335d89, _0x486003) => {
    _0x4fc1f1();
    workspaceState.motionTimer = windowObject?.setTimeout?.(() => {
      workspaceState.motionTimer = 0;
      if (workspaceState.motion !== _0x335d89) {
        return;
      }
      _0x486003();
    }, 560) || 0;
  };
  const _0x408f2c = _0x2b63f3 => {
    _0x47d446();
    const project = getProject();
    _0xd6045.open(project, _0x2b63f3);
    workspaceState.isOpen = true;
    workspaceState.motion = "to-editor";
    workspaceState.draft = _0x2b63f3;
    workspaceState.initialDraft = clone(_0x2b63f3);
    workspaceState.previewShotId = project.workspace.selectedShotId || _0x2b63f3[0]?.shotId || "";
    requestRender();
    _0x1a8f72.preview(workspaceState.previewShotId, _0x2b63f3.find(_0x44f0e7 => _0x44f0e7.shotId === workspaceState.previewShotId)?.startSec);
    _0x2e0b22("to-editor", () => {
      workspaceState.motion = "";
      if (workspaceState.isOpen) {
        const _0x53949e = getRoot()?.querySelector?.("[data-person-replacement-shot-timeline-stage]");
        const _0x44319c = _0x53949e?.querySelector?.(".person-replacement-shot-timeline-cube");
        _0x53949e?.classList?.remove?.("is-animating");
        _0x53949e?.classList?.add?.("is-settled");
        _0x44319c?.classList?.remove?.("is-flipping-to-editor");
        const personReplacementShotCutPositionAtTimelineSec = getPersonReplacementShotCutPositionAtTimelineSec(workspaceState.draft, workspaceState.playheadSec);
        if (personReplacementShotCutPositionAtTimelineSec.shotIndex >= 0) {
          _0x1a8f72.preview(personReplacementShotCutPositionAtTimelineSec.shotId, personReplacementShotCutPositionAtTimelineSec.sourceTimeSec, {
            timelineSec: workspaceState.playheadSec
          });
        }
      }
    });
    return true;
  };
  const _0x4a1e5d = _0x4090bb => Boolean(_0x4090bb && !_0x4090bb.error && _0x4090bb.seeking !== true && Number(_0x4090bb.readyState) >= 2 && normalizeText(_0x4090bb.currentSrc || _0x4090bb.getAttribute?.("src") || _0x4090bb.src));
  const _0x2c1fb9 = () => {
    const project = getProject();
    const personReplacementShotCutDraft = createPersonReplacementShotCutDraft(project);
    if (!personReplacementShotCutDraft.length || !countEditablePersonReplacementShotCuts(personReplacementShotCutDraft) && !hasSplittablePersonReplacementShotCut(personReplacementShotCutDraft)) {
      windowObject?.showToast?.("当前时间轴没有可调整或新增的切口。", "warn");
      return false;
    }
    if (workspaceState.isOpening) {
      return false;
    }
    const _0x339d0e = Boolean(documentObject?.defaultView?.HTMLVideoElement);
    const previewVideo = _0x4a756f.preparePreviewVideo();
    if (!_0x339d0e) {
      return _0x408f2c(personReplacementShotCutDraft);
    }
    if (!previewVideo || !workspaceState.bufferedVideo) {
      windowObject?.showToast?.("当前视频片段尚未准备完成。", "warn");
      return false;
    }
    if (_0x4a1e5d(workspaceState.bufferedVideo)) {
      return _0x408f2c(personReplacementShotCutDraft);
    }
    workspaceState.isOpening = true;
    requestRender();
    return false;
  };
  const _0x49d231 = () => {
    workspaceState.openingCleanup?.();
    workspaceState.openingCleanup = null;
    if (!workspaceState.isOpening) {
      return false;
    }
    _0x4a756f.preparePreviewVideo();
    const bufferedVideo = workspaceState.bufferedVideo;
    if (!bufferedVideo) {
      return false;
    }
    const _0x464c48 = ["loadeddata", "canplay", "canplaythrough", "seeked", "progress"];
    let _0x42ce39 = 0;
    const _0x3a8003 = () => {
      if (_0x42ce39) {
        windowObject?.clearTimeout?.(_0x42ce39);
        _0x42ce39 = 0;
      }
      _0x464c48.forEach(_0x1ad312 => {
        bufferedVideo.removeEventListener?.(_0x1ad312, _0x554d2a);
      });
      bufferedVideo.removeEventListener?.("error", _0x46575e);
      bufferedVideo.removeEventListener?.("abort", _0x46575e);
    };
    const _0x554d2a = () => {
      if (!workspaceState.isOpening || bufferedVideo !== workspaceState.bufferedVideo || !_0x4a1e5d(bufferedVideo)) {
        return;
      }
      _0x3a8003();
      workspaceState.openingCleanup = null;
      workspaceState.isOpening = false;
      Promise.resolve().then(() => {
        if (!isDestroyed() && !workspaceState.isOpen) {
          _0x2c1fb9();
        }
      });
    };
    const _0x46575e = () => {
      if (!workspaceState.isOpening || bufferedVideo !== workspaceState.bufferedVideo) {
        return;
      }
      _0x3a8003();
      workspaceState.openingCleanup = null;
      workspaceState.isOpening = false;
      _0x4a756f.releaseBufferedVideo();
      requestRender();
      windowObject?.showToast?.("裁剪预览视频加载失败，请稍后重试。", "warn");
    };
    _0x464c48.forEach(_0x1ff6f2 => {
      bufferedVideo.addEventListener?.(_0x1ff6f2, _0x554d2a);
    });
    bufferedVideo.addEventListener?.("error", _0x46575e);
    bufferedVideo.addEventListener?.("abort", _0x46575e);
    _0x42ce39 = windowObject?.setTimeout?.(_0x46575e, PREVIEW_READY_TIMEOUT_MS) || 0;
    workspaceState.openingCleanup = _0x3a8003;
    _0x554d2a();
    return true;
  };
  const _0x1928c8 = ({
    animate = true,
    renderWorkspace = true
  } = {}) => {
    if (workspaceState.isOpening) {
      _0x47d446();
      if (renderWorkspace) {
        requestRender();
      }
      return true;
    }
    if (!workspaceState.isOpen && !workspaceState.motion) {
      return false;
    }
    _0x370aed();
    _0x4fc1f1();
    if (!animate) {
      _0x47d446();
      hideResultHistoryMenu();
      if (renderWorkspace) {
        requestRender();
      }
      return true;
    }
    workspaceState.motion = "to-timeline";
    if (renderWorkspace) {
      requestRender();
    }
    _0x2e0b22("to-timeline", () => {
      _0x47d446();
      if (renderWorkspace) {
        requestRender();
        scrollShotCardIntoView(getProject().workspace.selectedShotId);
      }
    });
    return true;
  };
  return Object.freeze({
    captureKeyframeAtPlayhead: _0x1c6901,
    close: _0x1928c8,
    mergeSelected: _0x1f946f,
    open: _0x2c1fb9,
    requestReverseChange: _0x13fbe0,
    reset: _0x47d446,
    splitAtPlayhead: _0xca2f56,
    syncReverseDraftToProject: _0x52ba39,
    toggleReverse: _0x16a183,
    watchOpeningVideo: _0x49d231
  });
}
