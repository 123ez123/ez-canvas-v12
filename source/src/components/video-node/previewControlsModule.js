import { buildVideoFrameCaptureNodeName, captureVideoFrameSnapshot, DEFAULT_VIDEO_FRAME_CAPTURE_FPS, getVideoFrameSource, isVideoFrameReady, resolveVideoFrameCaptureIndex, startVideoFrameSnapshotPersistence, waitForVideoFrame } from "../videoFrameCapture.js";
import { t } from "../../i18n/index.js";
import { buildVideoMutedPatch, readVideoAudioDefaultEnabledFromStore, resolveVideoMutedPreference } from "./videoMuteState.js";
import { isTaskFailed } from "../../core/generationTaskUiState.js";
import { shouldActivateRendererMediaHoverPlayback } from "../../core/rendererDeferredMedia.js";
import { isExternallyOwnedVideoPlayback, setHoverPlaybackChromeVisible, shouldKeepManualPlaybackPresentationActive, shouldTakeOverActiveHoverPlayback } from "../shared/hoverVideoPlaybackLifecycle.js";
import { startMediaProgressDragSession } from "../shared/mediaProgressDragSession.js";
import { isSegmentRetakeEditing } from "../../modules/videoRetake/segmentRetakeModelPolicy.js";
function previewControlsText(_0x3e4fa5, _0xe588a9 = {}) {
  return t(_0x3e4fa5, _0xe588a9);
}
export function createVideoNodePreviewControlsModule(_0x2139ca) {
  const {
    store: store,
    saveOutputBlob: saveOutputBlob,
    VideoKeyingController: VideoKeyingController,
    getAutoMediaSizeByShortSide: getAutoMediaSizeByShortSide,
    buildSourceMediaNodePayload: buildSourceMediaNodePayload,
    calcSafeSpawnPosNearNode: calcSafeSpawnPosNearNode
  } = _0x2139ca;
  class _0x3f767e {
    _schedulePreviewHoverTimer(_0x30b719, _0x560490) {
      if (typeof _0x30b719 !== "function") {
        return null;
      }
      const _0x3f3743 = this._previewHoverRetryTimers ||= new Set();
      let _0x443ca1 = null;
      _0x443ca1 = setTimeout(() => {
        _0x3f3743.delete(_0x443ca1);
        _0x30b719();
      }, Math.max(0, Number(_0x560490) || 0));
      _0x3f3743.add(_0x443ca1);
      return _0x443ca1;
    }
    _cancelPreviewHoverRetryTimers() {
      const _previewHoverRetryTimers = this._previewHoverRetryTimers;
      if (!_previewHoverRetryTimers?.size) {
        return 0;
      }
      const size = _previewHoverRetryTimers.size;
      for (const _0x3ddd9f of _previewHoverRetryTimers) {
        clearTimeout(_0x3ddd9f);
      }
      _previewHoverRetryTimers.clear();
      return size;
    }
    _schedulePreviewHoverPlaybackWhenVideoReady({
      hydrateDeferredMedia = false
    } = {}) {
      if (this._previewHoverActivationPending === true) {
        return true;
      }
      if (this.previewEl?.matches?.(":hover") !== true) {
        return false;
      }
      this._cancelPreviewHoverRetryTimers();
      this._previewHoverActivationPending = true;
      this._isHovered = true;
      const _0x1eb7a4 = ++this._autoPlayToken;
      const _0x2a847f = [0, 32, 96, 240, 600, 1200];
      const _0x4bfce9 = _0x3ea376 => {
        this._schedulePreviewHoverTimer(() => {
          const _0x53e674 = this.previewEl?.matches?.(":hover") === true;
          if (this._autoPlayToken !== _0x1eb7a4 || this._isHovered !== true || this.previewEl?.isConnected === false || !_0x53e674) {
            this._previewHoverActivationPending = false;
            return;
          }
          if (hydrateDeferredMedia && this._rendererMediaDeferred === true && typeof this.hydrateDeferredMedia === "function") {
            this.hydrateDeferredMedia();
            if (this._rendererMediaDeferred !== true) {
              _0x4bfce9(_0x3ea376);
              return;
            }
          }
          const _0x9105be = this._getActivePreviewVideoEl();
          if (_0x9105be) {
            this._previewHoverActivationPending = false;
            this._isHovered = false;
            this.activatePreviewHoverPlayback();
            return;
          }
          if (_0x3ea376 + 1 < _0x2a847f.length) {
            _0x4bfce9(_0x3ea376 + 1);
          } else {
            this._previewHoverActivationPending = false;
            this._isHovered = false;
          }
        }, _0x2a847f[_0x3ea376]);
      };
      _0x4bfce9(0);
      return true;
    }
    activatePreviewHoverPlayback() {
      const _0x2d3066 = typeof store.getStateRaw === "function" ? store.getStateRaw() : store.getState();
      if (!shouldActivateRendererMediaHoverPlayback({
        viewport: _0x2d3066?.viewport,
        nodeCount: Number.isFinite(_0x2d3066?._nodeCount) ? _0x2d3066._nodeCount : Object.keys(_0x2d3066?.nodes || {}).length,
        isSelected: _0x2d3066?.selectedNodeIds?.includes?.(this.nodeId) === true
      })) {
        return false;
      }
      const videoClip = _0x2d3066.videoClip;
      if (videoClip && videoClip.active && videoClip.nodeId === this.nodeId) {
        return false;
      }
      const _data = _0x2d3066.nodes?.[this.nodeId] || this._data || {};
      if (isSegmentRetakeEditing(_data)) {
        this._cancelPreviewHoverRetryTimers();
        this._previewHoverActivationPending = false;
        this._isHovered = false;
        const _0x31c1e1 = this._getActivePreviewVideoEl?.();
        const isExternallyOwnedVideoPlayback2 = this._isManualControl === true || this._isManualLoopPlayback === true || isExternallyOwnedVideoPlayback(_0x31c1e1);
        if (!isExternallyOwnedVideoPlayback2) {
          this._autoPlayToken++;
          if (_0x31c1e1) {
            _0x31c1e1.loop = false;
            _0x31c1e1.pause?.();
          }
        }
        this._setVideoOverlaysVisible(true, _0x31c1e1);
        return false;
      }
      if (isTaskFailed(_data)) {
        this._setVideoOverlaysVisible(false);
        return false;
      }
      if (_data.isVideosExpanded) {
        return false;
      }
      this._cancelPreviewHoverRetryTimers();
      this._hoverPlaybackLifecycle?.activate?.();
      const _0x1d45e3 = this._isHovered === true;
      this._isHovered = true;
      if (this._rendererMediaDeferred === true) {
        return this._schedulePreviewHoverPlaybackWhenVideoReady({
          hydrateDeferredMedia: true
        });
      }
      if (typeof this.previewEl?.querySelectorAll === "function") {
        this._ensurePreviewVideoOverlays();
      }
      if (this._rendererDetailsDeferred !== true && this._rendererThinVideoHydration === true) {
        this.hydrateRendererThinVideoPresentation?.();
      }
      const _0x3c5751 = this._getActivePreviewVideoEl();
      if (!_0x3c5751) {
        return this._schedulePreviewHoverPlaybackWhenVideoReady();
      }
      this._setVideoOverlaysVisible(true);
      if (_0x1d45e3 && _0x3c5751.paused === false || shouldKeepManualPlaybackPresentationActive(this, _0x3c5751)) {
        return true;
      }
      if (isExternallyOwnedVideoPlayback(_0x3c5751)) {
        return true;
      }
      const _0x24549e = Number(_0x3c5751.duration || 0);
      const _0xaa2e91 = Number(_0x3c5751.currentTime || 0);
      const isFinite = (_0x3c5751.ended === true || Number.isFinite(_0x24549e) && _0x24549e > 0 && _0xaa2e91 >= Math.max(0, _0x24549e - 0.05)) && this._isPreviewPosterClearedForPlayback?.(_0x3c5751) === true;
      if (isFinite) {
        try {
          _0x3c5751.currentTime = 0;
        } catch {}
      }
      this._previewHoverActivationPending = false;
      this._isHovered = true;
      if (VideoKeyingController.isActiveFor(this.nodeId)) {
        _0x3c5751.pause();
        return false;
      }
      if (this._hoverManualPause) {
        return false;
      }
      if (this._isManualLoopPlayback) {
        return false;
      }
      _0x3c5751.loop = true;
      const _0x1fa7d7 = ++this._autoPlayToken;
      if (typeof this._logPreviewVideoPlaybackEvent === "function") {
        this._logPreviewVideoPlaybackEvent(_0x3c5751, "hover-enter", "hover");
      }
      if (typeof this._playPreviewVideoWithRecovery === "function") {
        let _0x38a8ec = false;
        let _0x168694 = false;
        const _0x8ab53f = () => this._autoPlayToken === _0x1fa7d7 && this._isHovered === true && !this._hoverManualPause && !this._isManualLoopPlayback;
        const _0x414852 = () => {
          if (!_0x8ab53f()) {
            return Promise.resolve(false);
          }
          if (_0x168694 || _0x38a8ec) {
            return Promise.resolve(_0x38a8ec);
          }
          _0x168694 = true;
          return Promise.resolve(this._playPreviewVideoWithRecovery(_0x3c5751, {
            reason: "hover",
            shouldContinue: _0x8ab53f
          })).then(_0x3d276b => {
            if (_0x3d276b || !_0x3c5751.paused && Number(_0x3c5751.currentTime || 0) >= 0) {
              _0x38a8ec = true;
            }
            _0x168694 = false;
            return _0x3d276b;
          }, _0x1488f3 => {
            _0x168694 = false;
            throw _0x1488f3;
          });
        };
        const _0x4c3037 = _0x387e61 => {
          if (!_0x8ab53f()) {
            return false;
          }
          this._schedulePreviewHoverTimer(() => {
            if (!_0x8ab53f()) {
              return;
            }
            if (_0x3c5751.isConnected === false || this._getActivePreviewVideoEl() !== _0x3c5751) {
              return;
            }
            if (_0x168694 || _0x38a8ec || _0x3c5751.ended === true) {
              return;
            }
            const _0x50144b = Number(_0x3c5751.duration || 0);
            const _0x41931e = Number(_0x3c5751.currentTime || 0);
            if (Number.isFinite(_0x50144b) && _0x50144b > 0 && _0x41931e >= Math.max(0, _0x50144b - 0.05)) {
              return;
            }
            if (_0x3c5751.paused || Number(_0x3c5751.currentTime || 0) <= 0) {
              _0x414852();
            }
          }, _0x387e61);
          return true;
        };
        _0x414852().then(_0x1216f6 => {
          if (!_0x1216f6) {
            _0x4c3037(0);
          }
        });
        _0x4c3037(180);
        _0x4c3037(700);
        _0x4c3037(1400);
        return true;
      }
      if (typeof this._markPreviewPosterClearedForPlayback === "function") {
        this._markPreviewPosterClearedForPlayback(_0x3c5751);
      }
      if (this._autoPlayToken !== _0x1fa7d7) {
        _0x3c5751.pause();
        return false;
      }
      const _0x1e0c1d = _0x3c5751.play();
      if (_0x1e0c1d && typeof _0x1e0c1d.catch === "function") {
        _0x1e0c1d.catch(() => {});
      }
      return true;
    }
    _deactivatePreviewHoverPlayback() {
      this._cancelPreviewHoverRetryTimers();
      this._isHovered = false;
      this._previewHoverActivationPending = false;
      const _0x3d6098 = this._getActivePreviewVideoEl();
      const shouldKeepManualPlaybackPresentationActive2 = shouldKeepManualPlaybackPresentationActive(this, _0x3d6098);
      if (!shouldKeepManualPlaybackPresentationActive2) {
        this._autoPlayToken++;
      }
      if (_0x3d6098) {
        if (!shouldKeepManualPlaybackPresentationActive2) {
          _0x3d6098.loop = false;
        }
        this._logPreviewVideoPlaybackEvent?.(_0x3d6098, "hover-leave", "hover");
        if (!shouldKeepManualPlaybackPresentationActive2) {
          _0x3d6098.pause?.();
        }
      }
      this._hoverManualPause = false;
      if (!shouldKeepManualPlaybackPresentationActive2 && !this._isManualLoopPlayback) {
        this._isManualControl = false;
      }
      this._setVideoOverlaysVisible(shouldKeepManualPlaybackPresentationActive2, _0x3d6098);
      this._hoverPlaybackLifecycle?.deactivate?.({
        release: false
      });
      return !!_0x3d6098;
    }
    _ensurePreviewVideoOverlays() {
      if (!this.previewEl) {
        return;
      }
      const _data = store.getState().nodes?.[this.nodeId] || this._data || {};
      const isSegmentRetakeEditing2 = isSegmentRetakeEditing(_data);
      this._syncMutedStateFromNodeData(this._data);
      if (!isSegmentRetakeEditing2 && !this._muteBtnEl) {
        const element = document.createElement("button");
        element.type = "button";
        element.className = "video-mute-btn";
        element.dataset.tooltip = previewControlsText("sourceVideoNode.controls.toggleMute");
        Object.assign(element.style, {
          display: "flex",
          alignItems: "center",
          justifyContent: "center",
          color: "var(--media-control-button-text)",
          cursor: "pointer",
          userSelect: "none"
        });
        const elementNS = document.createElementNS("http://www.w3.org/2000/svg", "svg");
        elementNS.setAttribute("width", "16");
        elementNS.setAttribute("height", "16");
        elementNS.setAttribute("viewBox", "0 0 24 24");
        elementNS.setAttribute("fill", "none");
        elementNS.setAttribute("stroke", "currentColor");
        elementNS.setAttribute("stroke-width", "2");
        elementNS.classList.add("icon-unmuted");
        elementNS.innerHTML = "<polygon points=\"11 5 6 9 2 9 2 15 6 15 11 19 11 5\"></polygon><path d=\"M19.07 4.93a10 10 0 0 1 0 14.14M15.54 8.46a5 5 0 0 1 0 7.07\"></path>";
        const elementNS2 = document.createElementNS("http://www.w3.org/2000/svg", "svg");
        elementNS2.setAttribute("width", "16");
        elementNS2.setAttribute("height", "16");
        elementNS2.setAttribute("viewBox", "0 0 24 24");
        elementNS2.setAttribute("fill", "none");
        elementNS2.setAttribute("stroke", "currentColor");
        elementNS2.setAttribute("stroke-width", "2");
        elementNS2.classList.add("icon-muted");
        elementNS2.innerHTML = "<polygon points=\"11 5 6 9 2 9 2 15 6 15 11 19 11 5\"></polygon><line x1=\"23\" y1=\"1\" x2=\"1\" y2=\"23\"></line><line x1=\"15.54\" y1=\"8.46\" x2=\"19.07\" y2=\"12\"></line>";
        element.appendChild(elementNS);
        element.appendChild(elementNS2);
        element.addEventListener("pointerdown", event_54c3d6 => event_54c3d6.stopPropagation());
        element.addEventListener("click", event_5685fc => {
          event_5685fc.stopPropagation();
          this._setPreviewMuted(!this._isMuted, {
            persist: true
          });
          this._applyMuteStateToPreviewVideos();
          this._syncMuteBtnIcon();
        });
        this.previewEl.appendChild(element);
        this._muteBtnEl = element;
        this._muteIconUnmutedEl = elementNS;
        this._muteIconMutedEl = elementNS2;
        this._syncMuteBtnIcon?.();
      }
      if (!this._centerIndicatorEl) {
        const element = document.createElement("div");
        element.className = "gen-video-center-indicator";
        Object.assign(element.style, {
          position: "absolute",
          inset: "0",
          display: "flex",
          alignItems: "center",
          justifyContent: "center",
          pointerEvents: "none",
          zIndex: "11"
        });
        const element2 = document.createElement("div");
        Object.assign(element2.style, {
          width: "64px",
          height: "64px",
          borderRadius: "18px",
          background: "var(--media-control-center-bg)",
          border: "1px solid var(--media-control-center-border)",
          display: "flex",
          alignItems: "center",
          justifyContent: "center",
          color: "var(--media-control-button-text)",
          opacity: "0",
          transform: "scale(0.92)",
          transition: "opacity 0.18s ease, transform 0.18s ease"
        });
        element.appendChild(element2);
        this.previewEl.appendChild(element);
        this._centerIndicatorEl = element;
        this._centerIndicatorInnerEl = element2;
      }
      if (!isSegmentRetakeEditing2 && !this._controlsEl) {
        const element = document.createElement("div");
        element.className = "video-controls";
        Object.assign(element.style, {
          position: "absolute",
          bottom: "0",
          left: "0",
          width: "100%",
          padding: "16px 16px",
          display: "flex",
          alignItems: "center",
          gap: "12px",
          background: "var(--media-control-overlay-bg)",
          zIndex: "60",
          opacity: "1",
          transition: "opacity 0.2s"
        });
        const element2 = document.createElement("button");
        element2.type = "button";
        element2.className = "video-play-btn";
        Object.assign(element2.style, {
          cursor: "pointer",
          color: "var(--media-control-button-text)",
          display: "flex",
          alignItems: "center"
        });
        const element3 = document.createElement("span");
        element3.className = "video-time-current";
        Object.assign(element3.style, {
          color: "var(--media-control-time-text)",
          fontSize: "12px",
          fontVariantNumeric: "tabular-nums"
        });
        element3.textContent = "0:00";
        const element4 = document.createElement("div");
        element4.className = "media-progress-bar";
        Object.assign(element4.style, {
          flex: "1",
          height: "4px",
          background: "var(--media-control-progress-track)",
          borderRadius: "2px",
          cursor: "pointer",
          position: "relative"
        });
        const element5 = document.createElement("div");
        element5.className = "media-progress-fill";
        Object.assign(element5.style, {
          width: "0%",
          height: "100%",
          background: "var(--media-control-progress-fill)",
          borderRadius: "2px",
          pointerEvents: "none",
          position: "relative"
        });
        const element6 = document.createElement("div");
        element6.className = "media-progress-knob";
        Object.assign(element6.style, {
          width: "10px",
          height: "10px",
          background: "var(--media-control-progress-fill)",
          borderRadius: "50%",
          position: "absolute",
          right: "-5px",
          top: "-3px",
          boxShadow: "0 0 4px var(--media-control-knob-shadow)"
        });
        element5.appendChild(element6);
        element4.appendChild(element5);
        const element7 = document.createElement("span");
        element7.className = "video-time-total";
        Object.assign(element7.style, {
          color: "var(--media-control-time-text)",
          fontSize: "12px",
          fontVariantNumeric: "tabular-nums"
        });
        element7.textContent = "0:00";
        const element8 = document.createElement("button");
        element8.type = "button";
        element8.className = "video-snap-btn";
        element8.dataset.tooltip = previewControlsText("sourceVideoNode.controls.captureFrame");
        Object.assign(element8.style, {
          cursor: "pointer",
          color: "var(--media-control-button-text)",
          display: "flex",
          alignItems: "center"
        });
        element8.innerHTML = "<svg width=\"18\" height=\"18\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\"><path d=\"M23 19a2 2 0 0 1-2 2H3a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2h4l2-3h6l2 3h4a2 2 0 0 1 2 2z\"></path><circle cx=\"12\" cy=\"13\" r=\"4\"></circle></svg>";
        element.appendChild(element2);
        element.appendChild(element3);
        element.appendChild(element4);
        element.appendChild(element7);
        element.appendChild(this._muteBtnEl);
        element.appendChild(element8);
        element.addEventListener("pointerdown", event_567a80 => event_567a80.stopPropagation());
        element.addEventListener("click", event_11dfe5 => event_11dfe5.stopPropagation());
        let _0x18c0a2 = false;
        const _0xb13840 = _0x4315dc => {
          if (VideoKeyingController.isActiveFor(this.nodeId)) {
            return;
          }
          const _0x2d5a48 = this._getActivePreviewVideoEl();
          if (!_0x2d5a48) {
            return;
          }
          this._toggleVideoPlayPause(_0x2d5a48, {
            loop: _0x4315dc.shiftKey === true
          });
          this._syncVideoControlsFromVideo(_0x2d5a48);
        };
        element2.addEventListener("pointerdown", event_225598 => {
          event_225598.stopPropagation();
          event_225598.preventDefault();
          _0x18c0a2 = true;
          _0xb13840(event_225598);
        });
        element2.addEventListener("click", event_346729 => {
          event_346729.stopPropagation();
          if (_0x18c0a2) {
            _0x18c0a2 = false;
            return;
          }
          _0xb13840(event_346729);
        });
        const _0x455012 = event_1d3069 => {
          if (!this._progressBarEl) {
            return 0;
          }
          const boundingClientRect = this._progressBarEl.getBoundingClientRect();
          const width = boundingClientRect.width || 0;
          if (!width) {
            return 0;
          }
          const _0x1441d5 = event_1d3069.clientX - boundingClientRect.left;
          if (!Number.isFinite(_0x1441d5)) {
            return 0;
          }
          return Math.max(0, Math.min(1, _0x1441d5 / width));
        };
        const _0x476829 = _0x27570d => {
          if (this._progressFillEl) {
            this._progressFillEl.style.width = _0x27570d * 100 + "%";
          }
          const _0x221ee5 = this._getActivePreviewVideoEl();
          const _0x31b646 = this._getActiveVideoDuration(_0x221ee5);
          if (this._timeCurrentEl && _0x31b646 > 0) {
            this._timeCurrentEl.textContent = this._fmtVideoTime(_0x27570d * _0x31b646);
          }
        };
        const _0x5d97a2 = _0x2bd507 => {
          const _0x2d629b = this._getActivePreviewVideoEl();
          this._seekActiveVideoByPos(_0x2d629b, _0x2bd507);
        };
        element4.addEventListener("pointerdown", event_3fdfc6 => {
          event_3fdfc6.stopPropagation();
          event_3fdfc6.preventDefault();
          if (event_3fdfc6.button !== 0 || event_3fdfc6.isPrimary === false) {
            return;
          }
          this._progressDragSession?.cancel?.();
          if (VideoKeyingController.isActiveFor(this.nodeId)) {
            return;
          }
          const _0xc8529c = this._getActivePreviewVideoEl();
          if (!_0xc8529c) {
            return;
          }
          const _0x2f7466 = !!String(_0xc8529c.getAttribute("src") || "").trim();
          this._isManualControl = true;
          this._setManualLoopPlayback(false, _0xc8529c);
          this._autoPlayToken++;
          this._hoverManualPause = true;
          _0xc8529c.pause();
          if (!_0x2f7466) {
            this._ensureVideoSrcFor(_0xc8529c).then(_0x154b0b => {
              if (!_0x154b0b) {
                return;
              }
              const _0x565b8a = _0x455012(event_3fdfc6);
              _0x476829(_0x565b8a);
              _0x5d97a2(_0x565b8a);
            });
            return;
          }
          this._isProgressDragging = true;
          const _0x36b82b = _0x455012(event_3fdfc6);
          _0x476829(_0x36b82b);
          _0x5d97a2(_0x36b82b);
          const _0x145860 = _0x6cbb44 => {
            const _0x59d874 = _0x455012(_0x6cbb44);
            _0x476829(_0x59d874);
            _0x5d97a2(_0x59d874);
          };
          const _0x5e9ba6 = _0x4143c7 => {
            _0x4143c7?.stopPropagation?.();
            this._isProgressDragging = false;
            this._progressDragSession = null;
            const _0x2ab6fd = this._getActivePreviewVideoEl();
            this._syncVideoControlsFromVideo(_0x2ab6fd);
          };
          this._progressDragSession = startMediaProgressDragSession({
            target: window,
            pointerId: event_3fdfc6.pointerId,
            onMove: _0x145860,
            onEnd: _0x5e9ba6,
            onCancel: _0x5e9ba6
          });
        });
        element8.addEventListener("click", event_45591f => {
          event_45591f.stopPropagation();
          if (VideoKeyingController.isActiveFor(this.nodeId)) {
            return;
          }
          this._captureCurrentFrameFromActiveVideo();
        });
        this.previewEl.appendChild(element);
        this._controlsEl = element;
        this._playBtnEl = element2;
        this._timeCurrentEl = element3;
        this._timeTotalEl = element7;
        this._progressBarEl = element4;
        this._progressFillEl = element5;
        this._snapBtnEl = element8;
        this._syncPreviewControlLocaleTexts();
        this._updatePlayIcon(true);
      }
      if (isSegmentRetakeEditing2) {
        setHoverPlaybackChromeVisible({
          controlsEl: this._controlsEl,
          muteEl: this._muteBtnEl
        }, false);
      }
      this._setVideoOverlaysVisible(isSegmentRetakeEditing2 || !this.isNoResult);
    }
    _setVideoOverlaysVisible(_0x1662bc, _0x5528a6 = null) {
      const _0x5021d3 = typeof store.getStateRaw === "function" ? store.getStateRaw() : store.getState();
      const _data = _0x5021d3?.nodes?.[this.nodeId] || this._data || {};
      if (isSegmentRetakeEditing(_data)) {
        setHoverPlaybackChromeVisible({
          controlsEl: this._controlsEl,
          muteEl: this._muteBtnEl
        }, false);
        const _0x22271f = _0x5528a6 || this._getActivePreviewVideoEl();
        const _0x5a8e69 = _0x22271f?.paused !== false && !this.previewEl?.classList?.contains?.("is-segment-retake-annotating");
        if (this._centerIndicatorEl?.style) {
          this._centerIndicatorEl.style.display = _0x5a8e69 ? "flex" : "none";
        }
        if (_0x5a8e69) {
          this._showPausedCenterIndicator?.();
        } else {
          this._hideCenterIndicator?.();
        }
        return;
      }
      const _0x5ca53a = !!_data.isVideosExpanded;
      const _0xd4ddb2 = !!_0x1662bc && !isTaskFailed(_data) && !_0x5ca53a && (!!this._isHovered || !!this._isManualControl || !!this._isManualLoopPlayback || !!this._isProgressSeeking || !!this._isProgressDragging) && !VideoKeyingController.isActiveFor(this.nodeId);
      setHoverPlaybackChromeVisible({
        controlsEl: this._controlsEl,
        muteEl: this._muteBtnEl
      }, _0xd4ddb2);
      const _0xd1a51c = _0xd4ddb2 && (!!this._isManualControl || !!this._isManualLoopPlayback);
      if (this._centerIndicatorEl?.style) {
        this._centerIndicatorEl.style.display = _0xd1a51c ? "flex" : "none";
      }
      if (!_0xd1a51c) {
        this._hideCenterIndicator?.();
      }
      if (_0xd4ddb2) {
        this._syncVideoControlsFromVideo(_0x5528a6 || this._getActivePreviewVideoEl());
      }
    }
    _syncMuteBtnIconImpl() {
      if (!this._muteIconMutedEl || !this._muteIconUnmutedEl) {
        return;
      }
      this._muteIconMutedEl.style.display = this._isMuted ? "" : "none";
      this._muteIconUnmutedEl.style.display = this._isMuted ? "none" : "";
    }
    _syncPreviewControlLocaleTexts() {
      if (this._muteBtnEl) {
        const _0x3fd3ac = previewControlsText("sourceVideoNode.controls.toggleMute");
        this._muteBtnEl.dataset.tooltip = _0x3fd3ac;
        this._muteBtnEl.setAttribute?.("aria-label", _0x3fd3ac);
      }
      if (this._snapBtnEl) {
        const _0x5a18eb = previewControlsText("sourceVideoNode.controls.captureFrame");
        this._snapBtnEl.dataset.tooltip = _0x5a18eb;
        this._snapBtnEl.setAttribute?.("aria-label", _0x5a18eb);
      }
      this._updatePlayIcon(this._getActivePreviewVideoEl()?.paused !== false);
    }
    _setManualLoopPlayback(_0x3b6ce8, _0x344841 = null) {
      const _0x183d13 = _0x3b6ce8 === true;
      this._isManualLoopPlayback = _0x183d13;
      if (_0x344841) {
        _0x344841.loop = _0x183d13;
      }
    }
    _syncMutedStateFromNodeData(_0x585a10 = this._data) {
      this._isMuted = resolveVideoMutedPreference(_0x585a10, {
        videoAudioDefaultEnabled: readVideoAudioDefaultEnabledFromStore(store)
      });
      this._applyMuteStateToPreviewVideos();
      this._syncMuteBtnIcon();
    }
    _setPreviewMuted(_0x5ed7c8, {
      persist = false
    } = {}) {
      this._isMuted = !!_0x5ed7c8;
      if (!persist) {
        return;
      }
      const _data = store.getState().nodes?.[this.nodeId] || this._data || {};
      const videoMutedPatch = buildVideoMutedPatch(_data, this._isMuted);
      if (!videoMutedPatch || typeof store.updateNodeData !== "function") {
        return;
      }
      store.updateNodeData(this.nodeId, videoMutedPatch);
      this._data = {
        ..._data,
        ...videoMutedPatch
      };
    }
    _applyMuteStateToPreviewVideos() {
      if (!this.previewEl) {
        return;
      }
      const _0x116f41 = this._data && Number.isFinite(Number(this._data.mainVideoIndex)) ? Number(this._data.mainVideoIndex) : Number.isFinite(Number(this._lastMainIdx)) ? Number(this._lastMainIdx) : 0;
      const _0xcb6598 = Math.max(0, Math.trunc(_0x116f41));
      const isArray = Array.isArray(this._multiLayerEls) && this._multiLayerEls.length > 0;
      if (isArray) {
        for (let _0x4f3cb9 = 0; _0x4f3cb9 < this._multiLayerEls.length; _0x4f3cb9++) {
          const _0x2cfda6 = this._multiLayerEls[_0x4f3cb9];
          if (!_0x2cfda6) {
            continue;
          }
          _0x2cfda6.muted = _0x4f3cb9 === _0xcb6598 ? !!this._isMuted : true;
        }
        if (this._expandPanel) {
          this._expandPanel.querySelectorAll("video").forEach(_0x54b342 => {
            _0x54b342.muted = true;
          });
        }
        return;
      }
      this.previewEl.querySelectorAll("video").forEach(_0x584a88 => {
        _0x584a88.muted = !!this._isMuted;
      });
    }
    _setCenterIndicatorIcon(_0x588879) {
      if (!this._centerIndicatorInnerEl) {
        return;
      }
      const elementNS = document.createElementNS("http://www.w3.org/2000/svg", "svg");
      elementNS.setAttribute("width", "28");
      elementNS.setAttribute("height", "28");
      elementNS.setAttribute("viewBox", "0 0 24 24");
      elementNS.setAttribute("fill", "currentColor");
      elementNS.style.color = "var(--canvas-white)";
      if (_0x588879 === "play") {
        elementNS.innerHTML = "<polygon points=\"6 4 20 12 6 20 6 4\"></polygon>";
      } else {
        elementNS.innerHTML = "<rect x=\"6\" y=\"5\" width=\"4\" height=\"14\" rx=\"1\"></rect><rect x=\"14\" y=\"5\" width=\"4\" height=\"14\" rx=\"1\"></rect>";
      }
      this._centerIndicatorInnerEl.innerHTML = "";
      this._centerIndicatorInnerEl.appendChild(elementNS);
    }
    _showPausedCenterIndicator() {
      if (!this._centerIndicatorInnerEl) {
        return;
      }
      if (this._centerIndicatorTimer) {
        clearTimeout(this._centerIndicatorTimer);
        this._centerIndicatorTimer = null;
      }
      this._setCenterIndicatorIcon("play");
      this._centerIndicatorInnerEl.style.opacity = "1";
      this._centerIndicatorInnerEl.style.transform = "scale(1)";
    }
    _hideCenterIndicator() {
      if (!this._centerIndicatorInnerEl) {
        return;
      }
      if (this._centerIndicatorTimer) {
        clearTimeout(this._centerIndicatorTimer);
        this._centerIndicatorTimer = null;
      }
      this._centerIndicatorInnerEl.style.opacity = "0";
      this._centerIndicatorInnerEl.style.transform = "scale(0.92)";
    }
    _flashCenterIndicator(_0x110892) {
      if (!this._centerIndicatorInnerEl) {
        return;
      }
      if (this._centerIndicatorTimer) {
        clearTimeout(this._centerIndicatorTimer);
        this._centerIndicatorTimer = null;
      }
      this._setCenterIndicatorIcon(_0x110892);
      this._centerIndicatorInnerEl.style.opacity = "1";
      this._centerIndicatorInnerEl.style.transform = "scale(1)";
      this._centerIndicatorTimer = setTimeout(() => {
        if (!this._centerIndicatorInnerEl) {
          return;
        }
        if (_0x110892 === "pause") {
          this._showPausedCenterIndicator();
        } else {
          this._hideCenterIndicator();
        }
        this._centerIndicatorTimer = null;
      }, 520);
    }
    _getActivePreviewVideoEl() {
      const _0x4acf5b = this._data && Number.isFinite(Number(this._data.mainVideoIndex)) ? Number(this._data.mainVideoIndex) : Number.isFinite(Number(this._lastMainIdx)) ? Number(this._lastMainIdx) : 0;
      const _0x34acff = Math.max(0, Math.trunc(_0x4acf5b));
      if (Array.isArray(this._multiLayerEls) && this._multiLayerEls.length > 0) {
        return this._multiLayerEls[_0x34acff] || this._multiLayerEls[0] || this.videoEl || null;
      }
      return this.videoEl || null;
    }
    _toggleVideoPlayPause(_0x1a4a53, _0x1ef877 = {}) {
      if (!_0x1a4a53) {
        return;
      }
      const _0x3c6c97 = _0x1ef877?.loop === true;
      const shouldTakeOverActiveHoverPlayback2 = shouldTakeOverActiveHoverPlayback(this, _0x1a4a53);
      const _0x17751d = _0x3c6c97;
      this._isManualControl = true;
      this._hoverPlaybackLifecycle?.activate?.();
      this._setVideoOverlaysVisible(true, _0x1a4a53);
      this._autoPlayToken++;
      const _0x198671 = !!String(_0x1a4a53.getAttribute("src") || "").trim();
      if (_0x1a4a53.paused || shouldTakeOverActiveHoverPlayback2) {
        this._hoverManualPause = false;
        if (_0x1a4a53.ended === true) {
          try {
            _0x1a4a53.currentTime = 0;
          } catch {}
        }
        this._setManualLoopPlayback(_0x17751d, _0x1a4a53);
        const _autoPlayToken = this._autoPlayToken;
        if (typeof this._playPreviewVideoWithRecovery === "function") {
          this._playPreviewVideoWithRecovery(_0x1a4a53, {
            reason: "manual",
            shouldContinue: () => this._isManualControl === true && this._hoverManualPause !== true && this._autoPlayToken === _autoPlayToken
          }).then(_0x29fced => {
            if (this._autoPlayToken !== _autoPlayToken || this._hoverManualPause === true) {
              this._setManualLoopPlayback(false, _0x1a4a53);
              _0x1a4a53.pause?.();
              return;
            }
            if (!_0x29fced) {
              this._setManualLoopPlayback(false, _0x1a4a53);
              return;
            }
            this._flashCenterIndicator("play");
            this._syncVideoControlsFromVideo(_0x1a4a53);
          });
          return;
        }
        if (!_0x198671) {
          this._ensureVideoSrcFor(_0x1a4a53).then(_0x273b07 => {
            if (!_0x273b07) {
              this._setManualLoopPlayback(false, _0x1a4a53);
              return;
            }
            const _0x2761b5 = _0x1a4a53.play();
            if (_0x2761b5 && typeof _0x2761b5.catch === "function") {
              _0x2761b5.catch(() => {
                this._setManualLoopPlayback(false, _0x1a4a53);
              });
            }
            this._flashCenterIndicator("play");
            this._syncVideoControlsFromVideo(_0x1a4a53);
          });
          return;
        }
        const _0x5993f3 = _0x1a4a53.play();
        if (_0x5993f3 && typeof _0x5993f3.catch === "function") {
          _0x5993f3.catch(() => {
            this._setManualLoopPlayback(false, _0x1a4a53);
          });
        }
        this._flashCenterIndicator("play");
        this._syncVideoControlsFromVideo(_0x1a4a53);
      } else {
        this._hoverManualPause = true;
        this._setManualLoopPlayback(false, _0x1a4a53);
        _0x1a4a53.pause();
        this._showPausedCenterIndicator();
        this._syncVideoControlsFromVideo(_0x1a4a53);
      }
    }
    _updatePlayIcon(_0x3d1009) {
      if (!this._playBtnEl) {
        return;
      }
      const _0x5d9e74 = _0x3d1009 ? "paused" : "playing";
      const _0x249ee7 = previewControlsText(_0x3d1009 ? "sourceVideoNode.controls.playLoopHint" : "sourceVideoNode.controls.pause");
      if (this._playIconButtonEl === this._playBtnEl && this._playIconState === _0x5d9e74 && this._playBtnEl.dataset?.tooltip === _0x249ee7) {
        return;
      }
      this._playIconButtonEl = this._playBtnEl;
      this._playIconState = _0x5d9e74;
      if (this._playBtnEl.dataset) {
        this._playBtnEl.dataset.tooltip = _0x249ee7;
      } else {
        this._playBtnEl.setAttribute?.("data-tooltip", _0x249ee7);
      }
      this._playBtnEl.setAttribute?.("aria-label", _0x249ee7);
      this._playBtnEl.replaceChildren();
      const _0x187663 = "http://www.w3.org/2000/svg";
      const elementNS = document.createElementNS(_0x187663, "svg");
      elementNS.setAttribute("width", "16");
      elementNS.setAttribute("height", "16");
      elementNS.setAttribute("viewBox", "0 0 24 24");
      elementNS.setAttribute("fill", "currentColor");
      if (_0x3d1009) {
        const elementNS2 = document.createElementNS(_0x187663, "polygon");
        elementNS2.setAttribute("points", "5 3 19 12 5 21 5 3");
        elementNS.appendChild(elementNS2);
      } else {
        const elementNS2 = document.createElementNS(_0x187663, "rect");
        elementNS2.setAttribute("x", "6");
        elementNS2.setAttribute("y", "4");
        elementNS2.setAttribute("width", "4");
        elementNS2.setAttribute("height", "16");
        const elementNS3 = document.createElementNS(_0x187663, "rect");
        elementNS3.setAttribute("x", "14");
        elementNS3.setAttribute("y", "4");
        elementNS3.setAttribute("width", "4");
        elementNS3.setAttribute("height", "16");
        elementNS.appendChild(elementNS2);
        elementNS.appendChild(elementNS3);
      }
      this._playBtnEl.appendChild(elementNS);
    }
    _fmtVideoTime(_0x4295da) {
      const _0x5a1d95 = Number(_0x4295da);
      if (!Number.isFinite(_0x5a1d95) || _0x5a1d95 <= 0) {
        return "0:00";
      }
      return Math.floor(_0x5a1d95 / 60) + ":" + String(Math.floor(_0x5a1d95 % 60)).padStart(2, "0");
    }
    _getActiveVideoDuration(_0x359df9) {
      if (_0x359df9) {
        const _0x7f849 = Number(_0x359df9.duration);
        if (Number.isFinite(_0x7f849) && _0x7f849 > 0) {
          return _0x7f849;
        }
        const seekable = _0x359df9.seekable;
        if (seekable && seekable.length) {
          const _0x5761f6 = Number(seekable.end(seekable.length - 1));
          if (Number.isFinite(_0x5761f6) && _0x5761f6 > 0) {
            return _0x5761f6;
          }
        }
      }
      const _0x56b33f = Number(this._data?.videoDuration);
      if (Number.isFinite(_0x56b33f) && _0x56b33f > 0) {
        return _0x56b33f;
      }
      return 0;
    }
    _requestVideoProgressFrame(_0x37edbe) {
      const requestAnimationFrame = globalThis.window?.requestAnimationFrame || globalThis.requestAnimationFrame;
      if (typeof requestAnimationFrame === "function") {
        return requestAnimationFrame.call(globalThis.window || globalThis, _0x37edbe);
      }
      return setTimeout(_0x37edbe, 16);
    }
    _cancelVideoProgressFrame(_0x37001e) {
      const cancelAnimationFrame = globalThis.window?.cancelAnimationFrame || globalThis.cancelAnimationFrame;
      if (typeof cancelAnimationFrame === "function") {
        cancelAnimationFrame.call(globalThis.window || globalThis, _0x37001e);
        return;
      }
      clearTimeout(_0x37001e);
    }
    _cancelVideoProgressLoop() {
      if (this._progressRaf) {
        this._cancelVideoProgressFrame(this._progressRaf);
      }
      this._progressRaf = 0;
      this._progressRafVideoEl = null;
    }
    _startVideoProgressLoop(_0xd30ece) {
      const _0x5d3088 = _0xd30ece || this._getActivePreviewVideoEl();
      if (!_0x5d3088 || _0x5d3088.paused || _0x5d3088.ended) {
        this._cancelVideoProgressLoop();
        return;
      }
      if (this._progressRaf && this._progressRafVideoEl === _0x5d3088) {
        return;
      }
      this._cancelVideoProgressLoop();
      this._progressRafVideoEl = _0x5d3088;
      const _0x14c620 = () => {
        const _0x33e7b0 = this._getActivePreviewVideoEl();
        if (!_0x33e7b0 || _0x33e7b0 !== this._progressRafVideoEl || _0x33e7b0.paused || _0x33e7b0.ended) {
          this._progressRaf = 0;
          this._progressRafVideoEl = null;
          this._syncVideoControlsFromVideo(_0x33e7b0 || null);
          return;
        }
        this._syncVideoControlsFromVideo(_0x33e7b0);
        this._progressRaf = this._requestVideoProgressFrame(_0x14c620);
      };
      this._progressRaf = this._requestVideoProgressFrame(_0x14c620);
    }
    _syncVideoControlsFromVideo(_0x5ed50b) {
      const _0x2397fd = typeof store.getStateRaw === "function" ? store.getStateRaw() : store.getState();
      const _data = _0x2397fd?.nodes?.[this.nodeId] || this._data || {};
      if (isSegmentRetakeEditing(_data)) {
        const _0x2ebad9 = _0x5ed50b || this._getActivePreviewVideoEl();
        this._setVideoOverlaysVisible(true, _0x2ebad9);
        return;
      }
      if (!this._controlsEl || !this._playBtnEl || !this._progressFillEl) {
        return;
      }
      const _0x4451da = _0x5ed50b || this._getActivePreviewVideoEl();
      if (!_0x4451da) {
        this._cancelVideoProgressLoop();
        this._updatePlayIcon(true);
        this._progressFillEl.style.width = "0%";
        if (this._timeCurrentEl) {
          this._timeCurrentEl.textContent = "0:00";
        }
        if (this._timeTotalEl) {
          this._timeTotalEl.textContent = "0:00";
        }
        return;
      }
      const _0x507e6b = this._getActiveVideoDuration(_0x4451da);
      const _0x4a34c8 = Math.max(0, Number(_0x4451da.currentTime) || 0);
      const _0x1e07ec = _0x507e6b > 0 ? Math.max(0, Math.min(1, _0x4a34c8 / _0x507e6b)) : 0;
      if (!this._isProgressDragging && !this._isProgressSeeking) {
        this._progressFillEl.style.width = _0x1e07ec * 100 + "%";
        if (this._timeCurrentEl) {
          const _0x21155c = this._fmtVideoTime(_0x4a34c8);
          if (this._timeCurrentEl.textContent !== _0x21155c) {
            this._timeCurrentEl.textContent = _0x21155c;
          }
        }
      }
      if (this._timeTotalEl) {
        const _0x464769 = this._fmtVideoTime(_0x507e6b);
        if (this._timeTotalEl.textContent !== _0x464769) {
          this._timeTotalEl.textContent = _0x464769;
        }
      }
      this._updatePlayIcon(!!_0x4451da.paused);
      if (_0x4451da.paused || _0x4451da.ended) {
        this._showPausedCenterIndicator();
        this._cancelVideoProgressLoop();
      } else {
        this._hideCenterIndicator();
        this._startVideoProgressLoop(_0x4451da);
      }
    }
    _seekActiveVideoByPos(_0x41fc32, _0x41cdb9) {
      const _0x2517d4 = _0x41fc32 || this._getActivePreviewVideoEl();
      if (!_0x2517d4) {
        return;
      }
      const _0x2529fa = this._getActiveVideoDuration(_0x2517d4);
      if (!Number.isFinite(_0x2529fa) || _0x2529fa <= 0) {
        return;
      }
      const _0x37fdf5 = Math.max(0, Math.min(1, Number(_0x41cdb9) || 0));
      const _0x3f9dad = _0x37fdf5 * _0x2529fa;
      this._isProgressSeeking = true;
      const _0x5d74fc = ++this._progressSeekToken;
      _0x2517d4.currentTime = _0x3f9dad;
      if (this._progressFillEl) {
        this._progressFillEl.style.width = _0x37fdf5 * 100 + "%";
      }
      if (this._timeCurrentEl) {
        this._timeCurrentEl.textContent = this._fmtVideoTime(_0x3f9dad);
      }
      queueMicrotask(() => {
        if (_0x5d74fc !== this._progressSeekToken) {
          return;
        }
        this._isProgressSeeking = false;
        this._syncVideoControlsFromVideo(_0x2517d4);
      });
    }
    _disposeVideoProgressInteraction() {
      this._progressDragSession?.dispose?.();
      this._progressDragSession = null;
      this._isProgressDragging = false;
      this._isProgressSeeking = false;
      this._progressSeekToken = Number(this._progressSeekToken || 0) + 1;
    }
    async _captureCurrentFrameFromActiveVideo() {
      const _0x269686 = this._getActivePreviewVideoEl();
      if (!_0x269686) {
        return;
      }
      if (!getVideoFrameSource(_0x269686)) {
        const _0x197821 = await this._ensureVideoSrcFor(_0x269686);
        if (!_0x197821) {
          window.showToast?.(previewControlsText("videoFrameExtraction.videoNotLoaded"), "info");
          return;
        }
      }
      if (!isVideoFrameReady(_0x269686)) {
        const _0x2ab27d = await waitForVideoFrame(_0x269686);
        if (!_0x2ab27d) {
          window.showToast?.(previewControlsText("videoFrameExtraction.videoNotLoaded"), "info");
          return;
        }
      }
      const videoWidth = _0x269686.videoWidth || 0;
      const videoHeight = _0x269686.videoHeight || 0;
      if (!videoWidth || !videoHeight) {
        return;
      }
      let _0x3c8a86 = null;
      try {
        _0x3c8a86 = await captureVideoFrameSnapshot(_0x269686, {
          fileNamePrefix: "ai_video_frame"
        });
      } catch (error_1f4122) {
        console.warn("[AIGenVideoNode] capture frame failed:", error_1f4122);
        window.showToast?.(previewControlsText("videoFrameExtraction.captureUnsupported"), "error");
        return;
      }
      if (!_0x3c8a86?.blob) {
        return;
      }
      const _0x3f16ec = store.getState().nodes[this.nodeId];
      if (!_0x3f16ec) {
        return;
      }
      const isArray = Array.isArray(_0x3f16ec.videos) && _0x3f16ec.videos[Math.max(0, Number(_0x3f16ec.mainVideoIndex) || 0)] || (Array.isArray(_0x3f16ec.videos) ? _0x3f16ec.videos[0] : null) || _0x3f16ec;
      const _0x29abaa = typeof this._resolveVideoMetaSrcFromVideoData === "function" ? this._resolveVideoMetaSrcFromVideoData(isArray) : "";
      const {
        frameIndex: frameIndex,
        nextSnapSeq: nextSnapSeq
      } = resolveVideoFrameCaptureIndex(_0x3f16ec, {
        currentTimeSec: Number(_0x269686.currentTime) || 0,
        fallbackDurationSec: this._getActiveVideoDuration(_0x269686),
        fallbackFrameRate: DEFAULT_VIDEO_FRAME_CAPTURE_FPS
      });
      if (nextSnapSeq) {
        store.updateNodeData(this.nodeId, {
          snapSeq: nextSnapSeq
        });
      }
      if (_0x29abaa && typeof this._maybeFetchVideoMeta === "function") {
        this._maybeFetchVideoMeta(_0x29abaa);
      }
      const autoMediaSizeByShortSide = getAutoMediaSizeByShortSide(videoWidth, videoHeight);
      const _0x326d80 = calcSafeSpawnPosNearNode(store.getState().nodes, _0x3f16ec, autoMediaSizeByShortSide.width, autoMediaSizeByShortSide.height);
      const _0x5d8806 = "src-img-" + Date.now();
      const _0x16263b = previewControlsText("videoFrameExtraction.capturedFrameName", {
        frameIndex: frameIndex
      });
      const videoFrameCaptureNodeName = buildVideoFrameCaptureNodeName(_0x3f16ec, {
        frameIndex: frameIndex,
        fallbackName: _0x16263b,
        formatSourceFrameName: _0x6e26c7 => previewControlsText("videoFrameExtraction.capturedFrameNameWithSource", _0x6e26c7)
      });
      const {
        savePromise: savePromise
      } = startVideoFrameSnapshotPersistence(_0x3c8a86, saveOutputBlob, {
        onPreview: ({
          previewUrl: _0x10c2dc
        }) => {
          store.addNode(buildSourceMediaNodePayload({
            id: _0x5d8806,
            type: "source-image",
            name: videoFrameCaptureNodeName,
            capturePreviewUrl: _0x10c2dc,
            captureSavePending: true,
            captureSaveError: null,
            originalWidth: _0x3c8a86.originalWidth,
            originalHeight: _0x3c8a86.originalHeight,
            fileName: _0x3c8a86.fileName,
            x: _0x326d80.x,
            y: _0x326d80.y,
            width: autoMediaSizeByShortSide.width,
            height: autoMediaSizeByShortSide.height,
            needsAutoResize: false
          }));
        }
      });
      savePromise.then(_0x14ab96 => {
        if (!store.getStateRaw().nodes?.[_0x5d8806]) {
          return;
        }
        store.updateNodeData(_0x5d8806, {
          src: _0x14ab96.src,
          localPath: _0x14ab96.localPath,
          originalLocalPath: _0x14ab96.originalLocalPath,
          displayLocalPath: _0x14ab96.displayLocalPath,
          thumbLocalPath: _0x14ab96.thumbLocalPath,
          originalWidth: _0x14ab96.originalWidth,
          originalHeight: _0x14ab96.originalHeight,
          fileName: _0x14ab96.fileName,
          captureSavePending: false,
          captureSaveError: null
        });
      }).catch(_0x1255b7 => {
        const _0x2900af = String(_0x1255b7?.message || previewControlsText("videoFrameExtraction.localSaveFailed"));
        console.warn("[AIGenVideoNode] save captured frame failed:", _0x1255b7);
        if (store.getStateRaw().nodes?.[_0x5d8806]) {
          store.updateNodeData(_0x5d8806, {
            captureSavePending: false,
            captureSaveError: _0x2900af
          });
        }
        window.showToast?.(previewControlsText("videoFrameExtraction.shownButSaveFailed"), "warning");
      });
    }
  }
  return _0x3f767e.prototype;
}
