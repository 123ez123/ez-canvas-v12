import AppStoreDefault from "../core/stores/appStore.js";
import { onLocaleChange, t } from "../i18n/index.js";
import { resumeAsyncVideoTask, resumeRunningHubVideoTask } from "../../api/aiVideoApi.js";
import { ensureConfig, getProviderConfig } from "../../api/configApi.js";
import { fetchVideoMetaFromServer } from "../../api/videoMetaApi.js";
import { desktopBridge } from "../services/desktopBridge.js";
import { fetchVideoFirstFrameThumbFromServer } from "../../api/videoThumbApi.js";
import { fetchRemoteBlob, saveOutputFromUrlToServer, saveOutputToServer } from "../../api/projectsV2Api.js";
import { resumeRunninghubWorkflowTask } from "../../api/runninghubWorkflowApi.js";
import { discardLocalStagedAsset, importLocalStagedAsset, uploadFile } from "../modules/project.js";
import { startLoading, stopLoading } from "../modules/loadingOverlay.js";
import VideoKeyingControllerDefault from "../modules/VideoKeyingController.js";
import { commit } from "../modules/history.js";
import { startNodeResizePreview } from "../modules/interaction/nodeResizePreview.js";
import { VIDEO_TOOLBAR_HTML, bindVideoToolbarEvents } from "./NodeToolbarConfig.js";
import { registerStaticInnerHTML, setStaticInnerHTML } from "../utils/dom.js";
import { CANVAS_VIDEO_IMPORT_MAX_BYTES, CANVAS_VIDEO_IMPORT_MAX_MB, buildSourceMediaNodePayload, getAutoMediaSizeByShortSide } from "../services/fileService.js";
import { buildCanvasVideoProxyPromotionPatch, buildCanvasLocalVideoFields, resolveCanvasVideoUrl } from "../services/canvasMediaLocalService.js";
import { requestVisibleVideoProxyMigration } from "../services/mediaTaskService.js";
import { isTaskTerminal, resolveGenerationUiState, shouldShowGenerationResultLoadingUi } from "../core/generationTaskUiState.js";
import { resumeTask } from "../core/generationTaskRuntime.js";
import { extractCurrentVideoFrameToImageNode } from "../modules/videoFrameExtraction.js";
import { attachVideoPlaybackRecovery, detachVideoPlaybackRecovery, getVideoCurrentSource, logVideoPlaybackEvent } from "./video-node/mediaPlaybackRecovery.js";
import { attachMediaElementPlaybackSource, clearDesktopMediaPlaybackSourceMetadata, isMediaElementPlaybackSource } from "../services/desktopMediaBlobSource.js";
import { localPathToUrl, pickResultLocalPath, urlToLocalPath } from "../utils/localMediaPath.js";
import { getVideoSourceKey } from "../modules/modelInputPolicy.js";
import { buildVideoMutedPatch, readVideoAudioDefaultEnabledFromStore, resolveVideoMutedPreference } from "./video-node/videoMuteState.js";
import { createHoverVideoPlaybackLifecycle, isExternallyOwnedVideoPlayback, shouldKeepManualPlaybackPresentationActive, shouldTakeOverActiveHoverPlayback } from "./shared/hoverVideoPlaybackLifecycle.js";
import { startMediaProgressDragSession } from "./shared/mediaProgressDragSession.js";
import { deactivateSourceVideoHoverPlayback, releaseIdleSourceVideoHoverPlaybackMedia, shouldActivateSourceVideoHoverPlayback, syncSourceVideoPlaybackChromeVisibility } from "./source-video/sourceVideoHoverPlayback.js";
import { setSourceVideoManualLoopPlayback, toggleSourceVideoManualPlayback } from "./source-video/sourceVideoManualPlayback.js";
import { isCanvasImagePreloadRecentlyResolved, preloadCanvasImage } from "../modules/canvasMediaScheduler.js";
import { shouldDeferRendererDetailsOnMount, shouldDeferRendererMediaOnMount, shouldPrebuildRendererRuntimeOffscreen } from "../core/rendererDeferredMedia.js";
import { hasPresentedVideoFrame, resetVideoFramePresentation, watchVideoFramePresentation } from "../services/videoFramePresentation.js";
import { hasReportedSourceVideoMediaSlotFrame, reportSourceVideoMediaSlotFrameOnce, scheduleSourceVideoFramePresentationCommit } from "./video-node/sourceVideoFramePresentationBatch.js";
import { acquireLocalVideoPlaybackObjectUrlResult, releaseLocalVideoPlaybackObjectUrlOwner } from "../services/localVideoPlaybackObjectUrlService.js";
import { revokeTrackedMediaObjectUrl } from "../services/mediaObjectUrlRegistry.js";
import { createVideoNodeUpdatePerf } from "./video-node/videoNodeUpdatePerf.js";
import { createVideoGenerationErrorCard } from "./video-node/videoGenerationErrorCard.js";
import { isFailedVideoOutputLocalization } from "./video-node/videoOutputRecoveryEligibility.js";
import { openSourceVideoFullscreenPreview } from "./video-node/sourceVideoFullscreenPreview.js";
import { hasSourceVideoRecoveryWork, isClientFetchableMediaUrl, isDesktopRenderer, isSourceVideoInteractionBusy, scheduleSourceVideoIdleTask, shouldFetchVideoMetaForNodeInfo, sourceVideoText } from "./source-video/sourceVideoRuntime.js";
import { buildSourceVideoUploadSizePatch, createVideoCapturePreviewUrl, readVideoFileNaturalSize, waitForNextPaint } from "./source-video/sourceVideoUploadMedia.js";
import { buildRunningHubVideoTerminalStatePatch, buildSourceVideoRecoveryFailurePatch, getVideoMattingModelId, isRunningHubVideoTask, resolveRunningHubVideoStatusName, resolveSourceVideoGenerationFailureMessage } from "./source-video/sourceVideoTaskState.js";
import { resolveSourceVideoMediaTaskSrc, resolveSourceVideoPosterSrc } from "./source-video/sourceVideoMediaState.js";
import { clearSourceVideoPlaybackFeedback, playSourceVideoWithFeedback } from "./source-video/sourceVideoPlaybackFeedback.js";
export { buildSourceVideoUploadSizePatch, resolveSourceVideoGenerationFailureMessage, resolveSourceVideoMediaTaskSrc, resolveSourceVideoPosterSrc };
const SOURCE_VIDEO_MIN_SIZE = 150;
const SOURCE_VIDEO_POSTER_PRELOAD = "metadata";
const SOURCE_VIDEO_POSTER_PRELOAD_PRIORITY = 55;
const SOURCE_VIDEO_RENDER_PIN_REASON = "source-video:playback";
const SOURCE_VIDEO_LOCAL_BLOB_MAX_BYTES = 67108864;
const SOURCE_VIDEO_LOCAL_BLOB_FETCH_TIMEOUT_MS = 900;
const SOURCE_VIDEO_CANONICAL_IMPORT_RETRY_MS = 10000;
const _SOURCE_VIDEO_NODE_TEMPLATE_ID = "node:source-video";
registerStaticInnerHTML(_SOURCE_VIDEO_NODE_TEMPLATE_ID, VIDEO_TOOLBAR_HTML + "\n        <div class=\"node-card media-card video-card\" style=\"width: 100%; height: 100%; padding: 0; background: var(--white-05); border: 1px solid var(--video-node-surface-border-color, var(--stroke-08)); border-radius: 18px; overflow: hidden; position: relative; display: flex; align-items: stretch; pointer-events: auto; cursor: var(--link-cursor);\">\n        <img class=\"source-video-poster-frame\" alt=\"\" draggable=\"false\">\n\n        <div class=\"video-center-indicator\">\n          <div class=\"indicator-inner\">\n          </div>\n        </div>\n\n        <div class=\"node-upload-hint source-upload-hint\">\n          <button type=\"button\" class=\"upload-btn source-upload-btn\">\n            <svg width=\"14\" height=\"14\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2.5\"><path d=\"M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4\"/><polyline points=\"17 8 12 3 7 8\"/><line x1=\"12\" y1=\"3\" x2=\"12\" y2=\"15\"/></svg>\n            <span class=\"source-upload-label\"></span>\n          </button>\n        </div>\n\n        <div class=\"video-controls\">\n          <button type=\"button\" class=\"video-play-btn\">\n            <svg width=\"16\" height=\"16\" viewBox=\"0 0 24 24\" fill=\"currentColor\"><polygon points=\"5 3 19 12 5 21 5 3\"/></svg>\n          </button>\n          <span class=\"video-time-current\">0:00</span>\n          <div class=\"media-progress-bar\">\n             <div class=\"media-progress-fill\">\n                <div class=\"media-progress-knob\"></div>\n             </div>\n          </div>\n          <span class=\"video-time-total\">0:00</span>\n          <button type=\"button\" class=\"video-mute-btn\">\n            <svg width=\"16\" height=\"16\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" class=\"icon-unmuted\" style=\"display:none;\"><polygon points=\"11 5 6 9 2 9 2 15 6 15 11 19 11 5\"></polygon><path d=\"M19.07 4.93a10 10 0 0 1 0 14.14M15.54 8.46a5 5 0 0 1 0 7.07\"></path></svg>\n            <svg width=\"16\" height=\"16\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" class=\"icon-muted\"><polygon points=\"11 5 6 9 2 9 2 15 6 15 11 19 11 5\"></polygon><line x1=\"23\" y1=\"1\" x2=\"1\" y2=\"23\"></line><line x1=\"15.54\" y1=\"8.46\" x2=\"19.07\" y2=\"12\"></line></svg>\n          </button>\n          <button type=\"button\" class=\"video-snap-btn\">\n            <svg width=\"18\" height=\"18\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\"><path d=\"M23 19a2 2 0 0 1-2 2H3a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2h4l2-3h6l2 3h4a2 2 0 0 1 2 2z\"></path><circle cx=\"12\" cy=\"13\" r=\"4\"></circle></svg>\n          </button>\n        </div>\n        <div class=\"node-port out-port\"></div>\n        <div class=\"node-resizer\"></div>\n      </div>");
export class SourceVideoNode {
  constructor(_0x452b10) {
    this._data = _0x452b10;
    this.el = document.createElement("div");
    this.id = _0x452b10.id;
    this.el.className = "v2-node-component source-video-node-component";
    this._currentSrc = null;
    this._rendererMediaSlotToken = null;
    this._objUrl = null;
    this._objUrlSource = "";
    this._playbackBlobFetchController = null;
    this._playbackSourcePromise = null;
    this._playbackSourcePromiseSource = "";
    this._playbackSourceToken = 0;
    this._pendingPlaybackSource = "";
    this._hasPendingPlaybackSource = false;
    this._playbackResumeGeneration = 0;
    this._pendingPlaybackResume = null;
    this._isMuted = resolveVideoMutedPreference(_0x452b10, {
      videoAudioDefaultEnabled: readVideoAudioDefaultEnabledFromStore(AppStoreDefault)
    });
    this._isManualControl = false;
    this._isHovered = false;
    this._hoverManualPause = false;
    this._isManualLoopPlayback = false;
    this._autoPlayToken = 0;
    this._seekToken = 0;
    this._isSeeking = false;
    this._progressDragSession = null;
    this._clickTimer = null;
    this._clip = null;
    this._metaFetchToken = 0;
    this._canonicalAssetImportRetryTimer = null;
    this._canonicalAssetImportSource = "";
    this._canonicalAssetImportPromise = null;
    this._canonicalAssetImportRetryGeneration = 0;
    this._canonicalAssetImportDisposed = false;
    this._canonicalAssetImportFailedAt = 0;
    this._thumbFetchToken = 0;
    this._activeCapturePreviewUrl = "";
    this._lastPosterSrc = "";
    this._rhResumeAbortController = null;
    this._rhResumeTaskId = "";
    this._rhResumePromise = null;
    this._asyncResumeAbortController = null;
    this._asyncResumeTaskId = "";
    this._asyncResumePromise = null;
    this._idleVideoThumbCancel = null;
    this._deferredVideoMetaCancel = null;
    this._isUploading = false;
    this._unsubscribeLocale = null;
    this._rendererMediaDeferred = shouldDeferRendererMediaOnMount(_0x452b10);
    this._rendererDetailsDeferred = shouldDeferRendererDetailsOnMount(_0x452b10);
    this._rendererRuntimePrebuiltOffscreen = shouldPrebuildRendererRuntimeOffscreen(_0x452b10);
    this._videoEventsBound = false;
    this._progressRaf = 0;
    this._toolbarEl = null;
    this._videoToolbarBound = false;
    this._videoToolbarCleanup = null;
    this._removeDeferredToolbarActivator = null;
    this._videoInteractionBound = false;
    this._removeDeferredInteractionActivator = null;
    this._rendererEagerVideoPreview = false;
    this._rendererPlaybackPinned = false;
    this._hoverPlaybackLifecycle = createHoverVideoPlaybackLifecycle({
      releaseMedia: () => this._releaseIdleHoverPlaybackMedia()
    });
  }
  _ensureVideoToolbarBound() {
    if (this._videoToolbarBound === true) {
      return;
    }
    const _toolbarEl = this._toolbarEl || this.el?.querySelector?.(".node-floating-toolbar") || null;
    if (!_toolbarEl) {
      return;
    }
    this._removeDeferredToolbarActivator?.();
    this._removeDeferredToolbarActivator = null;
    this._videoToolbarCleanup?.();
    this._videoToolbarCleanup = bindVideoToolbarEvents(_toolbarEl, this._data);
    this._toolbarEl = _toolbarEl;
    this._videoToolbarBound = true;
  }
  _armDeferredVideoToolbarBinding() {
    if (!this._toolbarEl || this._removeDeferredToolbarActivator) {
      return;
    }
    const _0xe56dff = _0x68250 => {
      _0x68250?.stopPropagation?.();
      this._ensureVideoToolbarBound();
    };
    const _0x4a994e = () => {
      this._ensureVideoToolbarBound();
    };
    this._toolbarEl.addEventListener?.("pointerdown", _0xe56dff, true);
    this._toolbarEl.addEventListener?.("focusin", _0x4a994e, true);
    this._removeDeferredToolbarActivator = () => {
      this._toolbarEl?.removeEventListener?.("pointerdown", _0xe56dff, true);
      this._toolbarEl?.removeEventListener?.("focusin", _0x4a994e, true);
    };
  }
  _ensureVideoInputElement() {
    if (this._input) {
      return this._input;
    }
    if (!this.el || typeof document?.createElement !== "function") {
      return null;
    }
    const element = document.createElement("input");
    element.type = "file";
    element.accept = "video/*";
    element.style.display = "none";
    this.el.appendChild(element);
    this._input = element;
    return element;
  }
  _armDeferredVideoInteractionBinding() {
    if (!this.el || this._removeDeferredInteractionActivator || this._videoInteractionBound) {
      return;
    }
    const _card = this._card;
    const _0x3bfb2b = () => {
      this._bindVideoInteractionHandlers();
    };
    const _0x2ba1e4 = () => {
      if (!shouldActivateSourceVideoHoverPlayback(AppStoreDefault, this.id)) {
        return;
      }
      this.hydrateDeferredMedia();
      this._activateHoverPlayback();
    };
    this.el.addEventListener?.("pointerdown", _0x3bfb2b, true);
    this.el.addEventListener?.("focusin", _0x3bfb2b, true);
    _card?.addEventListener?.("mouseenter", _0x2ba1e4, true);
    this._removeDeferredInteractionActivator = () => {
      this.el?.removeEventListener?.("pointerdown", _0x3bfb2b, true);
      this.el?.removeEventListener?.("focusin", _0x3bfb2b, true);
      _card?.removeEventListener?.("mouseenter", _0x2ba1e4, true);
    };
  }
  _bindVideoInteractionHandlers() {
    if (this._videoInteractionBound === true) {
      return;
    }
    if (!this.el || typeof this._card?.addEventListener !== "function") {
      return;
    }
    this._videoInteractionBound = true;
    this._removeDeferredInteractionActivator?.();
    this._removeDeferredInteractionActivator = null;
    this._card.addEventListener("dblclick", event_543d13 => {
      event_543d13.stopPropagation();
      if (this._clickTimer) {
        clearTimeout(this._clickTimer);
        this._clickTimer = null;
      }
      const _currentSrc = this._currentSrc || this._resolveVideoSrc(this._data) || this._video?.dataset?.desktopMediaSourceUrl || (this._video ? getVideoCurrentSource(this._video) : "");
      if (_currentSrc) {
        this._openFullscreenFromCurrentVideo();
      }
    });
    this._card.addEventListener("click", event_3352f4 => {
      if (event_3352f4.detail && event_3352f4.detail > 1) {
        return;
      }
      if (event_3352f4.target.closest(".video-controls") || event_3352f4.target.closest(".video-mute-btn") || event_3352f4.target.closest(".node-upload-hint") || event_3352f4.target.closest(".node-floating-toolbar")) {
        return;
      }
      event_3352f4.stopPropagation();
      if (this._clickTimer) {
        clearTimeout(this._clickTimer);
      }
      this._clickTimer = setTimeout(() => {
        this._clickTimer = null;
        if (!this._currentSrc) {
          return;
        }
        this._toggleManualPlayback({
          forcePlay: this._shouldKeepHoverPlaybackOnManualClick()
        });
      }, 180);
    });
    const _0x3cf651 = this._ensureVideoInputElement();
    this._uploadBtn?.addEventListener?.("click", event_3df14c => {
      event_3df14c.stopPropagation();
      _0x3cf651?.click?.();
    });
    if (this._resizer) {
      this._resizer.addEventListener("pointerdown", _0x380b9b => {
        const _0x3c32d7 = AppStoreDefault.getStateRaw().ui?.imageVideoNodeResizeEnabled === true;
        const _0x5d6f4d = document.getElementById("v2-wrap")?.classList.contains("v2-media-node-resize-enabled");
        if (!_0x3c32d7 || !_0x5d6f4d) {
          return;
        }
        startNodeResizePreview({
          event: _0x380b9b,
          nodeId: this.id,
          getNode: () => AppStoreDefault.getStateRaw().nodes?.[this.id] || this._data,
          getViewport: () => AppStoreDefault.getStateRaw().viewport,
          resolveSize: ({
            startWidth: _0x5e3a18,
            startHeight: _0x56a967,
            dx: _0x178169,
            dy: _0xebd7b6
          }) => {
            const _0x58d924 = _0x5e3a18 / _0x56a967;
            const _0x48ad39 = Math.max(_0x178169 / _0x5e3a18, _0xebd7b6 / _0x56a967);
            const _0x250ed9 = Math.max(SOURCE_VIDEO_MIN_SIZE / _0x5e3a18, SOURCE_VIDEO_MIN_SIZE / _0x56a967);
            const _0x40bd9f = Math.max(_0x250ed9, 1 + _0x48ad39);
            const _0x5319ca = Math.max(SOURCE_VIDEO_MIN_SIZE, Math.round(_0x5e3a18 * _0x40bd9f));
            const _0x3e74a7 = Math.max(SOURCE_VIDEO_MIN_SIZE, Math.round(_0x5319ca / _0x58d924));
            return {
              width: _0x5319ca,
              height: _0x3e74a7
            };
          },
          buildFinalPatch: ({
            startNode: _0x5cccef
          }) => _0x5cccef?.needsAutoResize ? {
            needsAutoResize: false
          } : {},
          applyPatch: _0x129abf => AppStoreDefault.updateNodeData(this.id, _0x129abf),
          commit: commit
        });
      });
    }
    _0x3cf651?.addEventListener?.("change", async _0x463ca0 => {
      const _0x3af202 = _0x463ca0.target.files[0];
      if (!_0x3af202) {
        return;
      }
      await this._handleUploadInputFile(_0x3af202);
    });
    this._muteBtn?.addEventListener?.("click", event_551b7a => {
      event_551b7a.stopPropagation();
      if (VideoKeyingControllerDefault.isActiveFor(this._data?.id)) {
        return;
      }
      this._setMuted(!this._isMuted, {
        persist: true
      });
    });
    this._playBtn?.addEventListener?.("click", event_104877 => {
      event_104877.stopPropagation();
      if (VideoKeyingControllerDefault.isActiveFor(this._data?.id)) {
        return;
      }
      if (!this._currentSrc) {
        return;
      }
      this._toggleManualPlayback({
        loop: event_104877.shiftKey === true,
        forcePlay: this._shouldKeepHoverPlaybackOnManualClick()
      });
    });
    if (this._bar) {
      let _0x51b784 = 0;
      this._updateDragVisual = _0x1b2aba => {
        if (this._fill) {
          this._fill.style.width = _0x1b2aba * 100 + "%";
        }
        if (!this._timeCurrent) {
          return;
        }
        const _0x3e3ca9 = this._getBaseDuration();
        const _0x4d0339 = this._getClipRange(_0x3e3ca9);
        const _0x349b58 = _0x4d0339.active ? Math.max(0, _0x4d0339.end - _0x4d0339.start) : _0x3e3ca9;
        if (_0x349b58 && Number.isFinite(_0x349b58)) {
          this._timeCurrent.textContent = this._fmt(_0x1b2aba * _0x349b58);
        }
      };
      const _0x2b6503 = event_4a086 => {
        const _bar = this._bar;
        if (!_bar) {
          return 0;
        }
        const boundingClientRect = _bar.getBoundingClientRect();
        const width = boundingClientRect.width || 0;
        if (!width) {
          return 0;
        }
        const _0x238147 = event_4a086.clientX - boundingClientRect.left;
        if (!Number.isFinite(_0x238147)) {
          return 0;
        }
        return Math.max(0, Math.min(1, _0x238147 / width));
      };
      const _0x554d1e = _0xdd5217 => {
        if (!Number.isFinite(_0xdd5217)) {
          return;
        }
        const _0x2919e9 = this._getBaseDuration();
        if (!_0x2919e9 || !Number.isFinite(_0x2919e9)) {
          return;
        }
        const _0x3f6a9b = this._getClipRange(_0x2919e9);
        const _0xcea825 = _0x3f6a9b.active ? Math.max(0, _0x3f6a9b.end - _0x3f6a9b.start) : _0x2919e9;
        if (!_0xcea825 || !Number.isFinite(_0xcea825)) {
          return;
        }
        const _0x382d6d = Math.max(0, Math.min(_0x2919e9, (_0x3f6a9b.active ? _0x3f6a9b.start : 0) + _0xdd5217 * _0xcea825));
        if (!Number.isFinite(_0x382d6d)) {
          return;
        }
        const element_52cc38 = this._ensureVideoElement();
        if (!element_52cc38) {
          return;
        }
        this._isSeeking = true;
        const _0x1acbd4 = ++this._seekToken;
        element_52cc38.currentTime = _0x382d6d;
        const _0x31a84a = () => {
          if (_0x1acbd4 !== this._seekToken) {
            return;
          }
          this._isSeeking = false;
          const _0x366905 = this._getBaseDuration();
          const _0x385ea3 = this._getClipRange(_0x366905);
          const _0x50600e = _0x385ea3.active ? Math.max(0, _0x385ea3.end - _0x385ea3.start) : _0x366905;
          const currentTime = element_52cc38.currentTime || 0;
          if (_0x50600e && Number.isFinite(_0x50600e)) {
            const _0x39392a = _0x385ea3.active ? Math.max(0, Math.min(_0x50600e, currentTime - _0x385ea3.start)) : currentTime;
            this._fill.style.width = _0x39392a / _0x50600e * 100 + "%";
            this._timeCurrent.textContent = this._fmt(_0x39392a);
            this._timeTotal.textContent = this._fmt(_0x50600e);
          }
        };
        element_52cc38.addEventListener("seeked", _0x31a84a, {
          once: true
        });
        window.setTimeout(_0x31a84a, 300);
      };
      const _0x3b6b3e = event_8032a9 => {
        event_8032a9.stopPropagation();
        event_8032a9.preventDefault();
        _0x51b784 = _0x2b6503(event_8032a9);
        this._updateDragVisual(_0x51b784);
      };
      const _0x3b8557 = ({
        commitSeek: _0x1f6ff5
      }) => {
        this._bar.dataset.dragging = "false";
        this._progressDragSession = null;
        if (_0x1f6ff5) {
          _0x554d1e(_0x51b784);
        }
        this._isSeeking = false;
        if (!_0x1f6ff5) {
          this._syncVideoProgressUi();
        }
        this._syncRendererPlaybackPin();
      };
      this._bar.addEventListener?.("pointerdown", event_3d814c => {
        event_3d814c.stopPropagation();
        event_3d814c.preventDefault();
        if (event_3d814c.button !== 0 || event_3d814c.isPrimary === false) {
          return;
        }
        this._progressDragSession?.cancel?.();
        if (VideoKeyingControllerDefault.isActiveFor(this._data?.id)) {
          return;
        }
        if (!this._currentSrc) {
          return;
        }
        this._isManualControl = true;
        this._setManualLoopPlayback(false);
        this._syncPlaybackChromeVisibility();
        this._autoPlayToken++;
        this._hoverManualPause = true;
        this._ensureVideoElement()?.pause?.();
        this._isSeeking = true;
        this._syncRendererPlaybackPin();
        this._bar.dataset.dragging = "true";
        _0x51b784 = _0x2b6503(event_3d814c);
        this._updateDragVisual(_0x51b784);
        _0x554d1e(_0x51b784);
        this._progressDragSession = startMediaProgressDragSession({
          target: window,
          pointerId: event_3d814c.pointerId,
          onMove: _0x3b6b3e,
          onEnd: () => _0x3b8557({
            commitSeek: true
          }),
          onCancel: () => _0x3b8557({
            commitSeek: false
          })
        });
      });
    }
    this._snapBtn?.addEventListener?.("click", event_16f36c => {
      event_16f36c.stopPropagation();
      if (VideoKeyingControllerDefault.isActiveFor(this._data?.id)) {
        return;
      }
      this._captureFrame();
    });
    this._card.addEventListener("mouseenter", () => this._activateHoverPlayback());
    this._card.addEventListener("mouseleave", () => {
      const videoClip = AppStoreDefault.getStateRaw().videoClip;
      if (videoClip && videoClip.active && videoClip.nodeId === this._data?.id) {
        return;
      }
      this._deactivateHoverPlayback();
    });
    this._controls?.addEventListener?.("pointerdown", event_178799 => event_178799.stopPropagation());
    this._muteBtn?.addEventListener?.("pointerdown", event_3f4c6d => event_3f4c6d.stopPropagation());
  }
  _activateHoverPlayback() {
    if (!shouldActivateSourceVideoHoverPlayback(AppStoreDefault, this.id)) {
      return false;
    }
    const videoClip = AppStoreDefault.getStateRaw().videoClip;
    if (videoClip && videoClip.active && videoClip.nodeId === this._data?.id) {
      return false;
    }
    this._hoverPlaybackLifecycle?.activate?.();
    if (!this._currentSrc || this._rendererMediaDeferred === true) {
      return false;
    }
    const _0x463eb4 = this._ensureVideoElement();
    if (!_0x463eb4) {
      return false;
    }
    this._isHovered = true;
    this._syncPlaybackChromeVisibility();
    this._syncRendererPlaybackPin();
    if (VideoKeyingControllerDefault.isActiveFor(this._data?.id)) {
      _0x463eb4.pause();
      return false;
    }
    if (isExternallyOwnedVideoPlayback(_0x463eb4) || shouldKeepManualPlaybackPresentationActive(this, _0x463eb4)) {
      return true;
    }
    if (this._hoverManualPause || this._isManualLoopPlayback) {
      return false;
    }
    const _0x463d76 = this._getBaseDuration();
    const _0x3e766d = this._getClipRange(_0x463d76);
    _0x463eb4.loop = !_0x3e766d.active;
    if (_0x3e766d.active) {
      const currentTime = _0x463eb4.currentTime || 0;
      if (currentTime < _0x3e766d.start || currentTime > _0x3e766d.end) {
        _0x463eb4.currentTime = _0x3e766d.start;
      }
    }
    const _0x21bdd4 = ++this._autoPlayToken;
    logVideoPlaybackEvent(_0x463eb4, "hover-enter", {
      label: this._getPlaybackLabel("hover")
    });
    this._playVideoWithRecovery("hover", () => this._autoPlayToken === _0x21bdd4 && this._isHovered === true && !this._hoverManualPause);
    return true;
  }
  _ensureVideoElement() {
    if (this._video) {
      return this._video;
    }
    if (!this._card) {
      return null;
    }
    const element = document.createElement("video");
    element.className = "video-player";
    element.setAttribute("playsinline", "");
    element.preload = "none";
    element.muted = this._isMuted;
    Object.assign(element.style, {
      width: "100%",
      height: "100%",
      display: "block",
      opacity: "0",
      visibility: "hidden",
      objectFit: "cover",
      borderRadius: "0",
      margin: "0",
      pointerEvents: "none"
    });
    if (this._posterFrame?.parentNode === this._card) {
      this._card.insertBefore(element, this._posterFrame);
    } else if (typeof this._card.prepend === "function") {
      this._card.prepend(element);
    } else {
      this._card.appendChild(element);
    }
    this._video = element;
    this._bindVideoElementEvents();
    return element;
  }
  _syncPlaybackChromeVisibility({
    forceHidden = false
  } = {}) {
    return syncSourceVideoPlaybackChromeVisibility(this, {
      forceHidden: forceHidden
    });
  }
  _deactivateHoverPlayback() {
    return deactivateSourceVideoHoverPlayback(this);
  }
  _releaseIdleHoverPlaybackMedia() {
    return releaseIdleSourceVideoHoverPlaybackMedia(this);
  }
  _syncLoadedVideoMetadata(_0x271c4d = this._video) {
    if (!_0x271c4d || _0x271c4d !== this._video) {
      return false;
    }
    const _0x377cd4 = AppStoreDefault.getState().nodes?.[this.id];
    if (!_0x377cd4) {
      return false;
    }
    const _0x184df5 = String(this._resolveVideoSrc(_0x377cd4) || "").trim();
    const _0x4da11a = String(this._currentSrc || "").trim();
    if (_0x184df5 && _0x4da11a && _0x184df5 !== _0x4da11a) {
      return false;
    }
    const _0x4d94c6 = _0x4da11a || _0x184df5;
    if (_0x4d94c6 && !isMediaElementPlaybackSource(_0x271c4d, _0x4d94c6)) {
      return false;
    }
    this._syncVideoDurationUi();
    this._syncVideoProgressUi();
    const _0xe0cd88 = Number(_0x271c4d.duration || 0);
    const _0x1ac290 = Number(_0x271c4d.videoWidth || 0);
    const _0x349cbf = Number(_0x271c4d.videoHeight || 0);
    const _0x2dc5e6 = {};
    if (Number.isFinite(_0xe0cd88) && _0xe0cd88 > 0 && Number(_0x377cd4.videoDuration || 0) !== _0xe0cd88) {
      _0x2dc5e6.videoDuration = _0xe0cd88;
    }
    if (_0x1ac290 > 0 && Number(_0x377cd4.videoWidth || 0) !== _0x1ac290) {
      _0x2dc5e6.videoWidth = _0x1ac290;
    }
    if (_0x349cbf > 0 && Number(_0x377cd4.videoHeight || 0) !== _0x349cbf) {
      _0x2dc5e6.videoHeight = _0x349cbf;
    }
    if (_0x377cd4.fixedSize !== true && _0x377cd4.needsAutoResize === true && _0x1ac290 > 0 && _0x349cbf > 0) {
      const autoMediaSizeByShortSide = getAutoMediaSizeByShortSide(_0x1ac290, _0x349cbf);
      _0x2dc5e6.width = autoMediaSizeByShortSide.width;
      _0x2dc5e6.height = autoMediaSizeByShortSide.height;
      _0x2dc5e6.needsAutoResize = false;
    }
    if (Object.keys(_0x2dc5e6).length > 0) {
      AppStoreDefault.updateNodeData(this.id, _0x2dc5e6);
      this._data = {
        ..._0x377cd4,
        ..._0x2dc5e6
      };
    }
    return true;
  }
  _bindVideoElementEvents() {
    if (!this._video || this._videoEventsBound === true) {
      return;
    }
    this._videoEventsBound = true;
    this._video.addEventListener("play", () => {
      this._syncRendererPlaybackPin();
      this._syncPosterFrameVisibility();
      this._updatePlayIcon(false);
      this._syncPlaybackChromeVisibility();
      this._hideCenterIndicator();
      this._startProgressLoop();
    });
    this._video.addEventListener("pause", () => {
      this._cancelProgressLoop();
      this._syncVideoProgressUi();
      this._syncPosterFrameVisibility();
      this._updatePlayIcon(true);
      this._syncPlaybackChromeVisibility();
      this._syncRendererPlaybackPin();
      this._applyPendingPlaybackSourceAtBoundary();
    });
    this._video.addEventListener("ended", () => {
      this._applyPendingPlaybackSourceAtBoundary();
    });
    const _0x19df3a = () => {
      const _rendererMediaSlotToken = this._rendererMediaSlotToken;
      this._armFirstVideoFramePresentation(this._currentSrc, _rendererMediaSlotToken);
    };
    for (const _0x1d7516 of ["loadeddata", "playing", "timeupdate", "seeked"]) {
      this._video.addEventListener(_0x1d7516, () => {
        _0x19df3a();
        this._syncPosterFrameVisibility();
        this._releaseFastPreviewForPlaybackIfReady();
        this._syncRendererPlaybackPin();
      });
    }
    this._video.addEventListener("timeupdate", () => this._syncVideoProgressUi());
    const _video = this._video;
    _video.addEventListener("loadedmetadata", () => {
      this._applyPendingPlaybackResume(_video);
      this._syncLoadedVideoMetadata(_video);
    });
    _video.addEventListener("canplay", () => {
      this._applyPendingPlaybackResume(_video);
    });
  }
  mount() {
    const el = this.el;
    setStaticInnerHTML(el, _SOURCE_VIDEO_NODE_TEMPLATE_ID);
    this._card = el.querySelector(".node-card");
    this._video = null;
    this._posterFrame = el.querySelector(".source-video-poster-frame");
    if (this._posterFrame) {
      this._posterFrame.decoding = "async";
      this._posterFrame.loading = "lazy";
      if ("fetchPriority" in this._posterFrame) {
        this._posterFrame.fetchPriority = "auto";
      }
    }
    if (!this._rendererRuntimePrebuiltOffscreen) {
      this._applyVideoPoster(this._data);
    }
    this._attachPlaybackRecovery();
    this._hint = el.querySelector(".node-upload-hint");
    this._uploadBtn = el.querySelector(".upload-btn");
    this._controls = el.querySelector(".video-controls");
    this._playBtn = el.querySelector(".video-play-btn");
    this._muteBtn = el.querySelector(".video-mute-btn");
    this._iconUnmuted = el.querySelector(".icon-unmuted");
    this._iconMuted = el.querySelector(".icon-muted");
    this._syncMutedStateFromData(this._data);
    this._fill = el.querySelector(".media-progress-fill");
    this._bar = el.querySelector(".media-progress-bar");
    this._timeCurrent = el.querySelector(".video-time-current");
    this._timeTotal = el.querySelector(".video-time-total");
    this._snapBtn = el.querySelector(".video-snap-btn");
    this._centerIndicator = el.querySelector(".video-center-indicator");
    this._indicatorInner = el.querySelector(".indicator-inner");
    this._centerIndicatorTimer = null;
    this._resizer = el.querySelector(".node-resizer");
    this._syncPlaybackChromeVisibility({
      forceHidden: true
    });
    this._syncLocaleTexts();
    if (this._rendererDetailsDeferred !== true) {
      this._unsubscribeLocale = onLocaleChange(() => this._syncLocaleTexts());
    }
    if (this._data?.isGenerating && !this._resolveVideoSrc(this._data)) {
      startLoading(this._card, {
        variant: "full"
      });
      if (this._hint) {
        this._hint.style.display = "none";
      }
      if (this._uploadBtn) {
        this._uploadBtn.disabled = true;
      }
    }
    if (this._rendererMediaDeferred === true || this._rendererDetailsDeferred === true) {
      this._armDeferredVideoInteractionBinding();
    } else {
      this._bindVideoInteractionHandlers();
    }
    const _0x5d7d0c = this._rendererMediaDeferred === true ? this._data : this._promotePendingProxyAtMediaSegmentBoundary(this._data);
    const _0x20e491 = this._resolveVideoSrc(_0x5d7d0c);
    if (this._rendererMediaDeferred === true) {
      this._currentSrc = _0x20e491 || "";
      this._syncPosterFrameVisibility({
        force: !!this._lastPosterSrc
      });
    } else {
      this._requestVisibleProxyMigration();
      if (_0x20e491) {
        this._loadVideo(_0x20e491);
      } else {
        this._loadVideo("");
      }
    }
    if (this._rendererDetailsDeferred !== true) {
      this._clearResolvedVideoTimer(this._data, _0x20e491);
    }
    if (this._rendererMediaDeferred !== true && this._rendererDetailsDeferred !== true) {
      this._maybeFetchVideoMeta(this._data);
    }
    if (this._rendererDetailsDeferred !== true) {
      this._syncRunningHubVideoTaskState(this._data);
      this._maybeResumeRunningHubTask();
      this._maybeResumeAsyncTask();
    }
    this._syncGenerationFailureUi(AppStoreDefault.getStateRaw().nodes?.[this.id] || this._data);
    this._toolbarEl = el.querySelector(".node-floating-toolbar");
    if (this._rendererMediaDeferred === true || this._rendererDetailsDeferred === true) {
      this._armDeferredVideoToolbarBinding();
    } else {
      this._ensureVideoToolbarBound();
    }
    return el;
  }
  _syncGenerationFailureUi(_0x30a576 = this._data) {
    const sourceVideoGenerationFailureMessage = resolveSourceVideoGenerationFailureMessage(_0x30a576);
    if (!sourceVideoGenerationFailureMessage) {
      this._generationErrorOverlay?.remove?.();
      this._generationErrorOverlay = null;
      this._generationErrorMessage = "";
      return false;
    }
    if (!this._card || typeof this._card.appendChild !== "function" || typeof globalThis.document?.createElement !== "function") {
      return false;
    }
    stopLoading(this._card);
    let _0x2e7fb5 = false;
    if (!this._generationErrorOverlay) {
      this._generationErrorOverlay = document.createElement("div");
      this._generationErrorOverlay.className = "dreamina-status-overlay source-video-generation-error-overlay";
      this._card?.appendChild?.(this._generationErrorOverlay);
      _0x2e7fb5 = true;
    }
    if (_0x2e7fb5 || this._generationErrorMessage !== sourceVideoGenerationFailureMessage) {
      this._generationErrorOverlay.innerHTML = "";
      this._generationErrorOverlay.appendChild(createVideoGenerationErrorCard(sourceVideoGenerationFailureMessage));
      this._generationErrorMessage = sourceVideoGenerationFailureMessage;
    }
    this._setPosterFrameVisible(false);
    if (this._hint) {
      this._hint.style.display = "none";
    }
    this._syncPlaybackChromeVisibility({
      forceHidden: true
    });
    if (this._uploadBtn) {
      this._uploadBtn.disabled = false;
    }
    return true;
  }
  hydrateDeferredDetails() {
    if (this._rendererDetailsDeferred !== true) {
      return false;
    }
    this._rendererDetailsDeferred = false;
    this._syncLocaleTexts();
    if (!this._unsubscribeLocale) {
      this._unsubscribeLocale = onLocaleChange(() => this._syncLocaleTexts());
    }
    this._bindVideoInteractionHandlers();
    this._ensureVideoToolbarBound();
    const _data = AppStoreDefault.getStateRaw().nodes?.[this.id] || this._data;
    this._data = _data;
    const _0x2934be = this._resolveVideoSrc(_data);
    this._clearResolvedVideoTimer(_data, _0x2934be);
    this._maybeFetchVideoMeta(_data);
    this._syncRunningHubVideoTaskState(_data);
    this._maybeResumeRunningHubTask();
    this._maybeResumeAsyncTask();
    return true;
  }
  _waitForUploadPaint() {
    return waitForNextPaint();
  }
  _syncLocaleTexts() {
    if (this._muteBtn) {
      const _0x52e100 = sourceVideoText("controls.toggleMute");
      this._muteBtn.dataset.tooltip = _0x52e100;
      this._muteBtn.setAttribute?.("aria-label", _0x52e100);
    }
    if (this._snapBtn) {
      const _0x5baf9a = sourceVideoText("controls.captureFrame");
      this._snapBtn.dataset.tooltip = _0x5baf9a;
      this._snapBtn.setAttribute?.("aria-label", _0x5baf9a);
    }
    this._updatePlayIcon(this._video?.paused !== false);
    if (this._uploadBtn && !this._isUploading) {
      const _0x239903 = this._uploadBtn.querySelector?.(".source-upload-label");
      if (_0x239903) {
        _0x239903.textContent = sourceVideoText("upload.button");
      } else {
        this._uploadBtn.textContent = sourceVideoText("upload.button");
      }
    }
  }
  _syncMuteButtonIcon() {
    if (!this._iconMuted || !this._iconUnmuted) {
      return;
    }
    this._iconMuted.style.display = this._isMuted ? "block" : "none";
    this._iconUnmuted.style.display = this._isMuted ? "none" : "block";
  }
  _applyMutedState() {
    if (this._video) {
      this._video.muted = !!this._isMuted;
    }
    this._syncMuteButtonIcon();
  }
  _syncMutedStateFromData(_0x190fbb = this._data) {
    this._isMuted = resolveVideoMutedPreference(_0x190fbb, {
      videoAudioDefaultEnabled: readVideoAudioDefaultEnabledFromStore(AppStoreDefault)
    });
    this._applyMutedState();
  }
  _setMuted(_0x4fd641, {
    persist = false
  } = {}) {
    this._isMuted = !!_0x4fd641;
    this._applyMutedState();
    if (!persist) {
      return;
    }
    const _data = AppStoreDefault.getState().nodes?.[this.id] || this._data || {};
    const videoMutedPatch = buildVideoMutedPatch(_data, this._isMuted);
    if (!videoMutedPatch) {
      return;
    }
    AppStoreDefault.updateNodeData(this.id, videoMutedPatch);
    this._data = {
      ..._data,
      ...videoMutedPatch
    };
  }
  _readUploadVideoNaturalSize(_0x52168e) {
    return readVideoFileNaturalSize(_0x52168e);
  }
  _uploadSourceVideoFile(_0x2dd1f9, _0x35aa7d) {
    return uploadFile(_0x2dd1f9, _0x35aa7d);
  }
  async _handleUploadInputFile(_0x904db) {
    if (Number(_0x904db?.size || 0) > CANVAS_VIDEO_IMPORT_MAX_BYTES) {
      window.showToast?.(t("fileService.errors.videoTooLarge", {
        file: _0x904db?.name || t("fileService.defaultNames.video"),
        maxMB: CANVAS_VIDEO_IMPORT_MAX_MB
      }), "error");
      if (this._input) {
        this._input.value = "";
      }
      return false;
    }
    this._isUploading = true;
    startLoading(this._card, {
      variant: "static"
    });
    const _0x276b10 = this._ensureVideoElement();
    if (_0x276b10) {
      _0x276b10.style.display = "none";
    }
    this._syncPlaybackChromeVisibility({
      forceHidden: true
    });
    const _0x475ea9 = Array.from(this._uploadBtn.childNodes).map(_0x1e2b3a => _0x1e2b3a.cloneNode(true));
    this._uploadBtn.textContent = sourceVideoText("upload.uploading");
    this._uploadBtn.style.pointerEvents = "none";
    const _currentSrc = this._currentSrc;
    const videoCapturePreviewUrl = createVideoCapturePreviewUrl(_0x904db);
    if (videoCapturePreviewUrl) {
      this._data = {
        ...this._data,
        capturePreviewUrl: videoCapturePreviewUrl
      };
      this._loadVideo(videoCapturePreviewUrl);
    }
    try {
      const currentProjectId = window.currentProjectId || "default_v2_project";
      await this._waitForUploadPaint();
      const _0x412690 = Promise.resolve().then(() => this._readUploadVideoNaturalSize(_0x904db)).catch(() => null);
      _0x412690.then(_0x43d657 => {
        const sourceVideoUploadSizePatch = buildSourceVideoUploadSizePatch(_0x43d657);
        if (sourceVideoUploadSizePatch.needsAutoResize !== false) {
          return;
        }
        const _0x1bbc6c = AppStoreDefault.getState().nodes?.[this.id];
        if (!_0x1bbc6c) {
          return;
        }
        AppStoreDefault.updateNodeData(this.id, sourceVideoUploadSizePatch);
        this._data = {
          ..._0x1bbc6c,
          ...sourceVideoUploadSizePatch
        };
      });
      const response_199572 = await this._uploadSourceVideoFile(_0x904db, currentProjectId);
      const _0x7fe1b2 = await _0x412690;
      const _0x26482a = _0x904db.name.replace(/\.[^/.]+$/, "");
      const url = response_199572.url;
      const resultLocalPath = pickResultLocalPath(response_199572) || urlToLocalPath(url);
      const _0xefc2a6 = String(response_199572.videoProxyStatus || "").trim();
      const _0x428a0f = _0xefc2a6 === "processing" && !!videoCapturePreviewUrl;
      const _0x5af9fa = _0xefc2a6 === "processing" ? "" : String(response_199572.displayUrl || "").trim() || String(response_199572.displayLocalPath ? "/" + response_199572.displayLocalPath : "").trim() || url;
      const sourceVideoUploadSizePatch = buildSourceVideoUploadSizePatch({
        width: response_199572.videoWidth || response_199572.width,
        height: response_199572.videoHeight || response_199572.height
      }, _0x7fe1b2);
      AppStoreDefault.updateNodeData(this.id, {
        name: _0x26482a,
        src: _0x5af9fa,
        localPath: resultLocalPath,
        assetId: response_199572.assetId || "",
        assetRevision: Number(response_199572.assetRevision || 0) || 0,
        assetUpdatedAt: response_199572.assetUpdatedAt || response_199572.updatedAt || "",
        originalLocalPath: response_199572.originalLocalPath || response_199572.localPath || "",
        displayLocalPath: response_199572.displayLocalPath || "",
        posterLocalPath: response_199572.posterLocalPath || "",
        thumbLocalPath: response_199572.posterLocalPath || response_199572.thumbLocalPath || "",
        thumbUrl: response_199572.posterUrl || response_199572.thumbUrl || "",
        derivativeStatus: response_199572.derivativeStatus || response_199572.status || "",
        mediaTaskId: response_199572.mediaTaskId || "",
        mediaTaskKind: response_199572.mediaTaskKind || "",
        mediaTaskStatus: response_199572.mediaTaskStatus || "",
        mediaTaskProgress: Number(response_199572.mediaTaskProgress || 0) || 0,
        mediaTaskError: response_199572.mediaTaskError || "",
        videoProxyStatus: _0xefc2a6,
        videoProxyVersion: response_199572.videoProxyVersion || "",
        videoCodec: response_199572.videoCodec || "",
        videoDuration: Number(response_199572.videoDuration || _0x7fe1b2?.duration || 0) || 0,
        videoFps: Number(response_199572.videoFps || 0) || 0,
        fileSize: Number(response_199572.size || _0x904db?.size || 0) || 0,
        fileName: response_199572.filename || _0x904db.name,
        stagedUploadId: response_199572.stagedUploadId || "",
        canonicalImportPending: response_199572.canonicalImportPending === true,
        canonicalImportStatus: response_199572.canonicalImportStatus || "",
        canonicalImportError: response_199572.canonicalImportError || "",
        capturePreviewUrl: _0x428a0f ? videoCapturePreviewUrl : "",
        ...sourceVideoUploadSizePatch
      });
    } catch (error_149a99) {
      console.error("视频上传失败:", error_149a99);
      window.showToast(sourceVideoText("upload.failedRetry"));
      stopLoading(this._card);
      if (videoCapturePreviewUrl && this._currentSrc === videoCapturePreviewUrl) {
        this._releaseActiveCapturePreviewUrl();
        if (_currentSrc) {
          this._loadVideo(_currentSrc);
        } else {
          this._currentSrc = "";
          this._loadVideo("");
        }
      }
      if (this._currentSrc) {
        const _0x2a2309 = this._ensureVideoElement();
        if (_0x2a2309) {
          _0x2a2309.style.display = "block";
        }
        this._syncPlaybackChromeVisibility();
      }
    } finally {
      this._isUploading = false;
      this._uploadBtn.replaceChildren(..._0x475ea9.map(_0x47ea48 => _0x47ea48.cloneNode(true)));
      this._syncLocaleTexts();
      this._uploadBtn.style.pointerEvents = "auto";
      if (this._input) {
        this._input.value = "";
      }
    }
  }
  _applyVideoPoster(_0x4745c8 = this._data, _0x3d40e1 = {}) {
    const sourceVideoPosterSrc = resolveSourceVideoPosterSrc(_0x4745c8);
    const _0x4a9c02 = !!sourceVideoPosterSrc && (_0x3d40e1?.restoreNativePoster === true || !hasPresentedVideoFrame(this._video, this._currentSrc));
    if (sourceVideoPosterSrc) {
      if (this._video && _0x4a9c02 && this._video.poster !== sourceVideoPosterSrc) {
        this._video.poster = sourceVideoPosterSrc;
      }
      this._lastPosterSrc = sourceVideoPosterSrc;
      this._applyPosterFrameSource(sourceVideoPosterSrc);
    } else if (this._video?.poster) {
      this._video.removeAttribute?.("poster");
      if (this._posterFrame) {
        this._posterFrame.removeAttribute?.("src");
      }
      this._lastPosterSrc = "";
    } else {
      if (this._posterFrame) {
        this._posterFrame.removeAttribute?.("src");
      }
      this._lastPosterSrc = "";
    }
    if (_0x4a9c02) {
      this._syncPosterFrameVisibility({
        force: true
      });
    } else {
      this._syncPosterFrameVisibility();
    }
    return sourceVideoPosterSrc;
  }
  _getPosterFrameSrc() {
    if (!this._posterFrame) {
      return "";
    }
    return String(this._posterFrame.getAttribute?.("src") || this._posterFrame.src || "").trim();
  }
  _setPosterFrameSrc(_0x1c204b) {
    if (!this._posterFrame) {
      return;
    }
    if (typeof this._posterFrame.setAttribute === "function") {
      this._posterFrame.setAttribute("src", _0x1c204b);
    } else {
      this._posterFrame.src = _0x1c204b;
    }
  }
  _applyPosterFrameSource(_0x53c108) {
    if (!this._posterFrame || !_0x53c108) {
      return;
    }
    const _0x512f02 = this._getPosterFrameSrc();
    if (_0x512f02 === _0x53c108) {
      return;
    }
    const _0x3c8a4b = ({
      requireConnected = false
    } = {}) => {
      if (!this._posterFrame || requireConnected && this._posterFrame.isConnected === false || this._lastPosterSrc !== _0x53c108) {
        return;
      }
      this._setPosterFrameSrc(_0x53c108);
      this._syncPosterFrameVisibility();
    };
    if (!_0x512f02 || _0x53c108.startsWith("data:") || typeof Image !== "function") {
      _0x3c8a4b();
      return;
    }
    if (isCanvasImagePreloadRecentlyResolved(_0x53c108)) {
      _0x3c8a4b();
      return;
    }
    const _0x59357b = (this._posterFramePreloadToken || 0) + 1;
    this._posterFramePreloadToken = _0x59357b;
    preloadCanvasImage(_0x53c108, {
      priority: SOURCE_VIDEO_POSTER_PRELOAD_PRIORITY,
      fetchPriority: "auto",
      deferWhenPaused: true
    }).then(() => {
      if (this._posterFramePreloadToken === _0x59357b) {
        _0x3c8a4b({
          requireConnected: true
        });
      }
    }, () => {});
  }
  _setPosterFrameVisible(_0x562f8b) {
    if (!this._posterFrame) {
      return;
    }
    this._posterFrame.classList?.toggle("is-visible", !!_0x562f8b);
  }
  _shouldPinRendererForPlayback() {
    return !!this._isHovered || !!this._isManualControl || !!this._isManualLoopPlayback || !!this._isSeeking || this._video?.paused === false;
  }
  _setRendererPlaybackPin(_0x3284ab) {
    const _0x2ec29b = _0x3284ab === true;
    if (this._rendererPlaybackPinned === _0x2ec29b) {
      return;
    }
    this._rendererPlaybackPinned = _0x2ec29b;
    const v2Renderer = globalThis.window?.v2Renderer;
    if (_0x2ec29b) {
      v2Renderer?.pinNode?.(this.id, SOURCE_VIDEO_RENDER_PIN_REASON);
    } else {
      v2Renderer?.unpinNode?.(this.id, SOURCE_VIDEO_RENDER_PIN_REASON);
    }
  }
  _syncRendererPlaybackPin() {
    this._setRendererPlaybackPin(this._shouldPinRendererForPlayback());
  }
  _prepareRendererMediaSlotSource(_0x56f02a, _0x61e067 = {}) {
    const _0x4923f2 = String(_0x56f02a || "").trim();
    const _0x12f49d = globalThis.window?.v2Renderer?.prepareMediaSlotSource?.(this.id, _0x4923f2, {
      slotIndex: 0,
      rebind: _0x61e067?.rebind === true
    });
    if (!_0x12f49d || String(_0x12f49d.sourceKey || "").trim() !== _0x4923f2 || !Number.isInteger(_0x12f49d.sourceEpoch)) {
      this._rendererMediaSlotToken = null;
      return null;
    }
    const _0x10836d = Object.freeze({
      sourceKey: _0x4923f2,
      sourceEpoch: _0x12f49d.sourceEpoch
    });
    this._rendererMediaSlotToken = _0x10836d;
    return _0x10836d;
  }
  _armFirstVideoFramePresentation(_0x52e20a = this._currentSrc, _0xba86c7 = this._rendererMediaSlotToken) {
    const _0x405ddc = String(_0x52e20a || "").trim();
    const _video = this._video;
    if (!_video || !_0x405ddc) {
      return false;
    }
    if (this._isCurrentRendererMediaSlotToken(_0x405ddc, _0xba86c7) && hasReportedSourceVideoMediaSlotFrame(this, {
      sourceKey: _0x405ddc,
      mediaSlotToken: _0xba86c7
    }) && hasPresentedVideoFrame(_video, _0x405ddc)) {
      return true;
    }
    if (!_video.style) {
      _video.style = {};
    }
    _video.style.display = "block";
    _video.style.opacity = "1";
    _video.style.visibility = "visible";
    return watchVideoFramePresentation(_video, () => scheduleSourceVideoFramePresentationCommit(this, _0x405ddc, _0xba86c7));
  }
  _isCurrentRendererMediaSlotToken(_0x4016f9, _0x377b5f) {
    if (!_0x377b5f) {
      return true;
    }
    const _rendererMediaSlotToken = this._rendererMediaSlotToken;
    return !!_rendererMediaSlotToken && _rendererMediaSlotToken.sourceKey === String(_0x4016f9 || "").trim() && _rendererMediaSlotToken.sourceEpoch === _0x377b5f.sourceEpoch && _rendererMediaSlotToken.sourceKey === _0x377b5f.sourceKey;
  }
  _removeNativePosterForPresentedSource(_0x378e19 = this._currentSrc, _0x3f5de7 = this._rendererMediaSlotToken, _0x177228 = null) {
    const _0x56251f = String(_0x378e19 || "").trim();
    const _video = this._video;
    if (!_video || !_video.poster || !_0x56251f || this._currentSrc !== _0x56251f || !this._isCurrentRendererMediaSlotToken(_0x56251f, _0x3f5de7)) {
      return false;
    }
    const _0x94d0b5 = _0x177228 || this._getRendererVideoPresentationFacts();
    if (_0x94d0b5.domConnected !== true || _0x94d0b5.readyState < 2 || _0x94d0b5.videoWidth <= 0 || _0x94d0b5.videoHeight <= 0 || _0x94d0b5.error || _0x94d0b5.rvfcObserved !== true || _0x94d0b5.cssDisplayVisible !== true || _0x94d0b5.cssVisibilityVisible !== true || _0x94d0b5.cssOpacityVisible !== true || _0x94d0b5.overlayClear !== true) {
      return false;
    }
    _video.removeAttribute?.("poster");
    return !_video.poster;
  }
  _restorePausedFirstFrameNudge(_0x2511ea = this._currentSrc) {
    const _pausedFirstFrameNudge = this._pausedFirstFrameNudge;
    if (!_pausedFirstFrameNudge || _pausedFirstFrameNudge.sourceKey !== String(_0x2511ea || "").trim()) {
      return false;
    }
    this._pausedFirstFrameNudge = null;
    if (_pausedFirstFrameNudge.timer) {
      clearTimeout(_pausedFirstFrameNudge.timer);
    }
    const _video = this._video;
    if (!_video || this._currentSrc !== _pausedFirstFrameNudge.sourceKey || _video.paused !== true || Math.abs(Number(_video.currentTime || 0) - _pausedFirstFrameNudge.nudgedTime) > 0.0005) {
      return false;
    }
    try {
      _video.currentTime = _pausedFirstFrameNudge.originalTime;
      return true;
    } catch {
      return false;
    }
  }
  _nudgePausedVideoForFirstFrame(_0x72a0ef = this._currentSrc) {
    const _0x52be67 = String(_0x72a0ef || "").trim();
    const _video = this._video;
    if (!_video || !_0x52be67 || this._currentSrc !== _0x52be67 || _video.paused !== true || Number(_video.readyState || 0) < 2 || Number(_video.videoWidth || 0) <= 0 || Number(_video.videoHeight || 0) <= 0 || hasPresentedVideoFrame(_video, _0x52be67) || this._pausedFirstFrameNudge?.sourceKey === _0x52be67) {
      return false;
    }
    const _0x1a0674 = Number(_video.currentTime || 0);
    const _0x10319c = Number(_video.duration || 0);
    const _0xbe674d = 0.001;
    const _0x20c314 = Number.isFinite(_0x10319c) && _0x10319c > _0xbe674d && _0x1a0674 + _0xbe674d >= _0x10319c ? Math.max(0, _0x1a0674 - _0xbe674d) : _0x1a0674 + _0xbe674d;
    if (_0x20c314 === _0x1a0674) {
      return false;
    }
    const _0x41c97a = {
      sourceKey: _0x52be67,
      originalTime: _0x1a0674,
      nudgedTime: _0x20c314,
      timer: null
    };
    this._pausedFirstFrameNudge = _0x41c97a;
    _0x41c97a.timer = setTimeout(() => {
      this._restorePausedFirstFrameNudge(_0x52be67);
    }, 250);
    try {
      _video.currentTime = _0x20c314;
      return true;
    } catch {
      this._restorePausedFirstFrameNudge(_0x52be67);
      return false;
    }
  }
  _releaseFastPreviewForPlaybackIfReady(_0x4bb727 = this._rendererMediaSlotToken, _0x5f43cb = null) {
    const _0xf2ddcb = String(this._currentSrc || "").trim();
    if (!_0xf2ddcb || _0x4bb727?.sourceKey !== _0xf2ddcb || !Number.isInteger(_0x4bb727?.sourceEpoch) || !this._isVideoFrameReadyToShow()) {
      return false;
    }
    return reportSourceVideoMediaSlotFrameOnce(this, {
      sourceKey: _0xf2ddcb,
      mediaSlotToken: _0x4bb727,
      presentationFacts: _0x5f43cb
    });
  }
  _isVideoFrameReadyToShow() {
    return hasPresentedVideoFrame(this._video, this._currentSrc);
  }
  getRendererMediaState() {
    return {
      deferred: this._rendererMediaDeferred === true,
      interactionActive: !!this._isHovered || !!this._isManualControl || !!this._isManualLoopPlayback || !!this._isSeeking
    };
  }
  hasPresentedRendererMedia() {
    return !!this._video && !!getVideoCurrentSource(this._video) && !!this._isVideoFrameReadyToShow();
  }
  _getRendererVideoPresentationFacts() {
    const _video = this._video;
    const _0x461365 = _0x31c938 => {
      if (!_0x31c938 || _0x31c938.isConnected === false) {
        return false;
      }
      let _0x21cab3 = _0x31c938;
      while (_0x21cab3 && _0x21cab3 !== globalThis.document) {
        const _0x1add40 = typeof globalThis.getComputedStyle === "function" ? globalThis.getComputedStyle(_0x21cab3) : _0x21cab3.style || {};
        if (_0x1add40?.display === "none" || _0x1add40?.visibility === "hidden" || Number.parseFloat(_0x1add40?.opacity ?? "1") === 0) {
          return false;
        }
        _0x21cab3 = _0x21cab3.parentElement || _0x21cab3.parentNode;
      }
      return true;
    };
    const _0x41e844 = this._posterFrame?.classList?.contains?.("is-visible") === true;
    const _0x4ab92f = !!this._card?.classList?.contains?.("img-preview-loading") || !!this._card?.querySelector?.(".img-loading-overlay");
    const style = _video?.style || {};
    const _0x130241 = _0x461365(_video);
    return {
      domConnected: _video?.isConnected === true,
      readyState: Number(_video?.readyState || 0),
      videoWidth: Number(_video?.videoWidth || 0),
      videoHeight: Number(_video?.videoHeight || 0),
      error: _video?.error || null,
      rvfcObserved: hasPresentedVideoFrame(_video, this._currentSrc),
      cssDisplayVisible: style.display !== "none" && _0x130241,
      cssVisibilityVisible: style.visibility !== "hidden" && _0x130241,
      cssOpacityVisible: Number.parseFloat(style.opacity || "1") > 0 && _0x130241,
      overlayClear: !_0x41e844 && !_0x4ab92f
    };
  }
  _isPosterFrameReadyToShow() {
    if (!this._posterFrame || !this._getPosterFrameSrc()) {
      return false;
    }
    if (typeof this._posterFrame.complete !== "boolean") {
      return true;
    }
    return this._posterFrame.complete === true && Number(this._posterFrame.naturalWidth || 0) > 0;
  }
  _syncVideoElementFrameVisibility({
    forceHidden = false
  } = {}) {
    if (!this._video) {
      return;
    }
    if (!this._video.style) {
      this._video.style = {};
    }
    const _0x35e12a = !!getVideoCurrentSource(this._video);
    if (!_0x35e12a) {
      this._video.style.display = "none";
      this._video.style.opacity = "";
      this._video.style.visibility = "";
      return;
    }
    this._video.style.display = "block";
    if (!String(this._lastPosterSrc || "").trim()) {
      this._video.style.opacity = "1";
      this._video.style.visibility = "visible";
      return;
    }
    const _0x1f82a8 = this._getPosterFrameSrc();
    const _0x2ed6db = Number(this._video.readyState || 0) >= 2 && !!_0x1f82a8 && typeof this._posterFrame?.complete === "boolean" && !this._isPosterFrameReadyToShow();
    const _0x4e7d30 = _0x2ed6db || !forceHidden && this._isVideoFrameReadyToShow();
    this._video.style.opacity = _0x4e7d30 ? "1" : "0";
    this._video.style.visibility = _0x4e7d30 ? "visible" : "hidden";
  }
  _syncPosterFrameVisibility(_0x57c4bf = {}) {
    this._syncVideoElementFrameVisibility();
    if (!this._posterFrame) {
      return;
    }
    const _0x29a813 = String(this._lastPosterSrc || "").trim();
    if (!_0x29a813) {
      this._setPosterFrameVisible(false);
      return;
    }
    if (Object.prototype.hasOwnProperty.call(_0x57c4bf, "force")) {
      this._setPosterFrameVisible(!!_0x57c4bf.force);
      if (_0x57c4bf.force === true) {
        this._syncVideoElementFrameVisibility({
          forceHidden: true
        });
      }
      return;
    }
    if (this._isVideoFrameReadyToShow()) {
      this._setPosterFrameVisible(false);
      return;
    }
    this._setPosterFrameVisible(true);
  }
  _clearVideoElementSource({
    load = true,
    invalidateRendererSlot = true
  } = {}) {
    if (!this._video) {
      return;
    }
    if (invalidateRendererSlot) {
      const _0x4136c1 = String(this._rendererMediaSlotToken?.sourceKey || this._currentSrc || "").trim();
      this._prepareRendererMediaSlotSource(_0x4136c1, {
        rebind: true
      });
      this._rendererMediaSlotToken = null;
    }
    this._cancelProgressLoop();
    const _pausedFirstFrameNudge = this._pausedFirstFrameNudge;
    this._pausedFirstFrameNudge = null;
    if (_pausedFirstFrameNudge?.timer) {
      clearTimeout(_pausedFirstFrameNudge.timer);
    }
    resetVideoFramePresentation(this._video);
    clearDesktopMediaPlaybackSourceMetadata(this._video);
    this._video.removeAttribute?.("src");
    this._releasePlaybackObjectUrl();
    if (load !== false) {
      try {
        this._video.load?.();
      } catch {}
    }
  }
  _releasePlaybackObjectUrl() {
    this._playbackBlobFetchController?.abort?.();
    this._playbackBlobFetchController = null;
    const _0x6707f1 = String(this._objUrl || "").trim();
    const _0x41870c = releaseLocalVideoPlaybackObjectUrlOwner("source-video:" + this.id + ":playback");
    this._objUrl = null;
    this._objUrlSource = "";
    if (_0x6707f1 && !_0x41870c) {
      revokeTrackedMediaObjectUrl(_0x6707f1);
    }
  }
  async _resolveLocalPlaybackObjectUrl(_0x66cfcd, {
    resultMode = "legacy"
  } = {}) {
    const _0xc0a90a = resultMode === "typed";
    const _0x42e0f3 = (_0x244022, _0x2e5012 = "", _0x59d446 = 0) => _0xc0a90a ? {
      status: _0x244022,
      playbackUrl: _0x2e5012,
      httpStatus: Number(_0x59d446 || 0)
    } : _0x2e5012;
    const _0x50e0f1 = String(_0x66cfcd || "").trim();
    if (!_0x50e0f1) {
      return _0x42e0f3("empty-url");
    }
    let _0x4bf593;
    try {
      _0x4bf593 = new URL(_0x50e0f1, globalThis.location?.href || globalThis.window?.location?.href);
    } catch {
      return _0x42e0f3("invalid-url");
    }
    const _0x24b6ed = String(globalThis.location?.origin || globalThis.window?.location?.origin || "");
    if (!_0x24b6ed || _0x4bf593.origin !== _0x24b6ed || !/^\/(?:output|data\/assets|data\/uploads)\//i.test(_0x4bf593.pathname)) {
      return _0x42e0f3("not-local");
    }
    const href = _0x4bf593.href;
    if (this._hardMissingPlaybackSource === href) {
      return _0x42e0f3("hard-missing", "", this._hardMissingPlaybackStatus || 404);
    }
    if (this._objUrl && this._objUrlSource === href) {
      return _0x42e0f3("ready", this._objUrl);
    }
    const _0x95be02 = typeof AbortController === "function" ? new AbortController() : null;
    this._playbackBlobFetchController?.abort?.();
    this._playbackBlobFetchController = _0x95be02;
    try {
      const _0x8a922f = await acquireLocalVideoPlaybackObjectUrlResult(href, "source-video:" + this.id + ":playback", {
        signal: _0x95be02?.signal,
        timeout: SOURCE_VIDEO_LOCAL_BLOB_FETCH_TIMEOUT_MS,
        maxBytes: SOURCE_VIDEO_LOCAL_BLOB_MAX_BYTES
      });
      if (_0x8a922f?.status === "hard-missing") {
        this._hardMissingPlaybackSource = href;
        this._hardMissingPlaybackStatus = Number(_0x8a922f.httpStatus || 0);
        return _0x42e0f3("hard-missing", "", _0x8a922f.httpStatus);
      }
      if (_0x8a922f?.status === "aborted") {
        return _0x42e0f3("aborted");
      }
      const _0x33a2c5 = String(_0x8a922f?.playbackUrl || "").trim();
      if (!_0x33a2c5 || this._playbackBlobFetchController !== _0x95be02) {
        globalThis.window?.__runtimeCompareMark?.("source-video-playback:blob-discarded", {
          nodeId: this.id,
          sourceUrl: href,
          hasBlob: !!_0x33a2c5,
          controllerMatches: this._playbackBlobFetchController === _0x95be02,
          status: String(_0x8a922f?.status || "failed")
        });
        return _0x42e0f3(this._playbackBlobFetchController === _0x95be02 ? String(_0x8a922f?.status || "failed") : "aborted");
      }
      if (this._playbackBlobFetchController === _0x95be02) {
        this._playbackBlobFetchController = null;
      }
      this._objUrl = _0x33a2c5;
      this._objUrlSource = href;
      return _0x42e0f3("ready", _0x33a2c5);
    } catch (error_4df64b) {
      return _0x42e0f3(error_4df64b?.name === "AbortError" ? "aborted" : "failed");
    } finally {
      if (this._playbackBlobFetchController === _0x95be02) {
        this._playbackBlobFetchController = null;
      }
    }
  }
  _applyHardMissingPlaybackState(_0x4c51ed, _0x4ad405 = 0) {
    stopLoading(this._card);
    if (this._video) {
      this._video.style.opacity = "0";
      this._video.style.visibility = "hidden";
    }
    this._setPosterFrameVisible(true);
    const _data = AppStoreDefault.getStateRaw?.().nodes?.[this.id] || AppStoreDefault.getState().nodes?.[this.id] || this._data || null;
    const videoSourceKey = getVideoSourceKey(_data);
    const _0x1d2b94 = urlToLocalPath(_0x4c51ed);
    const _0x3083ed = urlToLocalPath(videoSourceKey);
    const _0x24cbfa = !!videoSourceKey && (videoSourceKey === String(_0x4c51ed || "").trim() || !!_0x1d2b94 && _0x1d2b94 === _0x3083ed);
    if (_0x24cbfa && (_data.mediaUnavailable !== true || String(_data.mediaUnavailableSource || "").trim() !== videoSourceKey)) {
      const _0x169e95 = {
        mediaUnavailable: true,
        mediaUnavailableSource: videoSourceKey
      };
      AppStoreDefault.updateNodeData(this.id, _0x169e95);
      this._data = {
        ..._data,
        ..._0x169e95
      };
    }
    globalThis.window?.__runtimeCompareMark?.("source-video-playback:hard-missing", {
      nodeId: this.id,
      sourceUrl: String(_0x4c51ed || ""),
      status: Number(_0x4ad405 || 0)
    });
  }
  _isHardMissingPlaybackSource(_0x2925b5) {
    const _0x5a3896 = String(this._hardMissingPlaybackSource || "").trim();
    const _0x56ad9d = String(_0x2925b5 || "").trim();
    if (!_0x5a3896 || !_0x56ad9d) {
      return false;
    }
    if (_0x56ad9d === _0x5a3896) {
      return true;
    }
    try {
      return new URL(_0x56ad9d, globalThis.location?.href || globalThis.window?.location?.href).href === _0x5a3896;
    } catch {
      return false;
    }
  }
  _resolveVideoSrc(_0x2f137a) {
    return resolveCanvasVideoUrl(_0x2f137a) || this._getCapturePreviewUrl(_0x2f137a);
  }
  _shouldDeferActivePlaybackSourceChange(_0x2c47c9) {
    const _0x33b150 = String(_0x2c47c9 || "").trim();
    const _0x56733b = String(this._currentSrc || "").trim();
    if (_0x33b150 === _0x56733b) {
      return false;
    }
    const _video = this._video;
    if (!_video || _video.isConnected === false || _video.paused !== false) {
      return false;
    }
    return !!getVideoCurrentSource(_video) || !!_video.dataset?.desktopMediaSourceUrl || !!this._objUrl;
  }
  _setPendingPlaybackSource(_0x2d568) {
    this._invalidatePendingPlaybackResume();
    this._pendingPlaybackSource = String(_0x2d568 || "").trim();
    this._hasPendingPlaybackSource = true;
  }
  _clearPendingPlaybackSource() {
    this._pendingPlaybackSource = "";
    this._hasPendingPlaybackSource = false;
  }
  _invalidatePendingPlaybackResume() {
    this._playbackResumeGeneration = Number(this._playbackResumeGeneration || 0) + 1;
    this._pendingPlaybackResume = null;
  }
  _replacePendingPlaybackResume(_0x26bc08, _0x4bf9c7) {
    this._invalidatePendingPlaybackResume();
    const _0x4912de = String(_0x26bc08 || "").trim();
    const _0x32727c = Number(_0x4bf9c7);
    if (!_0x4912de || !Number.isFinite(_0x32727c) || _0x32727c <= 0) {
      return false;
    }
    this._pendingPlaybackResume = {
      generation: this._playbackResumeGeneration,
      source: _0x4912de,
      time: _0x32727c
    };
    return true;
  }
  _applyPendingPlaybackResume(_0x4ae39a = this._video) {
    const _pendingPlaybackResume = this._pendingPlaybackResume;
    if (!_pendingPlaybackResume || !_0x4ae39a || _0x4ae39a !== this._video) {
      return false;
    }
    if (_pendingPlaybackResume.generation !== this._playbackResumeGeneration) {
      this._pendingPlaybackResume = null;
      return false;
    }
    const _0x5dfe86 = String(_pendingPlaybackResume.source || "").trim();
    if (_0x5dfe86 !== String(this._currentSrc || "").trim()) {
      this._invalidatePendingPlaybackResume();
      return false;
    }
    if (Number(_0x4ae39a.readyState || 0) < 1 || !isMediaElementPlaybackSource(_0x4ae39a, _0x5dfe86)) {
      return false;
    }
    const _0x343861 = Number(_0x4ae39a.duration);
    if (!Number.isFinite(_0x343861) || _0x343861 <= 0) {
      return false;
    }
    const _0x3ea8a5 = Number(_pendingPlaybackResume.time);
    const _0x26949a = Math.min(Math.max(0, _0x3ea8a5), Math.max(0, _0x343861 - 0.05));
    try {
      _0x4ae39a.currentTime = _0x26949a;
    } catch {
      return false;
    }
    if (this._pendingPlaybackResume === _pendingPlaybackResume && _pendingPlaybackResume.generation === this._playbackResumeGeneration) {
      this._pendingPlaybackResume = null;
    }
    return true;
  }
  _applyPendingPlaybackSourceAtBoundary() {
    if (this._hasPendingPlaybackSource !== true || this._rendererMediaDeferred === true || this._video?.paused === false) {
      return false;
    }
    const _data = AppStoreDefault.getStateRaw().nodes?.[this.id] || this._data;
    const _0x11df5e = String(this._resolveVideoSrc(_data) || "").trim();
    const _0x153245 = Number(this._video?.currentTime);
    const _0x1da8ab = Number(this._video?.duration);
    const isFinite = this._video?.ended === true || Number.isFinite(_0x153245) && Number.isFinite(_0x1da8ab) && _0x1da8ab > 0 && _0x153245 >= Math.max(0, _0x1da8ab - 0.05);
    const _0x1a77dc = !isFinite && this._shouldKeepReadyCapturePreview(_0x11df5e) ? _0x153245 : 0;
    this._clearPendingPlaybackSource();
    if (_0x11df5e === String(this._currentSrc || "").trim()) {
      return false;
    }
    this._data = _data;
    this._loadVideo(_0x11df5e, {
      forceCapturePreviewPromotion: true,
      ...(Number.isFinite(_0x1a77dc) && _0x1a77dc > 0 ? {
        resumePlaybackTime: _0x1a77dc
      } : {})
    });
    this._clearStoredCapturePreviewAfterSourcePromotion(_0x11df5e);
    return true;
  }
  _promotePendingProxyAtMediaSegmentBoundary(_0x162ff2 = null) {
    const _data = _0x162ff2 || AppStoreDefault.getStateRaw().nodes?.[this.id] || this._data || null;
    const canvasVideoProxyPromotionPatch = buildCanvasVideoProxyPromotionPatch(_data);
    if (!canvasVideoProxyPromotionPatch) {
      return _data;
    }
    const _0x53fd56 = !!this._video?.getAttribute?.("src") || !!this._video?.dataset?.desktopMediaSourceUrl || !!this._objUrl || !!this._playbackBlobFetchController || !!this._playbackSourcePromise;
    if (_0x53fd56) {
      return _data;
    }
    AppStoreDefault.updateNodeData(this.id, canvasVideoProxyPromotionPatch);
    const _0x1920aa = AppStoreDefault.getStateRaw().nodes?.[this.id] || {
      ..._data,
      ...canvasVideoProxyPromotionPatch
    };
    this._data = _0x1920aa;
    return _0x1920aa;
  }
  _importLocalStagedAsset(_0x3474f1, _0x2b603f) {
    return importLocalStagedAsset(_0x3474f1, _0x2b603f);
  }
  _discardLocalStagedAsset(_0x4f046b) {
    return discardLocalStagedAsset(_0x4f046b);
  }
  _clearCanonicalAssetImportRetry() {
    const _canonicalAssetImportRetryTimer = this._canonicalAssetImportRetryTimer;
    this._canonicalAssetImportRetryTimer = null;
    if (_canonicalAssetImportRetryTimer == null) {
      return;
    }
    const clearTimeout = globalThis.window?.clearTimeout || globalThis.clearTimeout;
    try {
      clearTimeout?.(_canonicalAssetImportRetryTimer);
    } catch {}
  }
  _invalidateCanonicalAssetImportRetry() {
    this._clearCanonicalAssetImportRetry();
    this._canonicalAssetImportRetryGeneration = Number(this._canonicalAssetImportRetryGeneration || 0) + 1;
  }
  _scheduleCanonicalAssetImportRetry(_0x55c8bf, _0x159868 = SOURCE_VIDEO_CANONICAL_IMPORT_RETRY_MS) {
    const _0x3925b6 = String(_0x55c8bf || "").trim();
    if (!_0x3925b6 || this._canonicalAssetImportDisposed === true) {
      return false;
    }
    this._clearCanonicalAssetImportRetry();
    const setTimeout = globalThis.window?.setTimeout || globalThis.setTimeout;
    if (typeof setTimeout !== "function") {
      return false;
    }
    const _0x301486 = Number(this._canonicalAssetImportRetryGeneration || 0) + 1;
    this._canonicalAssetImportRetryGeneration = _0x301486;
    const _0x1c6d8b = setTimeout(() => {
      if (this._canonicalAssetImportRetryTimer === _0x1c6d8b) {
        this._canonicalAssetImportRetryTimer = null;
      }
      if (this._canonicalAssetImportDisposed === true || Number(this._canonicalAssetImportRetryGeneration || 0) !== _0x301486) {
        return;
      }
      const _0x5135 = AppStoreDefault.getStateRaw().nodes?.[this.id];
      if (!_0x5135 || _0x5135.assetId || resolveSourceVideoMediaTaskSrc(_0x5135) !== _0x3925b6) {
        return;
      }
      this._requestCanonicalAssetImport(_0x5135);
    }, Math.max(0, Number(_0x159868) || 0));
    this._canonicalAssetImportRetryTimer = _0x1c6d8b;
    return true;
  }
  _requestCanonicalAssetImport(asset = this._data) {
    if (!desktopBridge.isChromeShell) {
      return null;
    }
    if (!asset || asset.assetId) {
      this._invalidateCanonicalAssetImportRetry();
      return null;
    }
    const sourceVideoMediaTaskSrc = resolveSourceVideoMediaTaskSrc(asset);
    if (!sourceVideoMediaTaskSrc.startsWith("data/uploads/")) {
      this._invalidateCanonicalAssetImportRetry();
      return null;
    }
    if (this._canonicalAssetImportSource && this._canonicalAssetImportSource !== sourceVideoMediaTaskSrc) {
      this._invalidateCanonicalAssetImportRetry();
    }
    if (this._canonicalAssetImportSource === sourceVideoMediaTaskSrc && this._canonicalAssetImportPromise) {
      return this._canonicalAssetImportPromise;
    }
    const _0x4dc16a = Date.now() - Number(this._canonicalAssetImportFailedAt || 0);
    if (this._canonicalAssetImportSource === sourceVideoMediaTaskSrc && _0x4dc16a < SOURCE_VIDEO_CANONICAL_IMPORT_RETRY_MS) {
      if (this._canonicalAssetImportRetryTimer == null) {
        this._scheduleCanonicalAssetImportRetry(sourceVideoMediaTaskSrc, SOURCE_VIDEO_CANONICAL_IMPORT_RETRY_MS - Math.max(0, _0x4dc16a));
      }
      return null;
    }
    this._canonicalAssetImportSource = sourceVideoMediaTaskSrc;
    const _0x23ed1f = Promise.resolve().then(() => this._importLocalStagedAsset(sourceVideoMediaTaskSrc, {
      name: asset.fileName || asset.name,
      type: asset.mimeType || asset.fileType || "",
      projectId: globalThis.window?.currentProjectId || "default_v2_project"
    })).then(asset2 => {
      if (!asset2?.success || !asset2.assetId) {
        throw new Error("Canonical asset import returned no assetId");
      }
      const _0x3fb90f = AppStoreDefault.getStateRaw().nodes?.[this.id];
      if (!_0x3fb90f || _0x3fb90f.assetId) {
        return null;
      }
      if (resolveSourceVideoMediaTaskSrc(_0x3fb90f) !== sourceVideoMediaTaskSrc) {
        return null;
      }
      const _0x2b13ae = String(asset2.videoProxyStatus || "").trim();
      const _0xaeda0e = _0x2b13ae === "processing" || _0x2b13ae === "waiting";
      const localPath = asset2.localPath || asset2.originalLocalPath || sourceVideoMediaTaskSrc;
      const _0x2f3791 = _0xaeda0e ? sourceVideoMediaTaskSrc : asset2.displayLocalPath || "";
      const _0x547fa3 = _0xaeda0e ? _0x3fb90f.src || localPathToUrl(sourceVideoMediaTaskSrc) : asset2.displayUrl || asset2.url || localPathToUrl(_0x2f3791 || localPath);
      const _0x4f12cc = String(_0x3fb90f.stagedUploadId || "").trim();
      const _0x17096d = {
        assetId: asset2.assetId,
        assetRevision: Number(asset2.assetRevision || 0) || 0,
        assetUpdatedAt: asset2.assetUpdatedAt || asset2.updatedAt || "",
        src: _0x547fa3,
        localPath: _0xaeda0e ? _0x3fb90f.localPath || sourceVideoMediaTaskSrc : localPath,
        originalLocalPath: asset2.originalLocalPath || localPath,
        displayLocalPath: _0x2f3791,
        posterLocalPath: asset2.posterLocalPath || _0x3fb90f.posterLocalPath || "",
        thumbLocalPath: asset2.posterLocalPath || asset2.thumbLocalPath || _0x3fb90f.thumbLocalPath || "",
        thumbUrl: asset2.posterUrl || asset2.thumbUrl || _0x3fb90f.thumbUrl || "",
        derivativeStatus: asset2.derivativeStatus || asset2.status || _0x3fb90f.derivativeStatus || "",
        mediaTaskId: asset2.mediaTaskId || "",
        mediaTaskKind: asset2.mediaTaskKind || "",
        mediaTaskStatus: asset2.mediaTaskStatus || "",
        mediaTaskProgress: Number(asset2.mediaTaskProgress || 0) || 0,
        mediaTaskError: asset2.mediaTaskError || "",
        videoProxyStatus: _0x2b13ae,
        videoProxyVersion: asset2.videoProxyVersion || "",
        videoCodec: asset2.videoCodec || _0x3fb90f.videoCodec || "",
        videoDuration: Number(asset2.videoDuration || _0x3fb90f.videoDuration || 0) || 0,
        videoFps: Number(asset2.videoFps || _0x3fb90f.videoFps || 0) || 0,
        videoWidth: Number(asset2.videoWidth || _0x3fb90f.videoWidth || 0) || 0,
        videoHeight: Number(asset2.videoHeight || _0x3fb90f.videoHeight || 0) || 0,
        fileSize: Number(asset2.size || _0x3fb90f.fileSize || 0) || 0,
        fileName: asset2.filename || _0x3fb90f.fileName || asset.fileName || "",
        stagedUploadId: "",
        canonicalImportPending: false,
        canonicalImportStatus: "succeeded",
        canonicalImportError: ""
      };
      AppStoreDefault.updateNodeData(this.id, _0x17096d);
      this._data = {
        ..._0x3fb90f,
        ..._0x17096d
      };
      this._canonicalAssetImportFailedAt = 0;
      this._clearCanonicalAssetImportRetry();
      if (_0x4f12cc) {
        Promise.resolve().then(() => this._discardLocalStagedAsset(_0x4f12cc)).catch(() => {});
      }
      return asset2;
    }).catch(_0x50cc65 => {
      const _0x4c8490 = AppStoreDefault.getStateRaw().nodes?.[this.id];
      if (this._canonicalAssetImportDisposed === true || !_0x4c8490 || _0x4c8490.assetId || resolveSourceVideoMediaTaskSrc(_0x4c8490) !== sourceVideoMediaTaskSrc) {
        return null;
      }
      this._canonicalAssetImportFailedAt = Date.now();
      const _0x2470f8 = {
        canonicalImportPending: true,
        canonicalImportStatus: "failed",
        canonicalImportError: String(_0x50cc65?.message || _0x50cc65 || "")
      };
      AppStoreDefault.updateNodeData(this.id, _0x2470f8);
      this._data = {
        ..._0x4c8490,
        ..._0x2470f8
      };
      this._scheduleCanonicalAssetImportRetry(sourceVideoMediaTaskSrc, SOURCE_VIDEO_CANONICAL_IMPORT_RETRY_MS);
      console.warn("[SourceVideoNode] canonical asset import failed:", _0x50cc65);
      return null;
    }).finally(() => {
      if (this._canonicalAssetImportPromise === _0x23ed1f) {
        this._canonicalAssetImportPromise = null;
      }
    });
    this._canonicalAssetImportPromise = _0x23ed1f;
    return _0x23ed1f;
  }
  _requestVisibleProxyMigration() {
    this._requestCanonicalAssetImport();
    requestVisibleVideoProxyMigration(this.id).catch(_0x52c081 => {
      console.warn("[SourceVideoNode] failed to enqueue legacy proxy migration:", _0x52c081);
    });
  }
  _clearResolvedVideoTimer(_0x5e0293, _0x327382) {
    if (!_0x327382 || !_0x5e0293 || typeof _0x5e0293 !== "object") {
      return;
    }
    const _0x43e3df = !!String(_0x5e0293.rhTaskId || _0x5e0293.asyncTaskId || _0x5e0293.dreaminaSubmitId || "").trim() || _0x5e0293.rhTaskRecovering === true || _0x5e0293.asyncTaskRecovering === true || _0x5e0293.dreaminaTaskRecovering === true;
    if (_0x43e3df) {
      return;
    }
    if (!_0x5e0293.generationStartTime && _0x5e0293.generationDuration == null) {
      return;
    }
    const _0x4423d7 = AppStoreDefault.getState().nodes?.[this.id];
    if (!_0x4423d7) {
      return;
    }
    const _0x2d4f4f = {};
    if (_0x4423d7.generationStartTime) {
      _0x2d4f4f.generationStartTime = null;
    }
    if (_0x4423d7.generationDuration != null) {
      _0x2d4f4f.generationDuration = null;
    }
    if (_0x4423d7.isGenerating === true) {
      _0x2d4f4f.isGenerating = false;
    }
    if (Object.keys(_0x2d4f4f).length > 0) {
      AppStoreDefault.updateNodeData(this.id, _0x2d4f4f);
    }
  }
  _clearMediaUnavailableAfterPlayback(_0x4e242a) {
    const _data = AppStoreDefault.getState().nodes?.[this.id] || this._data || null;
    if (!_data || _data.mediaUnavailable !== true) {
      return;
    }
    const _0x4fd509 = String(_data.mediaUnavailableSource || "").trim();
    if (!_0x4fd509) {
      return;
    }
    const set = new Set();
    const _0x15508b = _0x30c2bf => {
      const _0x2b8f86 = String(_0x30c2bf || "").trim();
      if (!_0x2b8f86) {
        return;
      }
      set.add(_0x2b8f86);
      const _0x4c7a2c = urlToLocalPath(_0x2b8f86);
      if (_0x4c7a2c) {
        set.add(_0x4c7a2c);
      }
      const _0x4830e9 = localPathToUrl(_0x2b8f86);
      if (_0x4830e9) {
        set.add(_0x4830e9);
      }
    };
    [_data.localPath, _data.displayLocalPath, _data.originalLocalPath, _data.videoLocalPath, _data.videoUrl, _data.src, _data.url, _data.resultUrl, _data.sourceUrl, _0x4e242a].forEach(_0x15508b);
    if (!set.has(_0x4fd509)) {
      return;
    }
    AppStoreDefault.updateNodeData(this.id, {
      mediaUnavailable: false,
      mediaUnavailableSource: ""
    });
  }
  _getCapturePreviewUrl(_0x3fd2c6 = this._data) {
    const _0x28c284 = String(_0x3fd2c6?.capturePreviewUrl || "").trim();
    if (_0x28c284.startsWith("blob:") || _0x28c284.startsWith("aic-local-preview:")) {
      return _0x28c284;
    } else {
      return "";
    }
  }
  _revokeCapturePreviewUrl(_0x2ce29e) {
    const _0x56a99b = String(_0x2ce29e || "").trim();
    if (!_0x56a99b.startsWith("blob:")) {
      return;
    }
    const URL = globalThis.window?.URL || globalThis.URL;
    if (typeof URL?.revokeObjectURL !== "function") {
      return;
    }
    try {
      URL.revokeObjectURL(_0x56a99b);
    } catch {}
  }
  _adoptCapturePreviewUrl(_0x26e69d) {
    const _0x5daf9a = String(_0x26e69d || "").trim();
    if (this._activeCapturePreviewUrl && this._activeCapturePreviewUrl !== _0x5daf9a) {
      this._revokeCapturePreviewUrl(this._activeCapturePreviewUrl);
    }
    this._activeCapturePreviewUrl = _0x5daf9a;
  }
  _releaseActiveCapturePreviewUrl() {
    if (!this._activeCapturePreviewUrl) {
      return;
    }
    const _activeCapturePreviewUrl = this._activeCapturePreviewUrl;
    this._activeCapturePreviewUrl = "";
    this._revokeCapturePreviewUrl(_activeCapturePreviewUrl);
  }
  _clearStoredCapturePreviewAfterSourcePromotion(_0x48643c) {
    const _0x8521a5 = String(_0x48643c || "").trim();
    const _0x24164f = this._getCapturePreviewUrl(this._data);
    if (!_0x8521a5 || !_0x24164f || _0x8521a5 === _0x24164f) {
      return false;
    }
    const _0x3383a2 = AppStoreDefault.getStateRaw().nodes?.[this.id];
    if (!_0x3383a2 || this._getCapturePreviewUrl(_0x3383a2) !== _0x24164f) {
      return false;
    }
    AppStoreDefault.updateNodeData(this.id, {
      capturePreviewUrl: ""
    });
    this._data = {
      ..._0x3383a2,
      capturePreviewUrl: ""
    };
    return true;
  }
  _shouldKeepReadyCapturePreview(_0x1b79ba) {
    const _0x12462a = String(this._activeCapturePreviewUrl || "").trim();
    const _0x55134f = String(_0x1b79ba || "").trim();
    if (!_0x12462a || !this._video || Number(this._video.readyState || 0) < 2) {
      return false;
    }
    const videoCurrentSource = getVideoCurrentSource(this._video);
    const _0x196599 = this._currentSrc === _0x12462a || videoCurrentSource === _0x12462a;
    if (!_0x196599) {
      return false;
    }
    if (!_0x55134f) {
      return this._isUploading === true;
    }
    if (_0x55134f === _0x12462a || /^(?:blob:|aic-local-preview:)/i.test(_0x55134f)) {
      return false;
    }
    return true;
  }
  _resolveVideoMetaSrc(_0x33e751) {
    if (!_0x33e751) {
      return "";
    }
    const sourceVideoMediaTaskSrc = resolveSourceVideoMediaTaskSrc(_0x33e751);
    if (sourceVideoMediaTaskSrc) {
      return sourceVideoMediaTaskSrc;
    }
    const _0x2117a5 = this._resolveVideoSrc(_0x33e751);
    if (!_0x2117a5) {
      return "";
    }
    const _0xb9eac8 = String(_0x2117a5);
    if (_0xb9eac8.startsWith("http://") || _0xb9eac8.startsWith("https://") || _0xb9eac8.startsWith("blob:") || _0xb9eac8.startsWith("aic-local-preview:") || _0xb9eac8.startsWith("data:")) {
      return "";
    }
    return urlToLocalPath(_0xb9eac8) || "";
  }
  requestVideoMetaForNodeInfo(_0x329e78 = this._data) {
    const _0x4f91b4 = this._resolveVideoMetaSrc(_0x329e78);
    if (!_0x4f91b4) {
      return null;
    }
    const _0xcdcb1 = Date.now();
    if (this._videoMetaInfoRequestSrc === _0x4f91b4 && _0xcdcb1 - Number(this._videoMetaInfoRequestAt || 0) < 5000) {
      return this._metaFetchPromise || null;
    }
    this._videoMetaInfoRequestSrc = _0x4f91b4;
    this._videoMetaInfoRequestAt = _0xcdcb1;
    this._cancelDeferredVideoMetaFetch();
    return this._maybeFetchVideoMeta(_0x329e78);
  }
  _cancelDeferredVideoMetaFetch() {
    if (!this._deferredVideoMetaCancel) {
      return;
    }
    this._deferredVideoMetaCancel();
    this._deferredVideoMetaCancel = null;
  }
  _scheduleDeferredVideoMetaFetch(_0x42352f = this._data) {
    this._cancelDeferredVideoMetaFetch();
    this._deferredVideoMetaCancel = scheduleSourceVideoIdleTask(() => {
      this._deferredVideoMetaCancel = null;
      const _data = AppStoreDefault.getStateRaw().nodes?.[this.id] || _0x42352f || this._data;
      this._maybeFetchVideoMeta(_data);
    });
  }
  async _maybeFetchVideoMeta(_0x3fe825) {
    const _0x4415b8 = this._getNodeDuration(_0x3fe825) <= 0;
    if (!_0x4415b8 && !shouldFetchVideoMetaForNodeInfo()) {
      return;
    }
    const _0x1a1bb6 = this._resolveVideoMetaSrc(_0x3fe825);
    if (!_0x1a1bb6) {
      return;
    }
    const _0x4f2d1a = AppStoreDefault.getState().nodes[this.id];
    if (!_0x4f2d1a) {
      return;
    }
    if (this._resolveVideoMetaSrc(_0x4f2d1a) !== _0x1a1bb6) {
      return;
    }
    const _0x4d8300 = String(_0x4f2d1a.videoMetaSrc || "");
    const isFinite = Number.isFinite(Number(_0x4f2d1a.videoFps)) && Number(_0x4f2d1a.videoFps) > 0 && Number.isFinite(Number(_0x4f2d1a.videoFrameCount)) && Number(_0x4f2d1a.videoFrameCount) > 0;
    if (isFinite && _0x4d8300 === _0x1a1bb6) {
      return;
    }
    if (this._metaFetchPromise && this._metaFetchSrc === _0x1a1bb6) {
      return this._metaFetchPromise;
    }
    if (_0x4d8300 && _0x4d8300 !== _0x1a1bb6) {
      AppStoreDefault.updateNodeData(this.id, {
        videoMetaSrc: _0x1a1bb6,
        videoFps: null,
        videoFrameCount: null
      });
    }
    const _0x221684 = ++this._metaFetchToken;
    const _0x38e894 = (async () => {
      try {
        const videoMetaFromServer = await fetchVideoMetaFromServer(_0x1a1bb6);
        if (_0x221684 !== this._metaFetchToken) {
          return;
        }
        if (!videoMetaFromServer || videoMetaFromServer.success !== true) {
          return;
        }
        const _0xb4d836 = Number(videoMetaFromServer.fps);
        const _0x35b71b = Number(videoMetaFromServer.frameCount);
        const _0x34a2b7 = Number(videoMetaFromServer.duration);
        const _0x593071 = Number(videoMetaFromServer.width);
        const _0x1e13fa = Number(videoMetaFromServer.height);
        const _0x267193 = {
          videoMetaSrc: _0x1a1bb6
        };
        if (Number.isFinite(_0xb4d836) && _0xb4d836 > 0) {
          _0x267193.videoFps = _0xb4d836;
        }
        if (Number.isFinite(_0x35b71b) && _0x35b71b > 0) {
          _0x267193.videoFrameCount = Math.round(_0x35b71b);
        }
        if (Number.isFinite(_0x34a2b7) && _0x34a2b7 > 0) {
          _0x267193.videoDuration = _0x34a2b7;
        }
        if (Number.isFinite(_0x593071) && _0x593071 > 0) {
          _0x267193.videoWidth = Math.round(_0x593071);
        }
        if (Number.isFinite(_0x1e13fa) && _0x1e13fa > 0) {
          _0x267193.videoHeight = Math.round(_0x1e13fa);
        }
        const _0x3439ea = AppStoreDefault.getState().nodes[this.id];
        if (!_0x3439ea) {
          return;
        }
        if (this._resolveVideoMetaSrc(_0x3439ea) !== _0x1a1bb6) {
          return;
        }
        const _0x57a211 = String(_0x3439ea.videoMetaSrc || "") !== String(_0x267193.videoMetaSrc || "") || Number(_0x3439ea.videoFps || 0) !== Number(_0x267193.videoFps || 0) || Number(_0x3439ea.videoFrameCount || 0) !== Number(_0x267193.videoFrameCount || 0) || Number(_0x3439ea.videoDuration || 0) !== Number(_0x267193.videoDuration || 0) || Number(_0x3439ea.videoWidth || 0) !== Number(_0x267193.videoWidth || 0) || Number(_0x3439ea.videoHeight || 0) !== Number(_0x267193.videoHeight || 0);
        if (_0x57a211) {
          AppStoreDefault.updateNodeData(this.id, _0x267193);
        }
      } catch {} finally {
        if (this._metaFetchPromise === _0x38e894) {
          this._metaFetchPromise = null;
          this._metaFetchSrc = "";
        }
      }
    })();
    this._metaFetchSrc = _0x1a1bb6;
    this._metaFetchPromise = _0x38e894;
    return _0x38e894;
  }
  _scheduleMaybeEnsureVideoThumb() {
    if (this._idleVideoThumbCancel) {
      return;
    }
    this._idleVideoThumbCancel = scheduleSourceVideoIdleTask(() => {
      this._idleVideoThumbCancel = null;
      this._maybeEnsureVideoThumb(this._data);
    });
  }
  async _maybeEnsureVideoThumb(_0x33ea62) {
    if (isSourceVideoInteractionBusy()) {
      this._scheduleMaybeEnsureVideoThumb();
      return;
    }
    const _0x1ef33b = this._resolveVideoMetaSrc(_0x33ea62);
    if (!_0x1ef33b) {
      return;
    }
    const _0xadfc5f = AppStoreDefault.getState().nodes[this.id];
    if (!_0xadfc5f) {
      return;
    }
    const _0x281e16 = String(_0xadfc5f.videoThumbSrc || "");
    const _0x19b1f1 = !!String(_0xadfc5f.thumbUrl || "").trim();
    if (_0x19b1f1 && _0x281e16 === _0x1ef33b) {
      return;
    }
    if (_0x281e16 === _0x1ef33b && ["waiting", "processing"].includes(String(_0xadfc5f.mediaTaskStatus || "")) && ["videoFirstFrame", "videoPoster"].includes(String(_0xadfc5f.mediaTaskKind || ""))) {
      return;
    }
    if (_0x281e16 && _0x281e16 !== _0x1ef33b) {
      AppStoreDefault.updateNodeData(this.id, {
        videoThumbSrc: _0x1ef33b
      });
    } else if (!_0x281e16) {
      AppStoreDefault.updateNodeData(this.id, {
        videoThumbSrc: _0x1ef33b
      });
    }
    const _0x26e515 = ++this._thumbFetchToken;
    try {
      const videoFirstFrameThumbFromServer = await fetchVideoFirstFrameThumbFromServer(_0x1ef33b, {
        nodeId: this.id,
        assetId: String(_0xadfc5f.assetId || "")
      });
      if (_0x26e515 !== this._thumbFetchToken) {
        return;
      }
      if (!videoFirstFrameThumbFromServer || videoFirstFrameThumbFromServer.success === false) {
        return;
      }
      const _0x474ff4 = String(videoFirstFrameThumbFromServer.thumbUrl || videoFirstFrameThumbFromServer.url || "").trim();
      if (!_0x474ff4) {
        return;
      }
      const _0x36e2e1 = AppStoreDefault.getState().nodes[this.id];
      if (!_0x36e2e1) {
        return;
      }
      const _0x28fda1 = String(_0x36e2e1.videoThumbSrc || "") !== String(_0x1ef33b || "") || String(_0x36e2e1.thumbUrl || "") !== _0x474ff4;
      if (_0x28fda1) {
        AppStoreDefault.updateNodeData(this.id, {
          videoThumbSrc: _0x1ef33b,
          thumbUrl: _0x474ff4
        });
      }
    } catch {}
  }
  _getBaseDuration() {
    const _video = this._video;
    if (!_video) {
      return 0;
    }
    const _0x5e3fcf = Number(_video.duration);
    if (Number.isFinite(_0x5e3fcf) && _0x5e3fcf > 0) {
      return _0x5e3fcf;
    }
    const seekable = _video.seekable;
    if (seekable && seekable.length) {
      const _0x3d7129 = Number(seekable.end(seekable.length - 1));
      if (Number.isFinite(_0x3d7129) && _0x3d7129 > 0) {
        return _0x3d7129;
      }
    }
    return 0;
  }
  _getClipRange(_0x1465c7) {
    const _0x552861 = Number(_0x1465c7);
    if (!Number.isFinite(_0x552861) || _0x552861 <= 0) {
      return {
        active: false,
        start: 0,
        end: 0
      };
    }
    const _0x217c81 = Number(this._data?.clipStart);
    const _0xb717f5 = Number(this._data?.clipEnd);
    if (!Number.isFinite(_0x217c81) || !Number.isFinite(_0xb717f5) || !(_0xb717f5 > _0x217c81)) {
      return {
        active: false,
        start: 0,
        end: _0x552861
      };
    }
    const _0xa91276 = Math.max(0, Math.min(_0x552861, _0x217c81));
    const _0x5bbcd2 = Math.max(0, Math.min(_0x552861, _0xb717f5));
    if (!(_0x5bbcd2 > _0xa91276)) {
      return {
        active: false,
        start: 0,
        end: _0x552861
      };
    }
    return {
      active: true,
      start: _0xa91276,
      end: _0x5bbcd2
    };
  }
  _requestProgressFrame(_0x4f1533) {
    const requestAnimationFrame = globalThis.window?.requestAnimationFrame || globalThis.requestAnimationFrame;
    if (typeof requestAnimationFrame === "function") {
      return requestAnimationFrame.call(globalThis.window || globalThis, _0x4f1533);
    }
    return setTimeout(_0x4f1533, 16);
  }
  _cancelProgressFrame(_0x290a69) {
    const cancelAnimationFrame = globalThis.window?.cancelAnimationFrame || globalThis.cancelAnimationFrame;
    if (typeof cancelAnimationFrame === "function") {
      cancelAnimationFrame.call(globalThis.window || globalThis, _0x290a69);
      return;
    }
    clearTimeout(_0x290a69);
  }
  _cancelProgressLoop() {
    if (!this._progressRaf) {
      return;
    }
    this._cancelProgressFrame(this._progressRaf);
    this._progressRaf = 0;
  }
  _startProgressLoop() {
    if (this._progressRaf || !this._video || this._video.paused) {
      return;
    }
    const _0x53c010 = () => {
      this._progressRaf = 0;
      this._syncVideoProgressUi();
      if (!this._video || this._video.paused || this._video.ended) {
        return;
      }
      this._progressRaf = this._requestProgressFrame(_0x53c010);
    };
    this._progressRaf = this._requestProgressFrame(_0x53c010);
  }
  _syncVideoProgressUi() {
    if (!this._video || !this._fill || !this._timeCurrent || !this._timeTotal) {
      return;
    }
    if (this._isSeeking || this._bar && this._bar.dataset.dragging === "true") {
      return;
    }
    const _0x17a7bf = this._getBaseDuration();
    if (!_0x17a7bf || !Number.isFinite(_0x17a7bf)) {
      return;
    }
    const _0x3dc206 = this._getClipRange(_0x17a7bf);
    const _0x17de6e = _0x3dc206.active ? Math.max(0, _0x3dc206.end - _0x3dc206.start) : _0x17a7bf;
    if (!_0x17de6e || !Number.isFinite(_0x17de6e)) {
      return;
    }
    let currentTime = this._video.currentTime || 0;
    if (_0x3dc206.active) {
      if (currentTime < _0x3dc206.start) {
        this._video.currentTime = _0x3dc206.start;
        currentTime = _0x3dc206.start;
      } else if (currentTime > _0x3dc206.end - 0.03) {
        this._video.currentTime = _0x3dc206.start;
        currentTime = _0x3dc206.start;
      }
    }
    const _0x511af4 = _0x3dc206.active ? Math.max(0, Math.min(_0x17de6e, currentTime - _0x3dc206.start)) : currentTime;
    this._fill.style.width = _0x511af4 / _0x17de6e * 100 + "%";
    const _0x98facb = this._fmt(_0x511af4);
    const _0x55da35 = this._fmt(_0x17de6e);
    if (this._timeCurrent.textContent !== _0x98facb) {
      this._timeCurrent.textContent = _0x98facb;
    }
    if (this._timeTotal.textContent !== _0x55da35) {
      this._timeTotal.textContent = _0x55da35;
    }
  }
  _setManualLoopPlayback(_0x591747) {
    setSourceVideoManualLoopPlayback(this, _0x591747);
  }
  _shouldKeepHoverPlaybackOnManualClick() {
    return shouldTakeOverActiveHoverPlayback(this, this._video);
  }
  _toggleManualPlayback({
    loop = false,
    forcePlay = false
  } = {}) {
    toggleSourceVideoManualPlayback(this, {
      loop: loop,
      forcePlay: forcePlay
    });
  }
  _getPlaybackLabel(_0x2a78d0 = "preview") {
    return "source-video:" + this.id + ":" + _0x2a78d0;
  }
  _openFullscreenFromCurrentVideo() {
    const _0xf84fc = String(this._resolveVideoSrc(this._data) || this._video?.dataset?.desktopMediaSourceUrl || this._currentSrc || "").trim();
    if (!_0xf84fc) {
      return null;
    }
    return openSourceVideoFullscreenPreview({
      nodeData: this._data,
      previewUrl: _0xf84fc,
      previewPlaybackUrl: getVideoCurrentSource(this._video),
      currentTime: Number(this._video?.currentTime || 0),
      muted: !!this._isMuted,
      loop: this._isManualLoopPlayback === true
    });
  }
  async _ensurePlaybackVideoSrc({
    forPlayback = false,
    preload = forPlayback ? "auto" : SOURCE_VIDEO_POSTER_PRELOAD
  } = {}) {
    const _0x420f84 = this._ensureVideoElement();
    if (!_0x420f84) {
      return false;
    }
    this._applyPendingPlaybackSourceAtBoundary();
    const _0x263c60 = String(this._currentSrc || this._resolveVideoSrc(this._data) || "").trim();
    if (!_0x263c60) {
      return false;
    }
    if (isMediaElementPlaybackSource(_0x420f84, _0x263c60)) {
      if (forPlayback && _0x420f84.preload !== preload) {
        _0x420f84.preload = preload;
      }
      return true;
    }
    if (this._isHardMissingPlaybackSource(_0x263c60)) {
      this._applyHardMissingPlaybackState(_0x263c60, this._hardMissingPlaybackStatus);
      return false;
    }
    if (this._playbackSourcePromise && this._playbackSourcePromiseSource === _0x263c60) {
      return this._playbackSourcePromise;
    }
    const _0x138f9d = Number(this._playbackSourceToken || 0);
    const _0x1015f1 = (async () => {
      this._currentSrc = _0x263c60;
      const _0x3e12e2 = forPlayback ? await this._resolveLocalPlaybackObjectUrl(_0x263c60, {
        resultMode: "typed"
      }) : "";
      const _0x3dcbb5 = typeof _0x3e12e2 === "string" ? _0x3e12e2 : String(_0x3e12e2?.playbackUrl || "");
      const _0x214a65 = typeof _0x3e12e2 === "string" ? _0x3dcbb5 ? "ready" : "fallback" : String(_0x3e12e2?.status || "fallback");
      if (this._currentSrc !== _0x263c60 || this._rendererMediaDeferred === true || Number(this._playbackSourceToken || 0) !== _0x138f9d) {
        return false;
      }
      if (_0x214a65 === "hard-missing") {
        this._applyHardMissingPlaybackState(_0x263c60, _0x3e12e2?.httpStatus);
        return false;
      }
      if (_0x214a65 === "aborted") {
        return false;
      }
      globalThis.window?.__runtimeCompareMark?.("source-video-playback:attach", {
        nodeId: this.id,
        sourceUrl: _0x263c60,
        playbackUrl: _0x3dcbb5
      });
      const _rendererMediaSlotToken = this._rendererMediaSlotToken;
      let _0x555bf9 = false;
      const _0x46d237 = () => {
        _0x555bf9 = this._armFirstVideoFramePresentation(_0x263c60, _rendererMediaSlotToken) || _0x555bf9;
      };
      const _0x11a98a = () => this._video === _0x420f84 && this._currentSrc === _0x263c60 && this._rendererMediaDeferred !== true && Number(this._playbackSourceToken || 0) === _0x138f9d;
      const _0x43acec = await attachMediaElementPlaybackSource(_0x420f84, _0x263c60, {
        playbackUrl: _0x3dcbb5,
        preload: preload,
        warmRanges: false,
        load: forPlayback || !forPlayback && !isDesktopRenderer(),
        onSourceAssigned: _0x46d237,
        shouldAssign: _0x11a98a
      });
      if (!_0x43acec || !_0x11a98a()) {
        return false;
      }
      if (!_0x555bf9) {
        _0x46d237();
      }
      return true;
    })();
    this._playbackSourcePromise = _0x1015f1;
    this._playbackSourcePromiseSource = _0x263c60;
    try {
      return await _0x1015f1;
    } finally {
      if (this._playbackSourcePromise === _0x1015f1) {
        this._playbackSourcePromise = null;
        this._playbackSourcePromiseSource = "";
      }
    }
  }
  _attachPlaybackRecovery(_0x382581 = "hover") {
    if (!this._video) {
      return null;
    }
    const _0x56286b = _0x382581 === "hover" || _0x382581 === "fullscreen";
    return attachVideoPlaybackRecovery(this._video, {
      label: this._getPlaybackLabel(_0x382581),
      ensureSrc: () => this._ensurePlaybackVideoSrc({
        forPlayback: true,
        preload: _0x382581 === "hover" ? "metadata" : "auto"
      }),
      minBufferAhead: _0x56286b ? 0.5 : undefined,
      readyTimeoutMs: _0x56286b ? 350 : undefined,
      recoveryDebounceMs: _0x56286b ? 150 : undefined,
      recoveryCooldownMs: _0x56286b ? 500 : undefined,
      shouldRecover: () => this._video?.isConnected !== false && (this._isHovered || this._isManualControl || !this._video?.paused)
    });
  }
  async _playVideoWithRecovery(_0x559b91, _0x5609cf) {
    return playSourceVideoWithFeedback(this, _0x559b91, _0x5609cf);
  }
  _loadVideo(_0x5db2cb, {
    forceCapturePreviewPromotion = false,
    resumePlaybackTime = null
  } = {}) {
    const _0x5a1401 = String(_0x5db2cb || "").trim();
    this._replacePendingPlaybackResume(_0x5a1401, resumePlaybackTime);
    const _0x417516 = String(this._currentSrc || "").trim();
    if (_0x5a1401 !== _0x417516) {
      clearSourceVideoPlaybackFeedback(this);
      this._playbackSourceToken = Number(this._playbackSourceToken || 0) + 1;
    }
    const _0x45eb34 = forceCapturePreviewPromotion === true || resolveGenerationUiState(this._data) === "success" && this._card?.classList?.contains?.("img-preview-loading") === true;
    if (forceCapturePreviewPromotion !== true && this._shouldKeepReadyCapturePreview(_0x5a1401)) {
      this._prepareRendererMediaSlotSource(_0x5a1401);
      this._applyVideoPoster(this._data);
      stopLoading(this._card);
      this._syncVideoElementFrameVisibility();
      return;
    }
    if (this._rendererMediaDeferred === true) {
      const _0x3eb045 = _0x5a1401 !== String(this._currentSrc || "").trim();
      this._currentSrc = _0x5a1401;
      this._prepareRendererMediaSlotSource(_0x5a1401);
      this._applyVideoPoster(this._data, {
        restoreNativePoster: !!_0x5a1401 && _0x3eb045
      });
      return;
    }
    this._setManualLoopPlayback(false);
    const _0x5ab11d = _0x5a1401 !== String(this._currentSrc || "").trim();
    const _0x439574 = this._applyVideoPoster(this._data, {
      restoreNativePoster: !!_0x5a1401 && _0x5ab11d
    });
    if (!_0x5a1401) {
      this._currentSrc = "";
      this._prepareRendererMediaSlotSource("");
      this._setRendererPlaybackPin(false);
      const shouldShowGenerationResultLoadingUi2 = shouldShowGenerationResultLoadingUi(this._data, {
        hasResult: false
      });
      if (this._idleVideoThumbCancel) {
        this._idleVideoThumbCancel();
        this._idleVideoThumbCancel = null;
      }
      this._loadVideoToken = null;
      this._releaseActiveCapturePreviewUrl();
      if (this._video) {
        this._video.onloadeddata = null;
        this._video.onerror = null;
        this._video.preload = "none";
        this._clearVideoElementSource({
          invalidateRendererSlot: false
        });
        this._video.style.display = "none";
      }
      this._setPosterFrameVisible(shouldShowGenerationResultLoadingUi2 && !!_0x439574);
      if (shouldShowGenerationResultLoadingUi2) {
        startLoading(this._card, {
          variant: "full"
        });
      } else {
        stopLoading(this._card);
      }
      if (this._hint) {
        this._hint.style.display = shouldShowGenerationResultLoadingUi2 ? "none" : "block";
      }
      this._syncPlaybackChromeVisibility({
        forceHidden: true
      });
      if (this._uploadBtn) {
        this._uploadBtn.disabled = shouldShowGenerationResultLoadingUi2;
      }
      return;
    }
    const _0x37b877 = this._getCapturePreviewUrl(this._data);
    if (_0x5a1401 === _0x37b877) {
      this._adoptCapturePreviewUrl(_0x5a1401);
    } else if (this._activeCapturePreviewUrl) {
      this._releaseActiveCapturePreviewUrl();
    }
    if (_0x5a1401 !== _0x37b877) {
      this._clearStoredCapturePreviewAfterSourcePromotion(_0x5a1401);
    }
    this._currentSrc = _0x5a1401;
    this._prepareRendererMediaSlotSource(_0x5a1401);
    const _0x2fd6b0 = !!this._video && !!isMediaElementPlaybackSource(this._video, _0x5a1401);
    if (_0x439574) {
      if (this._idleVideoThumbCancel) {
        this._idleVideoThumbCancel();
        this._idleVideoThumbCancel = null;
      }
      this._loadVideoToken = null;
      if (this._video) {
        this._video.onloadeddata = null;
        this._video.onerror = null;
        const videoCurrentSource = getVideoCurrentSource(this._video);
        if (videoCurrentSource && !isMediaElementPlaybackSource(this._video, _0x5a1401)) {
          this._clearVideoElementSource({
            load: false,
            invalidateRendererSlot: false
          });
        }
        this._video.preload = "none";
        this._syncVideoElementFrameVisibility({
          forceHidden: !_0x2fd6b0
        });
      }
      this._syncVideoDurationUi();
      if (!_0x45eb34 || this._card?.classList?.contains?.("img-preview-loading") !== true) {
        stopLoading(this._card);
      }
      this._syncPosterFrameVisibility(_0x2fd6b0 ? {} : {
        force: true
      });
      this._syncPlaybackChromeVisibility();
      if (this._hint) {
        this._hint.style.display = "block";
      }
      if (!_0x45eb34) {
        return;
      }
    }
    let _0x1719d7 = false;
    const _0x589b50 = () => {
      if (_0x1719d7 || this._currentSrc !== _0x5a1401) {
        return;
      }
      _0x1719d7 = true;
      this._clearMediaUnavailableAfterPlayback(_0x5a1401);
      if (this._activeCapturePreviewUrl && this._activeCapturePreviewUrl !== _0x5a1401) {
        this._releaseActiveCapturePreviewUrl();
      }
      this._syncPlaybackChromeVisibility();
      if (this._hint) {
        this._hint.style.display = "block";
      }
      this._maybeEnsureVideoThumb(this._data);
      const _rendererMediaSlotToken = this._rendererMediaSlotToken;
      if (!this._armFirstVideoFramePresentation(_0x5a1401, _rendererMediaSlotToken)) {
        stopLoading(this._card);
      }
      this._nudgePausedVideoForFirstFrame(_0x5a1401);
      this._syncPosterFrameVisibility();
    };
    if (!_0x45eb34) {
      this._loadVideoToken = null;
      if (this._video && getVideoCurrentSource(this._video) && !_0x2fd6b0) {
        this._clearVideoElementSource();
      }
      if (this._video) {
        this._video.onloadeddata = _0x589b50;
        this._video.onerror = () => {
          if (this._currentSrc === _0x5a1401) {
            stopLoading(this._card);
          }
        };
        this._video.preload = "none";
        this._syncVideoElementFrameVisibility({
          forceHidden: !_0x2fd6b0
        });
      }
      this._syncPosterFrameVisibility(_0x2fd6b0 ? {} : {
        force: !!_0x439574
      });
      this._syncPlaybackChromeVisibility();
      if (this._hint) {
        this._hint.style.display = "block";
      }
      stopLoading(this._card);
      this._scheduleMaybeEnsureVideoThumb();
      this._attachPlaybackRecovery();
      return;
    }
    const _0x3a7b43 = this._ensureVideoElement();
    if (!_0x3a7b43) {
      stopLoading(this._card);
      return;
    }
    _0x3a7b43.onloadeddata = _0x589b50;
    _0x3a7b43.onerror = () => {
      if (this._currentSrc === _0x5a1401) {
        stopLoading(this._card);
      }
    };
    startLoading(this._card, {
      variant: "full"
    });
    _0x3a7b43.style.display = "block";
    this._syncVideoElementFrameVisibility();
    if (_0x439574) {
      this._syncPosterFrameVisibility({
        force: true
      });
      this._syncPlaybackChromeVisibility();
    } else {
      this._setPosterFrameVisible(false);
      this._syncPlaybackChromeVisibility({
        forceHidden: true
      });
    }
    const _0x3891df = {};
    this._loadVideoToken = _0x3891df;
    const _0x58adaa = () => {
      if (!this._video || this._loadVideoToken !== _0x3891df || this._currentSrc !== _0x5a1401) {
        return;
      }
      this._video.preload = "auto";
      if (!_0x439574 && !isDesktopRenderer()) {
        this._video.src = _0x5a1401;
        this._armFirstVideoFramePresentation(_0x5a1401, this._rendererMediaSlotToken);
        try {
          this._video.load?.();
        } catch {}
        if (Number(this._video.readyState || 0) >= 2) {
          _0x589b50();
        }
        return;
      }
      if (!_0x439574) {
        const _rendererMediaSlotToken = this._rendererMediaSlotToken;
        let _0x4dd607 = false;
        const _0x25cc3b = () => {
          _0x4dd607 = this._armFirstVideoFramePresentation(_0x5a1401, _rendererMediaSlotToken) || _0x4dd607;
        };
        const _0xa88d6e = Number(this._playbackSourceToken || 0);
        const _video = this._video;
        const _0x23c952 = () => this._video === _video && this._loadVideoToken === _0x3891df && this._currentSrc === _0x5a1401 && this._rendererMediaDeferred !== true && Number(this._playbackSourceToken || 0) === _0xa88d6e;
        attachMediaElementPlaybackSource(_video, _0x5a1401, {
          preload: "auto",
          warmRanges: false,
          load: true,
          onSourceAssigned: _0x25cc3b,
          shouldAssign: _0x23c952
        }).then(_0x5c455b => {
          if (!_0x5c455b || !_0x23c952()) {
            return;
          }
          if (!_0x4dd607) {
            _0x25cc3b();
          }
          if (this._video && this._loadVideoToken === _0x3891df && this._currentSrc === _0x5a1401 && Number(this._video.readyState || 0) >= 2) {
            _0x589b50();
          }
        }).catch(() => {
          if (this._currentSrc === _0x5a1401) {
            stopLoading(this._card);
          }
        });
        return;
      }
      this._ensurePlaybackVideoSrc({
        forPlayback: true
      }).then(() => {
        if (this._video && this._loadVideoToken === _0x3891df && this._currentSrc === _0x5a1401 && Number(this._video.readyState || 0) >= 2) {
          _0x589b50();
        }
      }).catch(() => {
        if (this._currentSrc === _0x5a1401) {
          stopLoading(this._card);
        }
      });
    };
    _0x58adaa();
    this._attachPlaybackRecovery();
    if (this._hint) {
      this._hint.style.display = "block";
    }
  }
  _fmt(_0x3928cd) {
    if (!_0x3928cd || isNaN(_0x3928cd)) {
      return "0:00";
    }
    return Math.floor(_0x3928cd / 60) + ":" + String(Math.floor(_0x3928cd % 60)).padStart(2, "0");
  }
  _getNodeDuration(_0x1b9975 = this._data) {
    const _0x587012 = Number(_0x1b9975?.videoDuration || _0x1b9975?.duration || 0);
    if (Number.isFinite(_0x587012) && _0x587012 > 0) {
      return _0x587012;
    }
    const _0x1d4058 = Number(_0x1b9975?.videoFrameCount || _0x1b9975?.frameCount || 0);
    const _0x3cd421 = Number(_0x1b9975?.videoFps || _0x1b9975?.fps || 0);
    if (Number.isFinite(_0x1d4058) && _0x1d4058 > 0 && Number.isFinite(_0x3cd421) && _0x3cd421 > 0) {
      return _0x1d4058 / _0x3cd421;
    }
    return 0;
  }
  _syncVideoDurationUi() {
    if (!this._timeTotal) {
      return;
    }
    const _0x5ee6a9 = this._getBaseDuration() || this._getNodeDuration(this._data);
    if (!_0x5ee6a9 || !Number.isFinite(_0x5ee6a9)) {
      this._timeTotal.textContent = "0:00";
      return;
    }
    const _0x2449c0 = this._getClipRange(_0x5ee6a9);
    const _0x4283cd = _0x2449c0.active ? Math.max(0, _0x2449c0.end - _0x2449c0.start) : _0x5ee6a9;
    if (!_0x4283cd || !Number.isFinite(_0x4283cd)) {
      this._timeTotal.textContent = "0:00";
      return;
    }
    this._timeTotal.textContent = this._fmt(_0x4283cd);
  }
  _setCenterIndicatorIcon(_0x574c70) {
    if (!this._indicatorInner) {
      return;
    }
    const elementNS = document.createElementNS("http://www.w3.org/2000/svg", "svg");
    elementNS.setAttribute("width", "28");
    elementNS.setAttribute("height", "28");
    elementNS.setAttribute("viewBox", "0 0 24 24");
    elementNS.setAttribute("fill", "currentColor");
    elementNS.style.color = "var(--canvas-white)";
    if (_0x574c70 === "play") {
      elementNS.innerHTML = "<polygon points=\"6 4 20 12 6 20 6 4\"></polygon>";
    } else {
      elementNS.innerHTML = "<rect x=\"6\" y=\"5\" width=\"4\" height=\"14\" rx=\"1\"></rect><rect x=\"14\" y=\"5\" width=\"4\" height=\"14\" rx=\"1\"></rect>";
    }
    this._indicatorInner.innerHTML = "";
    this._indicatorInner.appendChild(elementNS);
  }
  _showPausedCenterIndicator() {
    if (!this._indicatorInner) {
      return;
    }
    if (this._centerIndicatorTimer) {
      clearTimeout(this._centerIndicatorTimer);
      this._centerIndicatorTimer = null;
    }
    this._setCenterIndicatorIcon("play");
    this._indicatorInner.style.opacity = "1";
    this._indicatorInner.style.transform = "scale(1)";
  }
  _hideCenterIndicator() {
    if (!this._indicatorInner) {
      return;
    }
    if (this._centerIndicatorTimer) {
      clearTimeout(this._centerIndicatorTimer);
      this._centerIndicatorTimer = null;
    }
    this._indicatorInner.style.opacity = "0";
    this._indicatorInner.style.transform = "scale(0.92)";
  }
  _flashCenterIndicator(_0x283fe0) {
    if (!this._indicatorInner) {
      return;
    }
    if (this._centerIndicatorTimer) {
      clearTimeout(this._centerIndicatorTimer);
      this._centerIndicatorTimer = null;
    }
    this._setCenterIndicatorIcon(_0x283fe0);
    this._indicatorInner.style.opacity = "1";
    this._indicatorInner.style.transform = "scale(1)";
    this._centerIndicatorTimer = setTimeout(() => {
      if (!this._indicatorInner) {
        return;
      }
      if (_0x283fe0 === "pause") {
        this._showPausedCenterIndicator();
      } else {
        this._hideCenterIndicator();
      }
      this._centerIndicatorTimer = null;
    }, 520);
  }
  _updatePlayIcon(_0x5a6c4c) {
    if (!this._playBtn) {
      return;
    }
    const _0x4af343 = _0x5a6c4c ? "paused" : "playing";
    const _0x421539 = sourceVideoText(_0x5a6c4c ? "controls.playLoopHint" : "controls.pause");
    if (this._playIconButtonEl === this._playBtn && this._playIconState === _0x4af343 && this._playBtn.dataset?.tooltip === _0x421539) {
      return;
    }
    this._playIconButtonEl = this._playBtn;
    this._playIconState = _0x4af343;
    this._playBtn.dataset.tooltip = _0x421539;
    this._playBtn.setAttribute?.("aria-label", _0x421539);
    this._playBtn.replaceChildren();
    const _0x5ca423 = "http://www.w3.org/2000/svg";
    const elementNS = document.createElementNS(_0x5ca423, "svg");
    elementNS.setAttribute("width", "16");
    elementNS.setAttribute("height", "16");
    elementNS.setAttribute("viewBox", "0 0 24 24");
    elementNS.setAttribute("fill", "currentColor");
    if (_0x5a6c4c) {
      const elementNS2 = document.createElementNS(_0x5ca423, "polygon");
      elementNS2.setAttribute("points", "5 3 19 12 5 21 5 3");
      elementNS.appendChild(elementNS2);
    } else {
      const elementNS2 = document.createElementNS(_0x5ca423, "rect");
      elementNS2.setAttribute("x", "6");
      elementNS2.setAttribute("y", "4");
      elementNS2.setAttribute("width", "4");
      elementNS2.setAttribute("height", "16");
      const elementNS3 = document.createElementNS(_0x5ca423, "rect");
      elementNS3.setAttribute("x", "14");
      elementNS3.setAttribute("y", "4");
      elementNS3.setAttribute("width", "4");
      elementNS3.setAttribute("height", "16");
      elementNS.appendChild(elementNS2);
      elementNS.appendChild(elementNS3);
    }
    this._playBtn.appendChild(elementNS);
  }
  async _captureFrame() {
    const _0x24a683 = await this._ensurePlaybackVideoSrc();
    if (!_0x24a683 || !this._video) {
      return;
    }
    await extractCurrentVideoFrameToImageNode({
      videoEl: this._video,
      anchorNodeId: this.id,
      fallbackDurationSec: this._getBaseDuration(),
      onMissingMetadata: _0xf59543 => this._maybeFetchVideoMeta(_0xf59543),
      logPrefix: "[SourceVideoNode]"
    });
  }
  _computeGenerationDuration(_0x5294d3 = this._data) {
    if (!_0x5294d3) {
      return 0;
    }
    if (typeof _0x5294d3.generationDuration === "number") {
      return _0x5294d3.generationDuration;
    }
    const _0x1b29a0 = Number(_0x5294d3.generationStartTime || 0);
    if (!Number.isFinite(_0x1b29a0) || _0x1b29a0 <= 0) {
      return 0;
    }
    return Math.max(0, Date.now() - _0x1b29a0);
  }
  _isRunningHubRecoverableTask(_0x41671c = this._data) {
    if (!_0x41671c || typeof _0x41671c !== "object") {
      return false;
    }
    const _0x24d605 = String(_0x41671c.rhTaskId || "").trim();
    if (!_0x24d605) {
      return false;
    }
    const _0x1313b3 = String(_0x41671c.rhTaskStatus || "").trim().toLowerCase();
    if (["success", "idle", "cancelled"].includes(_0x1313b3) || _0x1313b3 === "failed" && !isFailedVideoOutputLocalization(_0x41671c)) {
      return false;
    }
    return isRunningHubVideoTask(_0x41671c);
  }
  _syncRunningHubVideoTaskState(_0x3bb65a = this._data) {
    if (!_0x3bb65a || typeof _0x3bb65a !== "object") {
      return false;
    }
    const runningHubVideoTerminalStatePatch = buildRunningHubVideoTerminalStatePatch(_0x3bb65a, _0x3bb65a.rhTaskStatus, this._computeGenerationDuration(_0x3bb65a));
    if (!runningHubVideoTerminalStatePatch) {
      return false;
    }
    AppStoreDefault.updateNodeData(this.id, runningHubVideoTerminalStatePatch);
    return true;
  }
  _isAsyncRecoverableTask(_0x23db03 = this._data) {
    if (!_0x23db03 || typeof _0x23db03 !== "object") {
      return false;
    }
    const _0x9ba3e8 = String(_0x23db03.asyncTaskId || "").trim();
    if (!_0x9ba3e8) {
      return false;
    }
    const _0x5bbdff = String(_0x23db03.asyncTaskProvider || _0x23db03.provider || "").trim().toLowerCase();
    if (!_0x5bbdff || _0x5bbdff === "runninghubwf" || _0x5bbdff === "dreamina" || _0x5bbdff === "runninghub" && !isFailedVideoOutputLocalization(_0x23db03)) {
      return false;
    }
    const _0x17c8a7 = String(_0x23db03.asyncTaskKind || "").trim().toLowerCase();
    if (_0x17c8a7 && _0x17c8a7 !== "video") {
      return false;
    }
    const _0x289bdc = String(_0x23db03.asyncTaskStatus || "").trim().toLowerCase();
    if (["success", "idle", "cancelled"].includes(_0x289bdc) || _0x289bdc === "failed" && !isFailedVideoOutputLocalization(_0x23db03)) {
      return false;
    }
    return true;
  }
  _stopRunningHubRecovery(_0x5e3760 = true) {
    try {
      this._rhResumeAbortController?.abort?.();
    } catch {}
    this._rhResumeAbortController = null;
    this._rhResumePromise = null;
    this._rhResumeTaskId = "";
    if (!_0x5e3760) {
      return;
    }
    const _0x1af8ba = AppStoreDefault.getStateRaw().nodes?.[this.id];
    if (!_0x1af8ba || _0x1af8ba.rhTaskRecovering !== true) {
      return;
    }
    AppStoreDefault.updateNodeData(this.id, {
      rhTaskRecovering: false
    });
  }
  _stopAsyncRecovery(_0x40cb3e = true) {
    try {
      this._asyncResumeAbortController?.abort?.();
    } catch {}
    this._asyncResumeAbortController = null;
    this._asyncResumePromise = null;
    this._asyncResumeTaskId = "";
    if (!_0x40cb3e) {
      return;
    }
    const _0x424023 = AppStoreDefault.getStateRaw().nodes?.[this.id];
    if (!_0x424023 || _0x424023.asyncTaskRecovering !== true) {
      return;
    }
    AppStoreDefault.updateNodeData(this.id, {
      asyncTaskRecovering: false
    });
  }
  _extractFirstVideoUrl(_0x4931f9) {
    const set = new Set();
    const _0x1e42f0 = _0x35b571 => {
      if (_0x35b571 == null) {
        return "";
      }
      if (typeof _0x35b571 === "string") {
        const _0x5a74c3 = _0x35b571.trim();
        if (!_0x5a74c3) {
          return "";
        }
        if (_0x5a74c3.startsWith("http://") || _0x5a74c3.startsWith("https://") || _0x5a74c3.startsWith("/")) {
          return _0x5a74c3;
        }
        if (_0x5a74c3.startsWith("{") || _0x5a74c3.startsWith("[")) {
          try {
            return _0x1e42f0(JSON.parse(_0x5a74c3));
          } catch {
            return "";
          }
        }
        const _0x14ba80 = _0x5a74c3.match(/https?:\/\/[^\s"'<>]+/);
        if (_0x14ba80 && _0x14ba80[0]) {
          return _0x14ba80[0];
        } else {
          return "";
        }
      }
      if (typeof _0x35b571 !== "object") {
        return "";
      }
      if (set.has(_0x35b571)) {
        return "";
      }
      set.add(_0x35b571);
      if (Array.isArray(_0x35b571)) {
        for (const _0x1b3367 of _0x35b571) {
          const _0x1120d0 = _0x1e42f0(_0x1b3367);
          if (_0x1120d0) {
            return _0x1120d0;
          }
        }
        return "";
      }
      const _0x2415c2 = ["url", "videoUrl", "video_url", "fileUrl", "file_url", "download_url", "output", "result", "data", "results", "outputs"];
      for (const _0x195caa of _0x2415c2) {
        const _0x2ff3e7 = _0x1e42f0(_0x35b571[_0x195caa]);
        if (_0x2ff3e7) {
          return _0x2ff3e7;
        }
      }
      return "";
    };
    return _0x1e42f0(_0x4931f9);
  }
  _toLocalPathIfSameOrigin(_0x4b3989) {
    return urlToLocalPath(_0x4b3989);
  }
  async _saveVideoToOutput(_0x12316e) {
    const _0x12932d = String(_0x12316e || "").trim();
    const _0x67827 = this._toLocalPathIfSameOrigin(_0x12932d);
    if (_0x67827) {
      return _0x67827;
    }
    if (!isClientFetchableMediaUrl(_0x12932d)) {
      return "";
    }
    let _0x4f877a = "";
    try {
      const abortController = new AbortController();
      const _0x4e7328 = setTimeout(() => abortController.abort(), 120000);
      let _0x5860b1 = null;
      try {
        _0x5860b1 = await fetchRemoteBlob(_0x12932d, {
          signal: abortController.signal
        });
      } finally {
        clearTimeout(_0x4e7328);
      }
      const _0x7dbe23 = await saveOutputToServer(_0x5860b1, {
        ext: "mp4"
      });
      if (_0x7dbe23?.success) {
        _0x4f877a = pickResultLocalPath(_0x7dbe23);
      }
    } catch (error_2848a0) {
      const _0x4c6afe = error_2848a0 instanceof Error ? error_2848a0.message : String(error_2848a0 || "");
      const _0x4d8417 = _0x4c6afe.includes("Failed to fetch") || _0x4c6afe.includes("NetworkError") || _0x4c6afe.toLowerCase().includes("cors");
      if (_0x4d8417 && /^https?:\/\//i.test(_0x12932d)) {
        const _0x232d1f = await saveOutputFromUrlToServer({
          url: _0x12932d,
          ext: "mp4"
        });
        _0x4f877a = pickResultLocalPath(_0x232d1f);
      }
    }
    return _0x4f877a;
  }
  async _buildRecoveredVideoResultPatch(_0x1749ad) {
    let canvasLocalVideoFields = buildCanvasLocalVideoFields(_0x1749ad);
    if (canvasLocalVideoFields.src && canvasLocalVideoFields.localPath) {
      return canvasLocalVideoFields;
    }
    const _0x25d036 = this._extractFirstVideoUrl(_0x1749ad);
    if (!_0x25d036) {
      throw new Error(sourceVideoText("recovery.noOutputVideoUrl"));
    }
    const _0x1d082c = this._toLocalPathIfSameOrigin(_0x25d036) || (await this._saveVideoToOutput(_0x25d036));
    canvasLocalVideoFields = buildCanvasLocalVideoFields({
      localPath: _0x1d082c,
      videoUrl: _0x25d036
    });
    if (!canvasLocalVideoFields.src || !canvasLocalVideoFields.localPath) {
      throw new Error(sourceVideoText("recovery.noOutputVideoUrl"));
    }
    return canvasLocalVideoFields;
  }
  _resolveAsyncResumePayload(payload) {
    return {
      model: String(payload?.model || "").trim(),
      provider: String(payload?.asyncTaskProvider || payload?.provider || "").trim()
    };
  }
  _maybeResumeRunningHubTask() {
    const _data = AppStoreDefault.getStateRaw().nodes?.[this.id] || this._data;
    if (!this._isRunningHubRecoverableTask(_data)) {
      this._stopRunningHubRecovery(true);
      return;
    }
    const _0x2468e5 = String(_data?.rhTaskId || "").trim();
    if (!_0x2468e5) {
      return;
    }
    if (this._rhResumePromise && this._rhResumeTaskId === _0x2468e5) {
      return;
    }
    if (isFailedVideoOutputLocalization(_data)) {
      this._failedOutputRecoveryAttempts ||= new Set();
      const attemptKey = `workflow:${_0x2468e5}`;
      if (this._failedOutputRecoveryAttempts.has(attemptKey)) {
        return;
      }
      this._failedOutputRecoveryAttempts.add(attemptKey);
    }
    const _0x79f5bd = Number(_data?.rhTaskStartedAt || _data?.generationStartTime || 0) || Date.now();
    const _0x4d8575 = String(_data?.model || "").trim().toLowerCase();
    const _0x5c66e0 = _data?.rhTaskUseOpenapiQuery === true;
    const videoMattingModelId = getVideoMattingModelId();
    const _0x56a7b2 = _0x4d8575 === videoMattingModelId;
    const _0x14f97f = String(_data?.taskProviderProfileId || _data?.providerProfileId || _data?.rhProviderProfileId || "").trim();
    const _0xdcaba6 = {
      provider: _0x56a7b2 ? "runninghubwf" : String(_data?.provider || "runninghubwf").trim() || "runninghubwf",
      model: _0x56a7b2 ? videoMattingModelId : String(_data?.model || "").trim(),
      ...(_0x14f97f ? {
        providerProfileId: _0x14f97f,
        rhProviderProfileId: _0x14f97f
      } : {})
    };
    const _0x29450a = typeof this._resumeRunningHubTaskPoller === "function" ? this._resumeRunningHubTaskPoller : null;
    const abortController = new AbortController();
    this._rhResumeAbortController = abortController;
    this._rhResumeTaskId = _0x2468e5;
    const _0x4460d1 = (async () => {
      try {
        const response_3d53a1 = await resumeTask({
          sourceNodeId: this.id,
          targetNodeId: this.id,
          trigger: "node",
          taskType: "video-generation",
          provider: _0xdcaba6.provider || _data?.provider || "runninghubwf",
          adapterType: "workflow",
          modelId: _0xdcaba6.model || _data?.model || "",
          executionId: "runninghub.source-video." + (_0xdcaba6.model || _data?.model || "workflow"),
          payload: _0xdcaba6,
          taskId: _0x2468e5,
          cancellable: false,
          resumable: true,
          pauseOnAbort: true,
          startBuilder: () => ({
            rhTaskStatus: String(_data?.rhTaskStatus || "").trim().toLowerCase() === "pending" ? "pending" : "running",
            rhTaskUseOpenapiQuery: _0x5c66e0
          }),
          poll: async () => {
            if (_0x29450a) {
              return _0x29450a(_0x2468e5, _data, {
                signal: abortController.signal,
                payload: _0xdcaba6,
                useOpenapiQuery: _0x5c66e0
              });
            }
            if (_0x56a7b2) {
              return resumeRunningHubVideoTask(_0x2468e5, _0xdcaba6, {
                signal: abortController.signal,
                useOpenapiQuery: _0x5c66e0
              });
            }
            await ensureConfig();
            const providerConfig = getProviderConfig(_0xdcaba6.providerProfileId || "runninghubwf");
            const _0x5aa9a5 = String(providerConfig?.apiKey || "").trim();
            if (!_0x5aa9a5) {
              throw new Error(sourceVideoText("recovery.runninghubApiKeyMissing"));
            }
            return resumeRunninghubWorkflowTask({
              apiKey: _0x5aa9a5,
              taskId: _0x2468e5,
              providerProfileId: _0xdcaba6.providerProfileId,
              runningHubApiUrl: providerConfig?.apiUrl
            }, {
              signal: abortController.signal,
              useOpenapiQuery: _0x5c66e0
            });
          },
          resultBuilder: async _0x38fc90 => {
            const _0x3ecbc8 = AppStoreDefault.getState().nodes?.[this.id] || {};
            const runningHubVideoStatusName = resolveRunningHubVideoStatusName(_0x3ecbc8, "success") || (_0x3ecbc8?.name?.includes(sourceVideoText("result.hdVideo")) ? sourceVideoText("result.hdVideo") : _0x3ecbc8?.name || sourceVideoText("result.defaultName"));
            return {
              ...(await this._buildRecoveredVideoResultPatch(_0x38fc90)),
              name: runningHubVideoStatusName,
              generationDuration: this._computeGenerationDuration(_0x3ecbc8)
            };
          },
          failureBuilder: (_0x2d6ea3, _0x1952d9) => {
            const _0x4904c2 = _0x2d6ea3 instanceof Error ? _0x2d6ea3.message : String(_0x2d6ea3 || sourceVideoText("recovery.taskFailed"));
            const _0x1389f2 = AppStoreDefault.getState().nodes?.[this.id] || {};
            const runningHubVideoTerminalStatePatch = buildRunningHubVideoTerminalStatePatch(_0x1389f2, "failed", this._computeGenerationDuration(_0x1389f2)) || {};
            const generationDuration = runningHubVideoTerminalStatePatch.generationDuration ?? this._computeGenerationDuration(_0x1389f2);
            return {
              ...buildSourceVideoRecoveryFailurePatch(_0x1389f2, {
                error: _0x4904c2,
                startedAt: _0x1952d9.startedAt,
                duration: generationDuration
              }),
              ...runningHubVideoTerminalStatePatch,
              generationDuration: generationDuration
            };
          },
          parseError: _0x16e456 => _0x16e456 instanceof Error ? _0x16e456.message : String(_0x16e456 || sourceVideoText("recovery.taskFailed"))
        }, {
          store: AppStoreDefault,
          startedAt: _0x79f5bd,
          abortController: abortController
        });
        if (response_3d53a1.status === "success") {
          window._triggerLocalCacheSave?.();
        }
      } catch (error_5b8c7d) {
        if (abortController.signal.aborted || String(error_5b8c7d?.message || "") === "CANCELLED") {
          return;
        }
        const _0x2830d2 = error_5b8c7d instanceof Error ? error_5b8c7d.message : String(error_5b8c7d || sourceVideoText("recovery.taskFailed"));
        const _0x47ee99 = AppStoreDefault.getState().nodes?.[this.id];
        if (!_0x47ee99) {
          return;
        }
        const runningHubVideoTerminalStatePatch = buildRunningHubVideoTerminalStatePatch(_0x47ee99, "failed", this._computeGenerationDuration(_0x47ee99)) || {};
        AppStoreDefault.updateNodeData(this.id, {
          ...buildSourceVideoRecoveryFailurePatch(_0x47ee99, {
            error: _0x2830d2,
            startedAt: _0x79f5bd,
            duration: runningHubVideoTerminalStatePatch.generationDuration ?? this._computeGenerationDuration(_0x47ee99)
          }),
          ...runningHubVideoTerminalStatePatch,
          isGenerating: false,
          generationDuration: runningHubVideoTerminalStatePatch.generationDuration ?? this._computeGenerationDuration(_0x47ee99),
          rhTaskStatus: "failed",
          rhTaskRecovering: false
        });
      } finally {
        if (this._rhResumeAbortController === abortController) {
          this._rhResumeAbortController = null;
        }
        if (this._rhResumeTaskId === _0x2468e5) {
          this._rhResumeTaskId = "";
        }
        this._rhResumePromise = null;
      }
    })();
    this._rhResumePromise = _0x4460d1;
  }
  _maybeResumeAsyncTask() {
    const _data = AppStoreDefault.getStateRaw().nodes?.[this.id] || this._data;
    if (!this._isAsyncRecoverableTask(_data)) {
      this._stopAsyncRecovery(true);
      return;
    }
    const _0x59d516 = String(_data?.asyncTaskId || "").trim();
    if (!_0x59d516) {
      return;
    }
    if (this._asyncResumePromise && this._asyncResumeTaskId === _0x59d516) {
      return;
    }
    if (isFailedVideoOutputLocalization(_data)) {
      this._failedOutputRecoveryAttempts ||= new Set();
      const attemptKey = `async:${_0x59d516}`;
      if (this._failedOutputRecoveryAttempts.has(attemptKey)) {
        return;
      }
      this._failedOutputRecoveryAttempts.add(attemptKey);
    }
    const _0x1f9c35 = Number(_data?.asyncTaskStartedAt || _data?.generationStartTime || 0) || Date.now();
    const _0x289318 = this._resolveAsyncResumePayload(_data);
    const _0x59e1c0 = String(_0x289318.provider || _data?.asyncTaskProvider || _data?.provider || "").trim().toLowerCase();
    const _0x35eae4 = typeof this._resumeAsyncTaskPoller === "function" ? this._resumeAsyncTaskPoller : resumeAsyncVideoTask;
    const abortController = new AbortController();
    this._asyncResumeAbortController = abortController;
    this._asyncResumeTaskId = _0x59d516;
    const _0x355b64 = (async () => {
      try {
        const response_c62a05 = await resumeTask({
          sourceNodeId: this.id,
          targetNodeId: this.id,
          trigger: "node",
          taskType: "video-generation",
          provider: _0x59e1c0 || _0x289318.provider || _data?.provider || "",
          adapterType: "modelApi",
          modelId: _0x289318.model || _data?.model || "",
          executionId: (_0x59e1c0 || _0x289318.provider || "model") + ".source-video.async",
          payload: _0x289318,
          taskId: _0x59d516,
          async: true,
          cancellable: false,
          resumable: true,
          pauseOnAbort: true,
          startBuilder: () => ({
            asyncTaskProvider: _0x59e1c0,
            asyncTaskKind: "video",
            asyncTaskStatus: String(_data?.asyncTaskStatus || "").trim().toLowerCase() === "pending" ? "pending" : "running"
          }),
          poll: async () => _0x35eae4(_0x59d516, _0x289318, {
            signal: abortController.signal
          }),
          resultBuilder: async _0x2f0331 => {
            const _0x1e02d4 = AppStoreDefault.getState().nodes?.[this.id] || {};
            return {
              ...(await this._buildRecoveredVideoResultPatch(_0x2f0331)),
              name: _0x1e02d4?.name?.includes(sourceVideoText("result.hdVideo")) ? sourceVideoText("result.hdVideo") : _0x1e02d4?.name || sourceVideoText("result.defaultName"),
              generationDuration: this._computeGenerationDuration(_0x1e02d4)
            };
          },
          failureBuilder: (_0x667220, _0x102d04) => {
            const _0x4602bf = _0x667220 instanceof Error ? _0x667220.message : String(_0x667220 || sourceVideoText("recovery.taskFailed"));
            const _0xeba1bb = AppStoreDefault.getState().nodes?.[this.id] || {};
            return buildSourceVideoRecoveryFailurePatch(_0xeba1bb, {
              error: _0x4602bf,
              startedAt: _0x102d04.startedAt,
              duration: this._computeGenerationDuration(_0xeba1bb)
            });
          },
          parseError: _0x17cd9c => _0x17cd9c instanceof Error ? _0x17cd9c.message : String(_0x17cd9c || sourceVideoText("recovery.taskFailed"))
        }, {
          store: AppStoreDefault,
          startedAt: _0x1f9c35,
          abortController: abortController
        });
        if (response_c62a05.status === "success") {
          window._triggerLocalCacheSave?.();
        }
      } catch (error_f0728) {
        if (abortController.signal.aborted || String(error_f0728?.message || "") === "CANCELLED" || error_f0728?.name === "AbortError") {
          return;
        }
        const _0x5b11ca = error_f0728 instanceof Error ? error_f0728.message : String(error_f0728 || sourceVideoText("recovery.taskFailed"));
        const _0x280ad0 = AppStoreDefault.getState().nodes?.[this.id];
        if (!_0x280ad0) {
          return;
        }
        AppStoreDefault.updateNodeData(this.id, {
          ...buildSourceVideoRecoveryFailurePatch(_0x280ad0, {
            error: _0x5b11ca,
            startedAt: _0x1f9c35,
            duration: this._computeGenerationDuration(_0x280ad0)
          }),
          isGenerating: false,
          asyncTaskStatus: "failed",
          asyncTaskRecovering: false
        });
      } finally {
        if (this._asyncResumeAbortController === abortController) {
          this._asyncResumeAbortController = null;
        }
        if (this._asyncResumeTaskId === _0x59d516) {
          this._asyncResumeTaskId = "";
        }
        this._asyncResumePromise = null;
      }
    })();
    this._asyncResumePromise = _0x355b64;
  }
  update(_0x7b2705) {
    const videoNodeUpdatePerf = createVideoNodeUpdatePerf();
    this._data = _0x7b2705;
    if (this._syncRunningHubVideoTaskState(_0x7b2705)) {
      this._data = AppStoreDefault.getState().nodes?.[this.id] || _0x7b2705;
      _0x7b2705 = this._data;
    }
    this._syncMutedStateFromData(_0x7b2705);
    this._syncVideoDurationUi();
    videoNodeUpdatePerf?.mark("task-muted-state");
    const _0x36703e = this._resolveVideoSrc(_0x7b2705);
    videoNodeUpdatePerf?.mark("resolve-source");
    const shouldShowGenerationResultLoadingUi2 = shouldShowGenerationResultLoadingUi(_0x7b2705, {
      hasResult: !!_0x36703e
    });
    if (shouldShowGenerationResultLoadingUi2) {
      startLoading(this._card, {
        variant: "full"
      });
      if (this._hint) {
        this._hint.style.display = "none";
      }
      if (this._uploadBtn) {
        this._uploadBtn.disabled = true;
      }
    } else if (isTaskTerminal(_0x7b2705)) {
      if (!_0x36703e) {
        stopLoading(this._card);
      }
      if (this._uploadBtn) {
        this._uploadBtn.disabled = false;
      }
    } else {
      if (this._uploadBtn) {
        this._uploadBtn.disabled = false;
      }
      if (!_0x36703e) {
        stopLoading(this._card);
      }
    }
    videoNodeUpdatePerf?.mark("loading-ui");
    const sourceVideoPosterSrc = resolveSourceVideoPosterSrc(_0x7b2705);
    const _0x344502 = sourceVideoPosterSrc !== this._lastPosterSrc;
    if (this._rendererMediaDeferred === true) {
      this._currentSrc = _0x36703e || "";
      if (this._video) {
        this._video.preload = "none";
        this._clearVideoElementSource({
          load: false
        });
      }
      if (_0x344502 || sourceVideoPosterSrc) {
        this._applyVideoPoster(_0x7b2705);
      } else {
        this._setPosterFrameVisible(false);
      }
      videoNodeUpdatePerf?.mark("deferred-poster");
      if (this._rendererDetailsDeferred !== true && hasSourceVideoRecoveryWork(_0x7b2705)) {
        this._maybeResumeRunningHubTask();
        this._maybeResumeAsyncTask();
      }
      videoNodeUpdatePerf?.mark("deferred-task-resume");
      if (this._label && _0x7b2705.name && document.activeElement !== this._label && this._label.textContent !== _0x7b2705.name) {
        this._label.textContent = _0x7b2705.name;
      }
      this._syncGenerationFailureUi(_0x7b2705);
      videoNodeUpdatePerf?.mark("label");
      this._lastUpdatePerfBreakdown = videoNodeUpdatePerf?.finish() || null;
      return;
    }
    this._requestVisibleProxyMigration();
    videoNodeUpdatePerf?.mark("proxy-migration");
    const _0x1094bc = String(_0x36703e || "").trim() !== String(this._currentSrc || "").trim();
    const _0x2193f5 = _0x1094bc && (this._shouldDeferActivePlaybackSourceChange(_0x36703e) || this._shouldKeepReadyCapturePreview(_0x36703e));
    if (!_0x1094bc && this._hasPendingPlaybackSource === true) {
      this._clearPendingPlaybackSource();
    }
    if (_0x2193f5) {
      this._setPendingPlaybackSource(_0x36703e);
    } else if (_0x1094bc) {
      this._clearPendingPlaybackSource();
      this._loadVideo(_0x36703e || "");
    } else if (_0x36703e && _0x344502 && (!this._video || this._video.paused) && !this._isVideoFrameReadyToShow()) {
      this._loadVideo(_0x36703e);
    } else if (_0x344502) {
      this._applyVideoPoster(_0x7b2705);
    }
    videoNodeUpdatePerf?.mark("media-poster");
    this._maybeFetchVideoMeta(_0x7b2705);
    if (hasSourceVideoRecoveryWork(_0x7b2705)) {
      this._maybeResumeRunningHubTask();
      this._maybeResumeAsyncTask();
    }
    videoNodeUpdatePerf?.mark("meta-task-resume");
    if (this._label && _0x7b2705.name && document.activeElement !== this._label && this._label.textContent !== _0x7b2705.name) {
      this._label.textContent = _0x7b2705.name;
    }
    this._syncGenerationFailureUi(_0x7b2705);
    videoNodeUpdatePerf?.mark("label");
    this._lastUpdatePerfBreakdown = videoNodeUpdatePerf?.finish() || null;
  }
  unmount() {
    clearSourceVideoPlaybackFeedback(this);
    this._canonicalAssetImportDisposed = true;
    this._progressDragSession?.dispose?.();
    this._progressDragSession = null;
    if (this._bar?.dataset) {
      this._bar.dataset.dragging = "false";
    }
    this._isSeeking = false;
    this._seekToken = Number(this._seekToken || 0) + 1;
    this._invalidateCanonicalAssetImportRetry();
    this._clearPendingPlaybackSource();
    this._invalidatePendingPlaybackResume();
    this._metaFetchToken = Number(this._metaFetchToken || 0) + 1;
    this._playbackSourceToken = Number(this._playbackSourceToken || 0) + 1;
    this._setRendererPlaybackPin(false);
    this._hoverPlaybackLifecycle?.dispose?.();
    this._unsubscribeLocale?.();
    this._unsubscribeLocale = null;
    this._videoToolbarCleanup?.();
    this._videoToolbarCleanup = null;
    this._removeDeferredToolbarActivator?.();
    this._removeDeferredToolbarActivator = null;
    this._removeDeferredInteractionActivator?.();
    this._removeDeferredInteractionActivator = null;
    this._cancelProgressLoop();
    this._posterFramePreloadToken = (this._posterFramePreloadToken || 0) + 1;
    if (this._idleVideoThumbCancel) {
      this._idleVideoThumbCancel();
      this._idleVideoThumbCancel = null;
    }
    this._cancelDeferredVideoMetaFetch();
    this._releaseActiveCapturePreviewUrl();
    this._stopRunningHubRecovery(false);
    this._stopAsyncRecovery(false);
    if (this._centerIndicatorTimer) {
      clearTimeout(this._centerIndicatorTimer);
      this._centerIndicatorTimer = null;
    }
    if (this._video) {
      this._setManualLoopPlayback(false);
      detachVideoPlaybackRecovery(this._video);
      this._video.pause();
      this._video.src = "";
    }
    this._releasePlaybackObjectUrl();
  }
  prepareRendererVisibleVideoPreview() {
    this._rendererEagerVideoPreview = false;
    return this._rendererMediaDeferred === true;
  }
  prepareRendererMediaFallbackForSuspend() {
    const _0x38bdef = String(this._lastPosterSrc || "").trim();
    if (!_0x38bdef || !this._posterFrame) {
      return false;
    }
    this._posterFrame.loading = "eager";
    try {
      this._posterFrame.fetchPriority = "high";
    } catch {}
    this._applyPosterFrameSource(_0x38bdef);
    const _0x4b5615 = this._posterFrame.isConnected !== false && this._posterFrame.complete === true && Number(this._posterFrame.naturalWidth || 0) > 0;
    if (_0x4b5615) {
      this._setPosterFrameVisible(true);
    }
    return _0x4b5615;
  }
  suspendRendererMedia() {
    clearSourceVideoPlaybackFeedback(this);
    this._setRendererPlaybackPin(false);
    this._rendererMediaDeferred = true;
    this._rendererEagerVideoPreview = false;
    this._playbackSourceToken = Number(this._playbackSourceToken || 0) + 1;
    this._playbackSourcePromise = null;
    this._clearPendingPlaybackSource();
    this._invalidatePendingPlaybackResume();
    this._playbackSourcePromiseSource = "";
    this._loadVideoToken = null;
    this._currentSrc = null;
    this._isHovered = false;
    this._isManualControl = false;
    this._hoverManualPause = false;
    this._autoPlayToken += 1;
    if (this._video) {
      this._video.onloadeddata = null;
      this._video.onerror = null;
      this._video.preload = "none";
      try {
        this._video.pause?.();
      } catch {}
      this._clearVideoElementSource();
      this._syncPosterFrameVisibility();
    } else {
      this._releasePlaybackObjectUrl();
    }
    this._syncPlaybackChromeVisibility({
      forceHidden: true
    });
  }
  hydrateDeferredMedia() {
    if (this._rendererMediaDeferred !== true) {
      return;
    }
    this._rendererMediaDeferred = false;
    this._rendererEagerVideoPreview = false;
    this._bindVideoInteractionHandlers();
    this._ensureVideoToolbarBound();
    const _0x1cdc91 = this._promotePendingProxyAtMediaSegmentBoundary(AppStoreDefault.getStateRaw().nodes?.[this.id] || this._data);
    this._requestVisibleProxyMigration();
    const _0x2f6116 = this._resolveVideoSrc(_0x1cdc91);
    if (_0x2f6116) {
      this._loadVideo(_0x2f6116);
    } else {
      this._loadVideo("");
    }
    this._scheduleDeferredVideoMetaFetch(_0x1cdc91);
  }
}
