import AppStoreDefault from "../../core/stores/appStore.js";
import { findAvailablePosition, generateId } from "../../core/math.js";
import { commit } from "../../modules/history.js";
import { saveOutputBlob } from "../../modules/project.js";
import { getNodeSpawnPrefs } from "../../modules/nodeSpawn.js";
import { createVideoClipController } from "../../modules/VideoClipController.js";
import { SMART_CLIP_OUTPUT_MODE_ANALYSIS, runSmartClipJob } from "../../services/smartClipJobService.js";
import { buildSourceMediaNodePayload, getAutoMediaSizeByShortSide } from "../../services/fileService.js";
import { attachMediaElementPlaybackSource, getMediaElementCurrentSource } from "../../services/desktopMediaBlobSource.js";
import { captureAnnotatedVideoFrameSnapshot, saveVideoFrameSnapshot, waitForVideoFrame } from "../videoFrameCapture.js";
import { appendMentionPillToPrompt } from "../../modules/nodePromptShared.js";
import { localPathToUrl, urlToLocalPath } from "../../utils/localMediaPath.js";
import { NODE_ANNOTATE_ICON_SVG } from "../sharedIconMarkup.js";
import { createVideoKeyingProjection } from "../../modules/videoKeyingProjection.js";
import { resolveReferenceVideoSourcePath } from "../../modules/referenceInputThumbnail.js";
import { buildSegmentRetakePromptText, buildSegmentRetakePromptTime, calcSegmentRetakeInputStart, getOrphanedSegmentRetakeAnnotationIds, isSegmentRetakeAnnotationInRange, normalizeSegmentRetakeRange, normalizeSegmentRetakeSmartSegments, shouldDeleteManagedRetakeInputNode } from "../../modules/videoRetake/segmentRetakeSession.js";
import { t } from "../../i18n/index.js";
import { isSegmentRetakeEditing } from "../../modules/videoRetake/segmentRetakeModelPolicy.js";
function text(_0x20f264, _0x23eafb = {}) {
  return t("segmentRetake." + _0x20f264, _0x23eafb);
}
function readState() {
  if (typeof AppStoreDefault.getStateRaw === "function") {
    return AppStoreDefault.getStateRaw();
  } else {
    return AppStoreDefault.getState();
  }
}
function clamp(_0xa4ff5a, _0x396a7a, _0x374c88) {
  return Math.max(_0x396a7a, Math.min(_0x374c88, _0xa4ff5a));
}
function measureAnnotationProjection(_0x2a52b2, _0x2cf9f4) {
  const _0x501d4f = _0x2a52b2?.getBoundingClientRect?.();
  const _0x1c2bea = _0x2cf9f4?.getBoundingClientRect?.();
  if (!_0x501d4f || !_0x1c2bea) {
    return null;
  }
  const _0x51cdcd = Math.max(1, Number(_0x2a52b2.offsetWidth) || _0x501d4f.width || 1);
  const _0x262962 = Math.max(1, Number(_0x2a52b2.offsetHeight) || _0x501d4f.height || 1);
  return createVideoKeyingProjection({
    video: {
      rect: _0x501d4f,
      elementWidth: _0x51cdcd,
      elementHeight: _0x262962,
      mediaWidth: Math.max(1, Number(_0x2a52b2.videoWidth) || _0x51cdcd),
      mediaHeight: Math.max(1, Number(_0x2a52b2.videoHeight) || _0x262962),
      objectFit: getComputedStyle(_0x2a52b2).objectFit
    },
    layer: {
      rect: _0x1c2bea,
      width: Math.max(1, Number(_0x2cf9f4.offsetWidth) || _0x1c2bea.width || 1),
      height: Math.max(1, Number(_0x2cf9f4.offsetHeight) || _0x1c2bea.height || 1)
    }
  });
}
function clampClientPointToVideo(_0x2aaab1, _0x440ecf, _0x1a68ef) {
  const video = _0x2aaab1?.video;
  if (!video) {
    return null;
  }
  const _0x33a58c = video.rect.left + video.ox * video.sx;
  const _0x8ea09a = video.rect.top + video.oy * video.sy;
  const _0x4b44fb = _0x33a58c + video.dw * video.sx;
  const _0x51ccb9 = _0x8ea09a + video.dh * video.sy;
  return _0x2aaab1.pickClientPoint(clamp(Number(_0x440ecf), _0x33a58c, _0x4b44fb), clamp(Number(_0x1a68ef), _0x8ea09a, _0x51ccb9));
}
function formatTime(_0x1a1841) {
  const _0x4cfa7d = Math.max(0, Number(_0x1a1841) || 0);
  const _0x186b01 = Math.floor(_0x4cfa7d / 60);
  const _0x5bf732 = _0x4cfa7d - _0x186b01 * 60;
  return String(_0x186b01).padStart(2, "0") + ":" + _0x5bf732.toFixed(2).padStart(5, "0");
}
function sameRange(_0x6a6aa2, _0x3181fa) {
  return Math.abs(Number(_0x6a6aa2?.startSec) - Number(_0x3181fa?.startSec)) < 0.01 && Math.abs(Number(_0x6a6aa2?.endSec) - Number(_0x3181fa?.endSec)) < 0.01;
}
function comparableMediaUrl(_0x5a7707) {
  const _0x2a2a19 = String(_0x5a7707 || "").trim();
  if (!_0x2a2a19) {
    return "";
  }
  try {
    return new URL(_0x2a2a19, globalThis.location?.href || "http://localhost/").href;
  } catch {
    return _0x2a2a19;
  }
}
function resolveLiveSourcePlaybackUrl(_0x1babb6, _0x5aa8ae) {
  const elementById = document.getElementById(String(_0x1babb6?.sourceNodeId || ""));
  const _0x5ee074 = Array.from(elementById?.querySelectorAll?.("video") || []);
  if (_0x5ee074.length === 0) {
    return "";
  }
  const _0x2dcc19 = comparableMediaUrl(_0x5aa8ae);
  const _0x1eb611 = _0x5ee074.find(_0x195266 => {
    const _0x3219f8 = String(_0x195266.dataset?.desktopMediaSourceUrl || "").trim();
    const mediaElementCurrentSource = getMediaElementCurrentSource(_0x195266);
    return _0x2dcc19 && (comparableMediaUrl(_0x3219f8) === _0x2dcc19 || comparableMediaUrl(mediaElementCurrentSource) === _0x2dcc19);
  });
  const _0x2462a9 = _0x1eb611 || _0x5ee074.find(element_3c9bf0 => element_3c9bf0.classList?.contains("video-player")) || _0x5ee074.find(_0x336412 => _0x336412.paused === false) || _0x5ee074[0];
  return getMediaElementCurrentSource(_0x2462a9);
}
export class SegmentRetakeController {
  constructor(_0x453ccb) {
    this.owner = _0x453ccb;
    this.nodeId = _0x453ccb.nodeId;
    this.clipController = createVideoClipController();
    this.smartAbortController = null;
    this.disposed = false;
    this.annotationMode = false;
    this.rangeSyncing = false;
    this.draft = null;
    this.smartSegments = [];
    this.annotationSubmitEpoch = 0;
    this.markerRenderSignature = "";
    this.annotationReconcilePending = false;
    this.unsubscribeAnnotationDependencies = null;
  }
  get nodeData() {
    return readState().nodes?.[this.nodeId] || this.owner._data || {};
  }
  get session() {
    return this.nodeData.segmentRetake || null;
  }
  resolveSourceMedia() {
    const state = readState();
    const segmentRetake = state.nodes?.[this.nodeId]?.segmentRetake || this.session || {};
    const _0x1b49d7 = state.nodes?.[segmentRetake.sourceNodeId] || null;
    const _0x53618a = Object.values(state.edges || {}).find(_0x4c34be => _0x4c34be?.sourceId === segmentRetake.sourceNodeId && _0x4c34be?.targetId === this.nodeId && _0x4c34be?.refSlot === "referenceVideo");
    const _0x8b78a2 = _0x1b49d7 ? resolveReferenceVideoSourcePath(_0x1b49d7, _0x53618a || {
      sourceMediaKey: segmentRetake.sourceMediaKey
    }) : "";
    const _0x349d8a = localPathToUrl(segmentRetake.sourceLocalPath);
    const _0x467b2 = _0x8b78a2 || _0x349d8a || String(segmentRetake.sourceUrl || "").trim();
    return {
      sourceUrl: _0x467b2,
      sourceLocalPath: urlToLocalPath(_0x8b78a2) || String(segmentRetake.sourceLocalPath || "").trim() || urlToLocalPath(segmentRetake.sourceUrl)
    };
  }
  mount({
    root: element_555e7f,
    previewEl: element_13255f,
    promptPanel: _0x2bb044
  }) {
    if (!this.session || !element_555e7f || !element_13255f || !_0x2bb044) {
      return false;
    }
    this.root = element_555e7f;
    this.previewEl = element_13255f;
    this.promptPanel = _0x2bb044;
    element_555e7f.classList.add("segment-retake-node");
    element_13255f.classList.add("segment-retake-preview");
    element_13255f.querySelector(".img-node-placeholder")?.setAttribute("hidden", "");
    this.videoEl = document.createElement("video");
    this.videoEl.className = "segment-retake-video video-player";
    this.videoEl.controls = false;
    this.videoEl.playsInline = true;
    this.videoEl.preload = "auto";
    element_13255f.appendChild(this.videoEl);
    this.owner.videoEl = this.videoEl;
    this.owner._ensurePreviewVideoOverlays?.();
    this.annotationButton = document.createElement("button");
    this.annotationButton.type = "button";
    this.annotationButton.className = "segment-retake-annotate-button";
    this.annotationButton.title = text("annotate.button");
    this.annotationButton.setAttribute("aria-label", text("annotate.button"));
    this.annotationButton.innerHTML = NODE_ANNOTATE_ICON_SVG;
    element_13255f.appendChild(this.annotationButton);
    this.annotationLayer = document.createElement("div");
    this.annotationLayer.className = "segment-retake-annotation-layer";
    element_13255f.appendChild(this.annotationLayer);
    this.controlsStack = document.createElement("div");
    this.controlsStack.className = "segment-retake-controls-stack";
    this.timelineShell = document.createElement("section");
    this.timelineShell.className = "segment-retake-timeline-shell";
    this.timelineShell.setAttribute("aria-label", text("timeline.label"));
    this.timelineRow = document.createElement("div");
    this.timelineRow.className = "segment-retake-timeline-row v2-video-cliprow";
    this.timelineHost = document.createElement("div");
    this.timelineHost.className = "segment-retake-timeline-host";
    this.smartButton = document.createElement("button");
    this.smartButton.type = "button";
    this.smartButton.className = "segment-retake-smart-button v2-video-clip-smartbtn";
    this.smartButton.textContent = text("smart.button");
    this.timelineRow.append(this.timelineHost, this.smartButton);
    this.timelineShell.appendChild(this.timelineRow);
    this.segmentList = document.createElement("div");
    this.segmentList.className = "segment-retake-segment-list";
    this.segmentList.hidden = true;
    this.timelineShell.appendChild(this.segmentList);
    element_555e7f.insertBefore(this.controlsStack, _0x2bb044);
    this.controlsStack.append(this.timelineShell, _0x2bb044);
    this.annotationButton.addEventListener("click", this.onAnnotationButtonClick);
    this.annotationLayer.addEventListener("pointerdown", this.onAnnotationPointerDown);
    this.smartButton.addEventListener("click", this.onSmartClick);
    this.videoEl.addEventListener("click", this.onVideoClick);
    this.videoEl.addEventListener("loadedmetadata", this.onVideoPlaybackStateChange);
    this.videoEl.addEventListener("play", this.onVideoPlaybackStateChange);
    this.videoEl.addEventListener("pause", this.onVideoPlaybackStateChange);
    this.videoEl.addEventListener("ended", this.onVideoPlaybackStateChange);
    const session = this.session;
    const {
      sourceUrl: sourceUrl,
      sourceLocalPath: sourceLocalPath
    } = this.resolveSourceMedia();
    const liveSourcePlaybackUrl = resolveLiveSourcePlaybackUrl(session, sourceUrl);
    this.videoEl.dataset.videoClipSourceUrl = sourceUrl;
    attachMediaElementPlaybackSource(this.videoEl, sourceUrl, {
      playbackUrl: liveSourcePlaybackUrl,
      preload: "auto",
      load: false,
      shouldAssign: () => !this.disposed
    }).catch(() => {
      if (!this.disposed) {
        window.showToast?.(text("errors.invalidSource"), "error");
      }
    });
    this.clipController.initForSource({
      wrapperEl: this.timelineHost,
      videoEl: this.videoEl,
      sourceUrl: sourceUrl,
      sourceLocalPath: sourceLocalPath,
      durationSec: session.sourceDurationSec,
      initialStartSec: session.range?.startSec,
      initialEndSec: session.range?.endSec,
      anchorId: this.nodeId,
      embedded: true,
      selectionBodyCursor: "pointer",
      onEscape: () => this.cancelAnnotation(),
      onRangeChange: _0x30ef54 => this.onRangeChange(_0x30ef54)
    });
    this.owner._syncVideoControlsFromVideo?.(this.videoEl);
    this.renderMarkers();
    this.observePrompt();
    this.syncAnnotationPresentation();
    this.observeAnnotationDependencies();
    return true;
  }
  onAnnotationButtonClick = event_44394f => {
    event_44394f.preventDefault();
    event_44394f.stopPropagation();
    if (this.annotationMode) {
      this.cancelAnnotation();
    } else {
      this.beginAnnotation();
    }
  };
  onVideoClick = event_4ad076 => {
    if (this.annotationMode) {
      return;
    }
    event_4ad076.preventDefault();
    event_4ad076.stopPropagation();
    this.owner._toggleVideoPlayPause?.(this.videoEl);
  };
  onVideoPlaybackStateChange = () => {
    this.owner._syncVideoControlsFromVideo?.(this.videoEl);
  };
  beginAnnotation() {
    this.annotationMode = true;
    this.previewEl.classList.add("is-segment-retake-annotating");
    this.annotationButton.classList.add("is-active");
    this.videoEl.pause?.();
    this.owner._syncVideoControlsFromVideo?.(this.videoEl);
  }
  cancelAnnotation() {
    this.clearAnnotationDraft();
    this.annotationMode = false;
    this.previewEl?.classList.remove("is-segment-retake-annotating");
    this.annotationButton?.classList.remove("is-active");
    this.owner._syncVideoControlsFromVideo?.(this.videoEl);
  }
  clearAnnotationDraft() {
    this.annotationSubmitEpoch += 1;
    this.draft = null;
    this.annotationLayer?.replaceChildren();
  }
  onAnnotationPointerDown = event => {
    if (!this.annotationMode || event.button !== 0) {
      return;
    }
    if (event.target?.closest?.(".segment-retake-annotation-composer")) {
      event.stopPropagation();
      return;
    }
    const _0x1cd632 = measureAnnotationProjection(this.videoEl, this.annotationLayer);
    const _0x254cdb = clampClientPointToVideo(_0x1cd632, event.clientX, event.clientY);
    if (!_0x1cd632 || !_0x254cdb) {
      return;
    }
    const element = document.createElement("div");
    element.className = "segment-retake-draft-rect";
    this.annotationLayer.replaceChildren(element);
    this.draft = {
      projection: _0x1cd632,
      startPoint: _0x254cdb,
      draftEl: element
    };
    this.annotationLayer.setPointerCapture?.(event.pointerId);
    const _0x345d26 = event2 => {
      if (!this.draft) {
        return;
      }
      const _0x3f1afa = clampClientPointToVideo(_0x1cd632, event2.clientX, event2.clientY);
      if (!_0x3f1afa) {
        return;
      }
      const _0x29f2b0 = Math.min(_0x254cdb.nx, _0x3f1afa.nx);
      const _0x409eec = Math.min(_0x254cdb.ny, _0x3f1afa.ny);
      const _0x131f55 = Math.max(_0x254cdb.nx, _0x3f1afa.nx);
      const _0x48f26a = Math.max(_0x254cdb.ny, _0x3f1afa.ny);
      const _0x2c2025 = _0x1cd632.normalizedToLayerPoint(_0x29f2b0, _0x409eec);
      const _0x262579 = _0x1cd632.normalizedToLayerPoint(_0x131f55, _0x48f26a);
      if (!_0x2c2025 || !_0x262579) {
        return;
      }
      const x = _0x2c2025.x;
      const y = _0x2c2025.y;
      const _0x3854ff = _0x262579.x - _0x2c2025.x;
      const _0x32c566 = _0x262579.y - _0x2c2025.y;
      Object.assign(element.style, {
        left: x + "px",
        top: y + "px",
        width: _0x3854ff + "px",
        height: _0x32c566 + "px"
      });
      this.draft.normalizedRect = {
        x: _0x29f2b0,
        y: _0x409eec,
        width: _0x131f55 - _0x29f2b0,
        height: _0x48f26a - _0x409eec
      };
      this.draft.clientSize = {
        width: _0x3854ff * _0x1cd632.layer.sx,
        height: _0x32c566 * _0x1cd632.layer.sy
      };
    };
    const _0x1b9633 = _0x1a9385 => {
      this.annotationLayer.removeEventListener("pointermove", _0x345d26);
      this.annotationLayer.removeEventListener("pointerup", _0x264b27);
      this.annotationLayer.removeEventListener("pointercancel", _0x1a904e);
      this.annotationLayer.releasePointerCapture?.(_0x1a9385);
    };
    const _0x264b27 = event_283aaf => {
      _0x1b9633(event_283aaf.pointerId);
      if (!this.draft?.normalizedRect || this.draft.clientSize?.width < 8 || this.draft.clientSize?.height < 8) {
        this.clearAnnotationDraft();
        return;
      }
      this.showAnnotationComposer();
    };
    const _0x1a904e = event_38537f => {
      _0x1b9633(event_38537f.pointerId);
      this.clearAnnotationDraft();
    };
    this.annotationLayer.addEventListener("pointermove", _0x345d26);
    this.annotationLayer.addEventListener("pointerup", _0x264b27);
    this.annotationLayer.addEventListener("pointercancel", _0x1a904e);
    event.preventDefault();
    event.stopPropagation();
  };
  showAnnotationComposer() {
    const element = document.createElement("div");
    element.className = "segment-retake-annotation-composer";
    const element2 = document.createElement("input");
    element2.type = "text";
    element2.placeholder = text("annotate.placeholder");
    element2.maxLength = 500;
    const element3 = document.createElement("button");
    element3.type = "button";
    element3.textContent = text("annotate.cancel");
    const element4 = document.createElement("button");
    element4.type = "button";
    element4.className = "is-primary";
    element4.textContent = text("annotate.confirm");
    element4.disabled = true;
    element2.addEventListener("input", () => {
      element4.disabled = !element2.value.trim();
    });
    element2.addEventListener("keydown", event => {
      if (event.key === "Enter" && !element4.disabled) {
        event.preventDefault();
        this.confirmAnnotation(element2.value, element4);
      }
      if (event.key === "Escape") {
        event.preventDefault();
        this.clearAnnotationDraft();
      }
    });
    element3.addEventListener("click", () => this.clearAnnotationDraft());
    element4.addEventListener("click", () => void this.confirmAnnotation(element2.value, element4));
    element.append(element2, element3, element4);
    this.annotationLayer.appendChild(element);
    element2.focus();
    this.draft.composer = element;
  }
  async confirmAnnotation(_0x5a25fd, element_1374ef) {
    const _0x308f74 = String(_0x5a25fd || "").trim();
    if (!_0x308f74 || !this.draft || element_1374ef.disabled) {
      return;
    }
    const draft = this.draft;
    const _0x25a79a = Number(this.videoEl.currentTime) || 0;
    const _0x57ad51 = ++this.annotationSubmitEpoch;
    element_1374ef.disabled = true;
    element_1374ef.setAttribute("aria-busy", "true");
    try {
      const _0x838b1 = await waitForVideoFrame(this.videoEl);
      if (_0x57ad51 !== this.annotationSubmitEpoch || this.disposed) {
        return;
      }
      if (!_0x838b1) {
        throw new Error(text("errors.frameNotReady"));
      }
      const {
        normalizedRect: normalizedRect,
        projection: projection
      } = draft;
      const _0x3e535d = {
        x: normalizedRect.x * projection.video.vw,
        y: normalizedRect.y * projection.video.vh,
        width: normalizedRect.width * projection.video.vw,
        height: normalizedRect.height * projection.video.vh
      };
      const id = generateId("retake-annotation");
      const _0x235b51 = getComputedStyle(document.documentElement).getPropertyValue("--purple").trim();
      const _0x454137 = await captureAnnotatedVideoFrameSnapshot(this.videoEl, _0x3e535d, {
        strokeStyle: _0x235b51 || undefined
      });
      if (_0x57ad51 !== this.annotationSubmitEpoch || this.disposed) {
        return;
      }
      const _0x5adb66 = await saveVideoFrameSnapshot(_0x454137, saveOutputBlob);
      if (_0x57ad51 !== this.annotationSubmitEpoch || this.disposed) {
        return;
      }
      const annotationNode = this.createAnnotationNode({
        annotationId: id,
        annotationTimeSec: _0x25a79a,
        requirement: _0x308f74,
        sourceRect: _0x3e535d,
        snapshot: _0x454137,
        saved: _0x5adb66
      });
      if (!this.appendPromptAnnotation(annotationNode.annotation, annotationNode.node)) {
        this.deleteAnnotation(annotationNode.annotation.id);
        throw new Error(text("errors.annotationFailed"));
      }
      commit();
      window._triggerLocalCacheSave?.();
      this.cancelAnnotation();
      this.renderMarkers();
    } catch (error_59409c) {
      window.showToast?.(error_59409c?.message || text("errors.annotationFailed"), "error");
      if (element_1374ef.isConnected) {
        element_1374ef.disabled = false;
        element_1374ef.removeAttribute("aria-busy");
      }
    }
  }
  createAnnotationNode({
    annotationId: _0x2db5b0,
    annotationTimeSec: _0x206290,
    requirement: _0x1e9847,
    sourceRect: _0x242da3,
    snapshot: _0x1ba5e9,
    saved: _0x284a93
  }) {
    const state = readState();
    const _0x202c7f = state.nodes?.[this.nodeId];
    const segmentRetake = _0x202c7f?.segmentRetake || this.session;
    const _0x461253 = Array.isArray(segmentRetake?.annotations) ? segmentRetake.annotations : [];
    const {
      spacing: spacing,
      direction: direction,
      avoidOverlap: avoidOverlap
    } = getNodeSpawnPrefs();
    const autoMediaSizeByShortSide = getAutoMediaSizeByShortSide(_0x1ba5e9.width, _0x1ba5e9.height);
    const _0x21e6fe = calcSegmentRetakeInputStart({
      targetNode: _0x202c7f,
      itemWidth: autoMediaSizeByShortSide.width,
      itemHeight: autoMediaSizeByShortSide.height,
      index: _0x461253.length,
      spacing: spacing,
      direction: direction
    });
    const _0x28c5f7 = avoidOverlap ? findAvailablePosition(state.nodes || {}, _0x21e6fe.x, _0x21e6fe.y, autoMediaSizeByShortSide.width, autoMediaSizeByShortSide.height, spacing, "down") : {
      x: _0x21e6fe.x,
      y: _0x21e6fe.y
    };
    const id = generateId("source-image-retake");
    const id2 = generateId("edge-retake-annotation");
    const sourceMediaNodePayload = buildSourceMediaNodePayload({
      id: id,
      type: "source-image",
      x: _0x28c5f7.x,
      y: _0x28c5f7.y,
      width: autoMediaSizeByShortSide.width,
      height: autoMediaSizeByShortSide.height,
      naturalWidth: _0x1ba5e9.width,
      naturalHeight: _0x1ba5e9.height,
      name: buildSegmentRetakePromptTime(_0x206290),
      src: _0x284a93.src,
      localPath: _0x284a93.localPath,
      originalLocalPath: _0x284a93.originalLocalPath,
      displayLocalPath: _0x284a93.displayLocalPath,
      thumbLocalPath: _0x284a93.thumbLocalPath,
      fileName: _0x284a93.fileName,
      fixedSize: true,
      needsAutoResize: false,
      segmentRetakeManaged: true,
      segmentRetakeOwnerId: this.nodeId,
      segmentRetakeAnnotationId: _0x2db5b0
    });
    const _0x3af5bb = {
      id: _0x2db5b0,
      nodeId: id,
      edgeId: id2,
      timeSec: _0x206290,
      requirement: _0x1e9847,
      rect: _0x242da3,
      thumbnailUrl: _0x284a93.src
    };
    AppStoreDefault.batch(() => {
      AppStoreDefault.addNode(sourceMediaNodePayload);
      AppStoreDefault.addEdge({
        id: id2,
        sourceId: id,
        targetId: this.nodeId,
        refSlot: "referenceImage"
      });
      AppStoreDefault.updateNodeData(this.nodeId, {
        segmentRetake: {
          ...segmentRetake,
          annotations: [..._0x461253, _0x3af5bb]
        }
      });
      AppStoreDefault.setSelectedNodes([this.nodeId]);
    });
    this.owner._updateSubmitButtonState?.();
    return {
      node: sourceMediaNodePayload,
      annotation: _0x3af5bb
    };
  }
  appendPromptAnnotation(_0x4ec28, _0x2bf4df) {
    const _0x38508f = appendMentionPillToPrompt(this.owner, {
      origin: "node",
      nodeId: _0x2bf4df.id,
      type: "image",
      label: _0x2bf4df.name,
      refLabel: _0x2bf4df.name
    }, {
      focus: false
    });
    if (!_0x38508f) {
      return false;
    }
    _0x38508f.dataset.retakeAnnotationId = _0x4ec28.id;
    const element = document.createElement("span");
    element.className = "segment-retake-prompt-instruction";
    element.dataset.retakeAnnotationId = _0x4ec28.id;
    element.contentEditable = "false";
    element.textContent = buildSegmentRetakePromptText(_0x4ec28.requirement);
    const textNode = document.createTextNode("\xA0");
    const nextSibling = _0x38508f.nextSibling || _0x38508f;
    nextSibling.after(element, textNode);
    this.owner.promptEl.dispatchEvent(new Event("input", {
      bubbles: true
    }));
    return true;
  }
  observePrompt() {
    if (!this.owner.promptEl) {
      return;
    }
    this.onPromptInput = () => {
      queueMicrotask(() => {
        if (this.disposed) {
          return;
        }
        for (const _0x2d7afa of this.session?.annotations || []) {
          const _0x5c6411 = CSS.escape(_0x2d7afa.id);
          const _0x3863a0 = this.owner.promptEl.querySelector(".ref-pill[data-retake-annotation-id=\"" + _0x5c6411 + "\"]");
          const _0x402f39 = this.owner.promptEl.querySelector(".segment-retake-prompt-instruction[data-retake-annotation-id=\"" + _0x5c6411 + "\"]");
          if (!_0x3863a0 || !_0x402f39) {
            this.deleteAnnotation(_0x2d7afa.id, {
              promptAlreadyRemoved: true
            });
          }
        }
      });
    };
    this.owner.promptEl.addEventListener("input", this.onPromptInput);
  }
  syncAnnotationPresentation() {
    const state = readState();
    const annotations = this.session?.annotations || [];
    const _0x43cb0e = {};
    let _0xea3294 = false;
    for (const _0x57ef9c of annotations) {
      const segmentRetakePromptTime = buildSegmentRetakePromptTime(_0x57ef9c.timeSec);
      const _0x316e0d = state.nodes?.[_0x57ef9c.nodeId];
      if (_0x316e0d?.segmentRetakeManaged === true && _0x316e0d.segmentRetakeOwnerId === this.nodeId && _0x316e0d.name !== segmentRetakePromptTime) {
        _0x43cb0e[_0x57ef9c.nodeId] = {
          name: segmentRetakePromptTime
        };
      }
      const _0x2f6333 = CSS.escape(_0x57ef9c.id);
      this.owner.promptEl?.querySelectorAll(".segment-retake-prompt-time[data-retake-annotation-id=\"" + _0x2f6333 + "\"]").forEach(_0x2d5eae => {
        _0x2d5eae.remove();
        _0xea3294 = true;
      });
      const _0x79393f = this.owner.promptEl?.querySelector(".ref-pill[data-retake-annotation-id=\"" + _0x2f6333 + "\"]");
      const _0x3c899f = _0x79393f?.querySelector?.(".ref-pill-label");
      if (_0x79393f && (_0x79393f.dataset.label !== segmentRetakePromptTime || _0x79393f.dataset.refLabel !== segmentRetakePromptTime)) {
        _0x79393f.dataset.label = segmentRetakePromptTime;
        _0x79393f.dataset.refLabel = segmentRetakePromptTime;
        if (_0x3c899f) {
          _0x3c899f.textContent = segmentRetakePromptTime;
        } else {
          _0x79393f.textContent = segmentRetakePromptTime;
        }
        _0xea3294 = true;
      }
    }
    if (Object.keys(_0x43cb0e).length > 0) {
      AppStoreDefault.updateNodesData(_0x43cb0e);
    }
    if (_0xea3294) {
      this.owner.promptEl?.dispatchEvent(new Event("input", {
        bubbles: true
      }));
      window._triggerLocalCacheSave?.();
    }
  }
  observeAnnotationDependencies() {
    this.unsubscribeAnnotationDependencies?.();
    this.unsubscribeAnnotationDependencies = AppStoreDefault.subscribeSelector(_0x5a0a33 => {
      const annotations = _0x5a0a33.nodes?.[this.nodeId]?.segmentRetake?.annotations;
      return JSON.stringify((Array.isArray(annotations) ? annotations : []).map(_0x2882cf => [_0x2882cf.id, Boolean(_0x5a0a33.nodes?.[_0x2882cf.nodeId]), Boolean(_0x5a0a33.edges?.[_0x2882cf.edgeId])]));
    }, () => this.scheduleAnnotationReconcile());
  }
  scheduleAnnotationReconcile() {
    if (this.disposed || this.annotationReconcilePending) {
      return;
    }
    const state = readState();
    const _0x4cc4aa = state.nodes?.[this.nodeId];
    if (!isSegmentRetakeEditing(_0x4cc4aa)) {
      return;
    }
    const orphanedSegmentRetakeAnnotationIds = getOrphanedSegmentRetakeAnnotationIds({
      session: _0x4cc4aa.segmentRetake,
      nodes: state.nodes,
      edges: state.edges
    });
    if (orphanedSegmentRetakeAnnotationIds.length === 0) {
      return;
    }
    this.annotationReconcilePending = true;
    queueMicrotask(() => {
      try {
        if (this.disposed) {
          return;
        }
        const state2 = readState();
        const _0x86ada3 = state2.nodes?.[this.nodeId];
        if (!isSegmentRetakeEditing(_0x86ada3)) {
          return;
        }
        const orphanedSegmentRetakeAnnotationIds2 = getOrphanedSegmentRetakeAnnotationIds({
          session: _0x86ada3.segmentRetake,
          nodes: state2.nodes,
          edges: state2.edges
        });
        orphanedSegmentRetakeAnnotationIds2.forEach(_0x462ca6 => {
          this.deleteAnnotation(_0x462ca6);
        });
      } finally {
        this.annotationReconcilePending = false;
      }
    });
  }
  deleteAnnotation(_0x16d741, {
    promptAlreadyRemoved = false
  } = {}) {
    const state = readState();
    const _0x2c1137 = state.nodes?.[this.nodeId];
    const segmentRetake = _0x2c1137?.segmentRetake;
    const _0x21356f = Array.isArray(segmentRetake?.annotations) ? segmentRetake.annotations : [];
    const _0x2622fb = _0x21356f.find(_0x1ca159 => _0x1ca159.id === _0x16d741);
    if (!_0x2622fb) {
      return false;
    }
    const _0x5378ba = Object.values(state.edges || {});
    const shouldDeleteManagedRetakeInputNode2 = shouldDeleteManagedRetakeInputNode({
      node: state.nodes?.[_0x2622fb.nodeId],
      nodeId: _0x2622fb.nodeId,
      ownerEdgeId: _0x2622fb.edgeId,
      edges: _0x5378ba
    });
    AppStoreDefault.batch(() => {
      if (state.edges?.[_0x2622fb.edgeId]) {
        AppStoreDefault.removeEdge(_0x2622fb.edgeId);
      }
      if (shouldDeleteManagedRetakeInputNode2) {
        AppStoreDefault.deleteNodes([_0x2622fb.nodeId]);
      }
      AppStoreDefault.updateNodeData(this.nodeId, {
        segmentRetake: {
          ...segmentRetake,
          annotations: _0x21356f.filter(_0x2372be => _0x2372be.id !== _0x16d741)
        }
      });
    });
    if (!promptAlreadyRemoved) {
      this.owner.promptEl?.querySelectorAll("[data-retake-annotation-id=\"" + CSS.escape(_0x16d741) + "\"]").forEach(_0x4d1898 => _0x4d1898.remove());
      this.owner.promptEl?.dispatchEvent(new Event("input", {
        bubbles: true
      }));
    }
    commit();
    window._triggerLocalCacheSave?.();
    this.owner._updateSubmitButtonState?.();
    this.renderMarkers();
    return true;
  }
  onRangeChange(_0x178d30) {
    if (this.disposed || this.rangeSyncing) {
      return;
    }
    this.renderMarkers(_0x178d30);
    if (_0x178d30.transient) {
      return;
    }
    const session = this.session;
    const segmentRetakeRange = normalizeSegmentRetakeRange(_0x178d30, _0x178d30.sourceDurationSec || session?.sourceDurationSec);
    if (!sameRange(segmentRetakeRange, _0x178d30)) {
      this.rangeSyncing = true;
      this.clipController.setSourceRange(segmentRetakeRange.startSec, segmentRetakeRange.endSec);
      this.rangeSyncing = false;
    }
    if (sameRange(segmentRetakeRange, session?.range)) {
      return;
    }
    AppStoreDefault.updateNodeData(this.nodeId, {
      segmentRetake: {
        ...session,
        range: segmentRetakeRange
      }
    });
    this.owner._updateSubmitButtonState?.();
    window._triggerLocalCacheSave?.();
  }
  renderMarkers(_0x3ccba9 = null, {
    force = false
  } = {}) {
    const sourceTimelineElements = this.clipController.getSourceTimelineElements();
    if (!sourceTimelineElements?.trackEl) {
      return;
    }
    const session = this.session;
    const _0x426644 = Number(session?.sourceDurationSec) || 0;
    const range = _0x3ccba9 || session?.range || {};
    const _0x153aab = JSON.stringify({
      duration: _0x426644,
      range: [Number(range.startSec) || 0, Number(range.endSec) || 0],
      annotations: (session?.annotations || []).map(_0x33a9c5 => [_0x33a9c5.id, Number(_0x33a9c5.timeSec) || 0, _0x33a9c5.requirement, _0x33a9c5.thumbnailUrl])
    });
    if (!force && _0x153aab === this.markerRenderSignature) {
      return;
    }
    this.markerRenderSignature = _0x153aab;
    sourceTimelineElements.trackEl.querySelectorAll(".segment-retake-marker").forEach(_0x2ccc75 => _0x2ccc75.remove());
    for (const _0x9f498b of session?.annotations || []) {
      const element = document.createElement("div");
      element.className = "segment-retake-marker";
      element.tabIndex = 0;
      element.setAttribute("role", "button");
      if (!isSegmentRetakeAnnotationInRange(_0x9f498b, range)) {
        element.classList.add("is-invalid");
      }
      element.style.left = clamp(Number(_0x9f498b.timeSec) / _0x426644 * 100, 0, 100) + "%";
      element.setAttribute("aria-label", text("marker.label", {
        time: formatTime(_0x9f498b.timeSec)
      }));
      const element2 = document.createElement("span");
      element2.className = "segment-retake-marker-popover";
      const element3 = document.createElement("img");
      element3.src = _0x9f498b.thumbnailUrl || "";
      element3.alt = "";
      const element4 = document.createElement("span");
      element4.textContent = formatTime(_0x9f498b.timeSec) + " · " + _0x9f498b.requirement;
      const element5 = document.createElement("button");
      element5.type = "button";
      element5.textContent = text("marker.delete");
      element5.addEventListener("click", event_51dffd => {
        event_51dffd.preventDefault();
        event_51dffd.stopPropagation();
        this.deleteAnnotation(_0x9f498b.id);
      });
      element2.append(element3, element4, element5);
      element.appendChild(element2);
      const _0x1eb9e9 = () => {
        const boundingClientRect = element.getBoundingClientRect();
        element2.style.left = clamp(boundingClientRect.left - 46, 8, Math.max(8, window.innerWidth - 340)) + "px";
        element2.style.top = clamp(boundingClientRect.bottom + 8, 8, Math.max(8, window.innerHeight - 150)) + "px";
      };
      element.addEventListener("mouseenter", _0x1eb9e9);
      element.addEventListener("focus", _0x1eb9e9);
      const _0x3b1a16 = () => {
        this.videoEl.currentTime = Number(_0x9f498b.timeSec) || 0;
      };
      element.addEventListener("click", _0x3b1a16);
      element.addEventListener("keydown", event => {
        if (event.key !== "Enter" && event.key !== " ") {
          return;
        }
        event.preventDefault();
        _0x3b1a16();
      });
      sourceTimelineElements.trackEl.appendChild(element);
    }
  }
  onSmartClick = async event_118e42 => {
    event_118e42.preventDefault();
    event_118e42.stopPropagation();
    if (this.smartAbortController) {
      this.smartAbortController.abort();
      return;
    }
    const session = this.session;
    if (Number(session?.sourceDurationSec) < 4) {
      window.showToast?.(text("errors.durationTooShort"), "warn");
      return;
    }
    const sourceUrl = this.resolveSourceMedia().sourceUrl;
    this.smartAbortController = new AbortController();
    this.smartButton.classList.add("is-loading");
    this.smartButton.textContent = text("smart.analyzing");
    try {
      const _0xbab97b = await runSmartClipJob({
        src: sourceUrl,
        signal: this.smartAbortController.signal,
        options: {
          mode: "stable",
          unlimitedSegments: true,
          outputMode: SMART_CLIP_OUTPUT_MODE_ANALYSIS,
          maxSegmentDurationSec: 30
        }
      });
      if (this.disposed) {
        return;
      }
      this.smartSegments = normalizeSegmentRetakeSmartSegments(_0xbab97b.segments, session.sourceDurationSec);
      this.renderSmartSegments();
    } catch (error_4e97c6) {
      if (error_4e97c6?.code !== "cancelled") {
        window.showToast?.(error_4e97c6?.message || text("errors.smartFailed"), "error");
      }
    } finally {
      this.smartAbortController = null;
      if (this.smartButton?.isConnected) {
        this.smartButton.classList.remove("is-loading");
        this.smartButton.textContent = text("smart.button");
      }
    }
  };
  renderSmartSegments() {
    this.segmentList.replaceChildren();
    this.segmentList.hidden = this.smartSegments.length === 0;
    this.smartSegments.forEach((_0x15d618, _0x186d70) => {
      const element = document.createElement("button");
      element.type = "button";
      element.textContent = text("smart.segment", {
        index: _0x186d70 + 1,
        start: formatTime(_0x15d618.startSec),
        end: formatTime(_0x15d618.endSec)
      });
      element.addEventListener("click", () => {
        this.clipController.setSourceRange(_0x15d618.startSec, _0x15d618.endSec);
      });
      this.segmentList.appendChild(element);
    });
  }
  update(_0x45db81) {
    if (this.disposed) {
      return;
    }
    if (!isSegmentRetakeEditing(_0x45db81)) {
      this.dispose();
      if (this.owner._segmentRetakeController === this) {
        this.owner._segmentRetakeController = null;
      }
      this.owner._ensurePreviewVideoOverlays?.();
      this.owner._loadVideoWhenMediaReady?.();
      return;
    }
    this.renderMarkers();
    this.scheduleAnnotationReconcile();
  }
  dispose() {
    this.disposed = true;
    this.unsubscribeAnnotationDependencies?.();
    this.unsubscribeAnnotationDependencies = null;
    this.smartAbortController?.abort();
    this.smartAbortController = null;
    this.owner.promptEl?.removeEventListener("input", this.onPromptInput);
    this.onPromptInput = null;
    this.clipController.exit({
      silent: true,
      reason: "unmount"
    });
    this.annotationButton?.removeEventListener("click", this.onAnnotationButtonClick);
    this.annotationLayer?.removeEventListener("pointerdown", this.onAnnotationPointerDown);
    this.smartButton?.removeEventListener("click", this.onSmartClick);
    this.videoEl?.removeEventListener("click", this.onVideoClick);
    this.videoEl?.removeEventListener("loadedmetadata", this.onVideoPlaybackStateChange);
    this.videoEl?.removeEventListener("play", this.onVideoPlaybackStateChange);
    this.videoEl?.removeEventListener("pause", this.onVideoPlaybackStateChange);
    this.videoEl?.removeEventListener("ended", this.onVideoPlaybackStateChange);
    if (this.controlsStack?.isConnected && this.promptPanel?.parentElement === this.controlsStack) {
      this.controlsStack.before(this.promptPanel);
    }
    this.controlsStack?.remove();
    this.annotationLayer?.remove();
    this.annotationButton?.remove();
    if (this.owner.videoEl === this.videoEl) {
      this.owner.videoEl = null;
    }
    this.videoEl?.remove();
    this.root?.classList.remove("segment-retake-node");
    this.previewEl?.classList.remove("segment-retake-preview", "is-segment-retake-annotating");
  }
}
export function createSegmentRetakeController(_0x2efe2f) {
  return new SegmentRetakeController(_0x2efe2f);
}
export function mountSegmentRetakeController(_0x52132a, {
  root: _0x553d70,
  promptPanel: _0x523c0c
} = {}) {
  _0x52132a._segmentRetakeController?.dispose?.();
  const segmentRetakeController = createSegmentRetakeController(_0x52132a);
  _0x52132a._segmentRetakeController = segmentRetakeController;
  segmentRetakeController.mount({
    root: _0x553d70,
    previewEl: _0x52132a.previewEl,
    promptPanel: _0x523c0c
  });
  return segmentRetakeController;
}
