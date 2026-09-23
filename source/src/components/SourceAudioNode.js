import AppStoreDefault from "../core/stores/appStore.js";
import { bindRendererMediaPlaybackPin } from "./shared/rendererMediaPlaybackPin.js";
import { onLocaleChange, t } from "../i18n/index.js";
import { uploadFile } from "../modules/project.js";
import { cancelAudioSeparationTaskForNode, getRunningAudioSeparationTaskForNode, maybeResumeAudioSeparationLeader, runAudioSeparationFromNode } from "../modules/AudioSeparationController.js";
import { registerStaticInnerHTML, setStaticInnerHTML } from "../utils/dom.js";
import { startLoading, stopLoading } from "../modules/loadingOverlay.js";
import AudioClipControllerDefault from "../modules/AudioClipController.js";
import { SOURCE_AUDIO_TOOLBAR_HTML } from "./NodeToolbarConfig.js";
import { getAudioNodeWaveformPath } from "../utils/audioWaveform.js";
import { createAudioPlaybackProgressController } from "../utils/audioPlaybackProgress.js";
import { normalizeAudioDurationSec, pickAudioDurationSec } from "../services/audioMetadataService.js";
import { beginAudioPlayback, registerAudioPlaybackClient } from "../modules/audioPlaybackCoordinator.js";
import { resolveCanvasAudioUrl } from "../services/canvasMediaLocalService.js";
import { attachMediaElementPlaybackSource, clearDesktopMediaPlaybackSourceMetadata, getMediaElementCurrentSource, getMediaElementPlaybackSourceKey, isMediaElementPlaybackSource } from "../services/desktopMediaBlobSource.js";
import { shouldShowGenerationResultLoadingUi } from "../core/generationTaskUiState.js";
import { localPathToUrl, pickResultLocalPath, urlToLocalPath } from "../utils/localMediaPath.js";
import { bindRunningHubToolbarTaskButton } from "./nodeToolbar/runningHubToolbarTaskButton.js";
import { bindAudioDownloadAction } from "./nodeToolbar/audioActions/downloadAction.js";
import { bindAudioVoiceStudioAction } from "./nodeToolbar/audioActions/voiceStudioAction.js";
import { bindPreviewUploadToolbarAction } from "../modules/previewUploadEntry.js";
const WAVE = "M10,40 L10,40 M15,30 L15,50 M20,20 L20,60 M25,35 L25,45 M30,25 L30,55 M35,15 L35,65 M40,30 L40,50 M45,38 L45,42 M50,22 L50,58 M55,18 L55,62 M60,28 L60,52 M65,32 L65,48 M70,24 L70,56 M75,36 L75,44 M80,20 L80,60 M85,16 L85,64 M90,26 L90,54 M95,34 L95,46 M100,22 L100,58 M105,18 L105,62 M110,30 L110,50 M115,38 L115,42 M120,15 L120,65 M125,25 L125,55 M130,35 L130,45 M135,20 L135,60 M140,30 L140,50 M145,40 L145,40 M150,25 L150,55 M155,15 L155,65 M160,30 L160,50 M165,38 L165,42 M170,22 L170,58 M175,18 L175,62 M180,28 L180,52 M185,32 L185,48 M190,24 L190,56";
const AUDIO_PLAY_LOADING_DEADLINE_MS = 5000;
function sourceAudioText(_0x548955, _0x760bac = {}) {
  return t("sourceAudioNode." + _0x548955, _0x760bac);
}
const _SOURCE_AUDIO_NODE_TEMPLATE_ID = "node:source-audio";
registerStaticInnerHTML(_SOURCE_AUDIO_NODE_TEMPLATE_ID, SOURCE_AUDIO_TOOLBAR_HTML + "\n        <div class=\"node-card media-card audio-card\">\n        <div class=\"waveform waveform-bg\">\n          <svg width=\"100%\" height=\"80\" viewBox=\"0 0 200 80\" preserveAspectRatio=\"none\">\n            <path d=\"" + WAVE + "\" stroke=\"var(--blue)\" stroke-width=\"2\" stroke-linecap=\"round\"/>\n            <path d=\"M0,40 L200,40\" stroke=\"var(--blue)\" stroke-width=\"1\" stroke-dasharray=\"2 4\" opacity=\"0.4\"/>\n          </svg>\n        </div>\n        <div class=\"waveform waveform-unplayed\">\n          <svg width=\"100%\" height=\"80\" viewBox=\"0 0 200 80\" preserveAspectRatio=\"none\">\n            <path d=\"" + WAVE + "\" stroke=\"var(--blue)\" stroke-width=\"2\" stroke-linecap=\"round\"/>\n            <path d=\"M0,40 L200,40\" stroke=\"var(--blue)\" stroke-width=\"1\" stroke-dasharray=\"2 4\" opacity=\"0.4\"/>\n          </svg>\n        </div>\n        <div class=\"media-progress-line\"></div>\n        <div class=\"media-progress-bar\"></div>\n        \n        <div class=\"node-upload-hint audio-upload-hint source-upload-hint\">\n          <button type=\"button\" class=\"upload-btn audio-upload-btn source-upload-btn\">\n            <svg width=\"14\" height=\"14\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2.5\"><path d=\"M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4\"/><polyline points=\"17 8 12 3 7 8\"/><line x1=\"12\" y1=\"3\" x2=\"12\" y2=\"15\"/></svg>\n          </button>\n        </div>\n\n        <div class=\"audio-controls\">\n           <button type=\"button\" class=\"audio-play-btn\">\n              <svg width=\"12\" height=\"12\" viewBox=\"0 0 24 24\" fill=\"currentColor\"><polygon points=\"5 3 19 12 5 21 5 3\"/></svg>\n           </button>\n           <div class=\"audio-time-wrap\">\n             <span class=\"audio-time-display\">0:00 / 0:00</span>\n           </div>\n        </div>\n        <audio class=\"audio-player\"></audio>\n        <div class=\"node-port out-port\"></div>\n        <div class=\"node-resizer\"></div>\n      </div>");
export class SourceAudioNode {
  constructor(_0x39123d) {
    this._data = _0x39123d;
    this.el = document.createElement("div");
    this.id = _0x39123d.id;
    this.el.className = "v2-node-component";
    this._currentSrc = null;
    this._objUrl = null;
    this._waveKey = null;
    this._waveformLocalPath = "";
    this._waveToken = 0;
    this._cancelDeferredWaveform = null;
    this._waveformAbortController = null;
    this._progressController = null;
    this._audioDurationProbeToken = 0;
    this._audioLoadToken = 0;
    this._audioLoadInFlightSource = "";
    this._audioLoadInFlightPreload = "";
    this._audioPlayAttemptToken = 0;
    this._audioPlayDeadlineTimer = null;
    this._audioPlayPending = false;
    this._playbackResumeSource = "";
    this._playbackResumeTime = 0;
    this._isUploading = false;
    this._unsubscribeLocale = null;
    this._toolbarActionCleanups = [];
  }
  _resolveAudioSrc(_0xf156eb) {
    return resolveCanvasAudioUrl(_0xf156eb);
  }
  mount() {
    this._clearToolbarActionBindings();
    this._subscribeLocaleChanges();
    const el = this.el;
    setStaticInnerHTML(el, _SOURCE_AUDIO_NODE_TEMPLATE_ID);
    this._card = el.querySelector(".media-card");
    this._audio = el.querySelector(".audio-player");
    this._audio.preload = "none";
    this._playBtn = el.querySelector(".audio-play-btn");
    this._timeEl = el.querySelector(".audio-time-display");
    this._bar = el.querySelector(".media-progress-bar");
    this._wavePlayed = el.querySelector(".waveform-unplayed");
    this._progressLine = el.querySelector(".media-progress-line");
    this._hint = el.querySelector(".node-upload-hint");
    this._uploadBtn = el.querySelector(".upload-btn");
    this._clipBtn = el.querySelector(".act-clip, .clip-btn");
    this._separateBtn = el.querySelector(".act-separate, .separate-btn");
    this._voiceStudioBtn = el.querySelector(".act-voice-studio");
    this._speedBtn = el.querySelector(".act-speed, .speed-btn");
    this._toolbarUploadBtn = el.querySelector(".act-upload");
    this._downloadBtn = el.querySelector(".act-download, .download-btn");
    this._syncLocaleTexts();
    {
      const _0x52fe10 = el.querySelectorAll(".waveform-bg svg path");
      this._waveBgPath = _0x52fe10 && _0x52fe10.length ? _0x52fe10[0] : null;
      const _0x246af7 = el.querySelectorAll(".waveform-unplayed svg path");
      this._waveFgPath = _0x246af7 && _0x246af7.length ? _0x246af7[0] : null;
    }
    this._progressController = createAudioPlaybackProgressController({
      audioEl: this._audio,
      wavePlayedEl: this._wavePlayed,
      progressLineEl: this._progressLine,
      timeEl: this._timeEl,
      trackEl: this._bar,
      formatTime: _0x280349 => this._fmt(_0x280349),
      shouldSuppressSync: () => this._isSeeking || this._bar?.dataset.dragging === "true"
    }).attach();
    const element_4377c3 = el.querySelector(".node-floating-toolbar");
    if (element_4377c3) {
      element_4377c3.addEventListener("pointerdown", event_1349be => event_1349be.stopPropagation());
    }
    this._input = document.createElement("input");
    this._input.type = "file";
    this._input.accept = "audio/*";
    this._input.style.display = "none";
    el.appendChild(this._input);
    this._uploadBtn.addEventListener("pointerdown", event_c7f2e3 => {
      event_c7f2e3.stopPropagation();
      this._input.click();
    });
    this._card.addEventListener("dblclick", event_4c0c05 => {
      event_4c0c05.stopPropagation();
    });
    let _0x3b50db = {
      x: 0,
      y: 0
    };
    this._card.addEventListener("pointerdown", event => {
      if (event.target.closest(".media-progress-bar")) {
        return;
      }
      _0x3b50db = {
        x: event.clientX,
        y: event.clientY
      };
    });
    this._card.addEventListener("pointerup", event => {
      if (event.target.closest(".media-progress-bar") || event.target.closest(".audio-play-btn") || event.target.closest(".upload-btn") || event.target.closest(".node-floating-toolbar")) {
        return;
      }
      const _0x5be2f9 = Math.hypot(event.clientX - _0x3b50db.x, event.clientY - _0x3b50db.y);
      if (_0x5be2f9 < 5) {
        const boundingClientRect = this._card.getBoundingClientRect();
        const _0x3cd558 = Math.max(0, Math.min(1, (event.clientX - boundingClientRect.left) / boundingClientRect.width));
        const _0x1918da = this._readAudioDurationSec();
        if (this._audio && _0x1918da > 0) {
          const _0x18783b = _0x3cd558 * _0x1918da;
          this._audio.currentTime = _0x18783b;
          this._progressController?.sync({
            currentTime: _0x18783b,
            duration: _0x1918da,
            force: true,
            showLine: true
          });
        }
      }
    });
    this._bar?.addEventListener("click", event_218d40 => {
      this._seekTo(event_218d40.clientX);
    });
    this._input.addEventListener("change", async _0xa4df8d => {
      const _0xb640b2 = _0xa4df8d.target.files[0];
      if (!_0xb640b2) {
        return;
      }
      startLoading(this._card, {
        variant: "static"
      });
      this._progressController?.reset();
      const _0xc41b89 = Array.from(this._uploadBtn.childNodes).map(_0x2f656b => _0x2f656b.cloneNode(true));
      this._isUploading = true;
      this._uploadBtn.textContent = sourceAudioText("upload.uploading");
      this._uploadBtn.style.pointerEvents = "none";
      try {
        const currentProjectId = window.currentProjectId || "default_v2_project";
        const response_20853a = await uploadFile(_0xb640b2, currentProjectId);
        const _0x50a7ef = _0xb640b2.name.replace(/\.[^/.]+$/, "");
        AppStoreDefault.renameNode(this.id, _0x50a7ef);
        const elementById = document.getElementById(this.id);
        const __v2_name_el = elementById?.__v2_name_el;
        if (__v2_name_el) {
          __v2_name_el.textContent = _0x50a7ef;
        }
        const url = response_20853a.url;
        const resultLocalPath = pickResultLocalPath(response_20853a) || urlToLocalPath(url);
        AppStoreDefault.updateNodeData(this.id, {
          src: url,
          localPath: resultLocalPath,
          audioDuration: Number(response_20853a.audioDuration || response_20853a.duration || 0) || 0,
          assetId: response_20853a.assetId || "",
          originalLocalPath: response_20853a.originalLocalPath || response_20853a.localPath || "",
          waveformLocalPath: response_20853a.waveformLocalPath || "",
          derivativeStatus: response_20853a.derivativeStatus || response_20853a.status || "",
          mediaTaskId: response_20853a.mediaTaskId || "",
          mediaTaskKind: response_20853a.mediaTaskKind || "",
          mediaTaskStatus: response_20853a.mediaTaskStatus || "",
          mediaTaskProgress: Number(response_20853a.mediaTaskProgress || 0) || 0,
          mediaTaskError: response_20853a.mediaTaskError || "",
          fileName: response_20853a.filename || _0xb640b2.name
        });
      } catch (error_23a868) {
        console.error("音频上传失败:", error_23a868);
        window.showToast(sourceAudioText("upload.failedRetry"));
        stopLoading(this._card);
        if (this._currentSrc) {
          this._progressController?.sync({
            force: true,
            showLine: true
          });
        }
      } finally {
        this._uploadBtn.replaceChildren(..._0xc41b89.map(_0x2996aa => _0x2996aa.cloneNode(true)));
        this._uploadBtn.style.pointerEvents = "auto";
        this._isUploading = false;
        this._syncLocaleTexts();
        this._input.value = "";
      }
    });
    this._playBtn.addEventListener("pointerdown", event_d00689 => {
      event_d00689.stopPropagation();
      if (this._audio.paused && this._currentSrc) {
        this._playAudio();
      } else {
        this._audio.pause();
      }
    });
    const _0x299f96 = [1, 1.25, 1.5, 2];
    let _0x1c9bd9 = 0;
    this._speedBtn?.addEventListener("pointerdown", event_108078 => {
      event_108078.stopPropagation();
      _0x1c9bd9 = (_0x1c9bd9 + 1) % _0x299f96.length;
      const _0x271563 = _0x299f96[_0x1c9bd9];
      this._audio.playbackRate = _0x271563;
      this._speedBtn.textContent = _0x271563.toFixed(1) + "x";
    });
    this._clipBtn?.addEventListener("pointerdown", event_28c7d8 => {
      event_28c7d8.stopPropagation();
      AudioClipControllerDefault.init(this.id);
    });
    this._toolbarActionCleanups.push(bindRunningHubToolbarTaskButton({
      button: this._separateBtn,
      getTask: () => getRunningAudioSeparationTaskForNode(this.id),
      cancelTask: () => cancelAudioSeparationTaskForNode(this.id, {
        notify: true
      }),
      cancelTooltip: sourceAudioText("toolbar.cancelAudioSeparation"),
      eventTypes: ["pointerdown", "click"]
    }));
    this._separateBtn?.addEventListener("pointerdown", event_2bcacf => {
      if (getRunningAudioSeparationTaskForNode(this.id)) {
        event_2bcacf.preventDefault();
        event_2bcacf.stopPropagation();
        cancelAudioSeparationTaskForNode(this.id, {
          notify: true
        });
        return;
      }
      event_2bcacf.stopPropagation();
      runAudioSeparationFromNode(this.id);
    });
    this._toolbarActionCleanups.push(bindPreviewUploadToolbarAction({
      button: this._toolbarUploadBtn
    }), bindAudioDownloadAction({
      button: this._downloadBtn,
      getNodeData: () => AppStoreDefault.getState().nodes?.[this.id] || this._data || {},
      getAudioElement: () => this._audio,
      notifyMissing: () => window.showToast?.(sourceAudioText("download.missingAudio"), "warn")
    }), bindAudioVoiceStudioAction({
      button: this._voiceStudioBtn,
      getNodeId: () => this.id
    }));
    this._audio.addEventListener("play", () => this._setIcon(false));
    this._audio.addEventListener("pause", () => {
      this._setPlaybackBuffering(false);
      this._setIcon(true);
    });
    this._audio.addEventListener("waiting", () => {
      if (this._audio?.paused === false) {
        this._setPlaybackBuffering(true);
      }
    });
    this._audio.addEventListener("playing", () => {
      this._setPlaybackBuffering(false);
    });
    this._audio.addEventListener("ended", () => {
      this._setPlaybackBuffering(false);
    });
    this._unregisterAudioPlaybackClient?.();
    this._unregisterAudioPlaybackClient = registerAudioPlaybackClient(this.id, {
      stopForExternalPlayback: () => this._stopAudioForExternalPlayback()
    });
    this._releaseRendererPlaybackPin?.();
    this._releaseRendererPlaybackPin = bindRendererMediaPlaybackPin(this._audio, this.id);
    const _0x27dea0 = this._resolveAudioSrc(this._data);
    if (_0x27dea0) {
      this._prepareAudio(_0x27dea0);
      if (this._hint) {
        this._hint.style.display = "block";
      }
    } else {
      this._progressController?.reset();
      if (this._hint) {
        this._hint.style.display = "block";
      }
    }
    this._syncGeneratingUi(this._data, _0x27dea0);
    maybeResumeAudioSeparationLeader(this.id);
    return el;
  }
  _syncGeneratingUi(_0x1b8b68, _0xe2504c) {
    const shouldShowGenerationResultLoadingUi2 = shouldShowGenerationResultLoadingUi(_0x1b8b68, {
      hasResult: !!_0xe2504c
    });
    if (this._uploadBtn) {
      this._uploadBtn.disabled = shouldShowGenerationResultLoadingUi2;
    }
    if (shouldShowGenerationResultLoadingUi2) {
      startLoading(this._card, {
        variant: "full"
      });
      if (this._hint) {
        this._hint.style.display = "none";
      }
      return;
    }
    stopLoading(this._card);
    this._clearResolvedAudioTimer(_0x1b8b68, _0xe2504c);
    if (!_0xe2504c && this._hint) {
      this._hint.style.display = "block";
    }
  }
  _clearResolvedAudioTimer(_0x301be7, _0x35261d) {
    if (!_0x35261d || !_0x301be7 || typeof _0x301be7 !== "object") {
      return;
    }
    if (!_0x301be7.generationStartTime && _0x301be7.generationDuration == null) {
      return;
    }
    const _0x2e154b = AppStoreDefault.getState().nodes?.[this.id];
    if (!_0x2e154b) {
      return;
    }
    const _0x10a7d5 = {};
    if (_0x2e154b.generationStartTime) {
      _0x10a7d5.generationStartTime = null;
    }
    if (_0x2e154b.generationDuration != null) {
      _0x10a7d5.generationDuration = null;
    }
    if (_0x2e154b.isGenerating === true) {
      _0x10a7d5.isGenerating = false;
    }
    if (Object.keys(_0x10a7d5).length > 0) {
      AppStoreDefault.updateNodeData(this.id, _0x10a7d5);
    }
  }
  _seekTo(_0x3c231d) {
    const _0x2a569e = this._readAudioDurationSec();
    if (!this._audio || _0x2a569e <= 0) {
      return;
    }
    const boundingClientRect = this._bar.getBoundingClientRect();
    if (boundingClientRect.width === 0) {
      return;
    }
    let _0x394023 = (_0x3c231d - boundingClientRect.left) / boundingClientRect.width;
    _0x394023 = Math.max(0, Math.min(1, _0x394023));
    const _0x3ca91c = _0x394023 * _0x2a569e;
    if (!isFinite(_0x3ca91c)) {
      return;
    }
    this._isSeeking = true;
    this._audio.currentTime = _0x3ca91c;
    this._progressController?.sync({
      currentTime: _0x3ca91c,
      duration: _0x2a569e,
      force: true,
      showLine: true
    });
    this._audio.addEventListener("seeked", () => {
      this._isSeeking = false;
      this._progressController?.sync({
        force: true,
        showLine: true
      });
    }, {
      once: true
    });
  }
  _getAudioElementSource() {
    return getMediaElementPlaybackSourceKey(this._audio);
  }
  _getAudioElementCurrentSource() {
    return getMediaElementCurrentSource(this._audio);
  }
  _isAudioElementReady() {
    if (!this._audio || !this._getAudioElementCurrentSource()) {
      return false;
    }
    const _0x261128 = Number(this._audio.readyState || 0);
    return _0x261128 >= 2;
  }
  _readAudioDurationSec() {
    const audioDurationSec = normalizeAudioDurationSec(this._audio?.duration);
    const _0x7eddb0 = AppStoreDefault.getStateRaw().nodes?.[this.id];
    const audioDurationSec2 = pickAudioDurationSec(_0x7eddb0?.audioDuration, !_0x7eddb0 ? this._data?.audioDuration : 0);
    if (audioDurationSec2 > 0) {
      if (!(audioDurationSec > 0)) {
        return audioDurationSec2;
      }
      const _0x94849b = Math.max(1, audioDurationSec2 * 0.25);
      if (Math.abs(audioDurationSec2 - audioDurationSec) > _0x94849b) {
        return audioDurationSec2;
      }
    }
    return audioDurationSec;
  }
  _syncKnownAudioDurationUi({
    currentTime = 0,
    showLine = false
  } = {}) {
    const _0xe5606f = this._readAudioDurationSec();
    if (!(_0xe5606f > 0)) {
      return false;
    }
    const _0x46a0bb = Number(currentTime);
    const _0x201629 = Number.isFinite(_0x46a0bb) ? Math.max(0, Math.min(_0x46a0bb, _0xe5606f)) : 0;
    const _0xf4c63e = this._progressController?.sync({
      currentTime: _0x201629,
      duration: _0xe5606f,
      force: true,
      showLine: showLine
    });
    if (!showLine) {
      this._progressController?.hideLine?.();
    }
    if (!_0xf4c63e && this._timeEl) {
      this._timeEl.textContent = this._fmt(_0x201629) + " / " + this._fmt(_0xe5606f);
    }
    return true;
  }
  _applyResolvedAudioDuration(_0x32948d, _0x17c96a = this._currentSrc) {
    if (_0x17c96a && this._currentSrc !== _0x17c96a) {
      return false;
    }
    const audioDurationSec = normalizeAudioDurationSec(_0x32948d);
    if (!(audioDurationSec > 0)) {
      return false;
    }
    const _0x30a488 = AppStoreDefault.getStateRaw().nodes?.[this.id];
    const audioDurationSec2 = pickAudioDurationSec(_0x30a488?.audioDuration, this._data?.audioDuration);
    if (audioDurationSec2 > 0) {
      if (Math.abs(audioDurationSec2 - audioDurationSec) <= 0.001) {
        return this._syncKnownAudioDurationUi({
          currentTime: this._audio?.currentTime || 0,
          showLine: Number(this._audio?.currentTime || 0) > 0
        });
      }
      const _0x27e61f = Math.max(1, audioDurationSec2 * 0.25);
      if (Math.abs(audioDurationSec2 - audioDurationSec) > _0x27e61f) {
        return false;
      }
    }
    if (_0x30a488) {
      AppStoreDefault.updateNodeData(this.id, {
        audioDuration: audioDurationSec
      });
      this._data = {
        ...(this._data || {}),
        audioDuration: audioDurationSec
      };
      this._syncKnownAudioDurationUi({
        currentTime: this._audio?.currentTime || 0,
        showLine: Number(this._audio?.currentTime || 0) > 0
      });
    } else {
      this._data = {
        ...(this._data || {}),
        audioDuration: audioDurationSec
      };
      this._syncKnownAudioDurationUi({
        currentTime: this._audio?.currentTime || 0,
        showLine: Number(this._audio?.currentTime || 0) > 0
      });
    }
    return true;
  }
  _rewindEndedAudioIfNeeded() {
    if (!this._audio) {
      return;
    }
    const _0x2fb0b2 = this._readAudioDurationSec();
    if (!(_0x2fb0b2 > 0)) {
      return;
    }
    const _0x4b250e = Number(this._audio.currentTime || 0);
    const isFinite = Number.isFinite(_0x4b250e) && _0x4b250e >= _0x2fb0b2 - 0.05;
    if (this._audio.ended !== true && !isFinite) {
      return;
    }
    try {
      this._audio.currentTime = 0;
    } catch {}
    this._progressController?.sync({
      currentTime: 0,
      duration: _0x2fb0b2,
      force: true,
      showLine: true
    });
  }
  _setPlaybackBuffering(_0x435656) {
    const _playBtn = this._playBtn;
    if (!_playBtn) {
      return;
    }
    _playBtn.classList?.toggle?.("is-buffering", _0x435656 === true);
    if (_0x435656 === true) {
      _playBtn.setAttribute?.("aria-busy", "true");
    } else {
      _playBtn.removeAttribute?.("aria-busy");
    }
  }
  _clearPlaybackResume() {
    this._playbackResumeSource = "";
    this._playbackResumeTime = 0;
  }
  _restorePlaybackPosition(_0x462d1a) {
    if (!this._audio || Number(this._audio.readyState || 0) < 1 || this._currentSrc !== _0x462d1a || this._playbackResumeSource !== _0x462d1a) {
      return false;
    }
    const _0x3321e8 = Number(this._playbackResumeTime || 0);
    let _0x52a508 = Number.isFinite(_0x3321e8) ? Math.max(0, _0x3321e8) : 0;
    const _0x216472 = this._readAudioDurationSec();
    if (_0x216472 > 0) {
      _0x52a508 = Math.min(_0x52a508, _0x216472);
      if (_0x52a508 >= _0x216472 - 0.05) {
        _0x52a508 = 0;
      }
    }
    try {
      this._audio.currentTime = _0x52a508;
    } catch {
      return false;
    }
    this._clearPlaybackResume();
    if (_0x216472 > 0) {
      this._progressController?.sync({
        currentTime: _0x52a508,
        duration: _0x216472,
        force: true,
        showLine: _0x52a508 > 0
      });
    }
    return true;
  }
  _clearAudioElementSource() {
    this._setPlaybackBuffering(false);
    this._audioPlayPending = false;
    if (!this._audio) {
      return;
    }
    this._audioPlayAttemptToken = Number(this._audioPlayAttemptToken || 0) + 1;
    if (this._audioPlayDeadlineTimer) {
      clearTimeout(this._audioPlayDeadlineTimer);
      this._audioPlayDeadlineTimer = null;
    }
    this._audioLoadToken = Number(this._audioLoadToken || 0) + 1;
    this._audioLoadInFlightSource = "";
    this._audioLoadInFlightPreload = "";
    try {
      this._audio.pause?.();
    } catch {}
    this._audio.removeAttribute?.("src");
    clearDesktopMediaPlaybackSourceMetadata(this._audio);
    this._audio.preload = "none";
    try {
      this._audio.load?.();
    } catch {}
  }
  _bindAudioLoadHandlers(_0x209c1b) {
    if (!this._audio) {
      return;
    }
    const _0x4dbf4c = () => {
      if (this._currentSrc === _0x209c1b) {
        this._rememberAudioDuration(_0x209c1b);
        this._restorePlaybackPosition(_0x209c1b);
      }
    };
    this._audio.onloadedmetadata = _0x4dbf4c;
    this._audio.ondurationchange = _0x4dbf4c;
    const _0x3e5bf6 = () => {
      if (this._currentSrc === _0x209c1b) {
        this._rememberAudioDuration(_0x209c1b);
        this._setPlaybackBuffering(false);
      }
    };
    this._audio.onloadeddata = _0x3e5bf6;
    this._audio.oncanplay = _0x3e5bf6;
    this._audio.onplaying = _0x3e5bf6;
    this._audio.onerror = () => {
      if (this._currentSrc === _0x209c1b) {
        this._setPlaybackBuffering(false);
      }
    };
  }
  _prepareAudio(_0x4cae85) {
    if (!_0x4cae85) {
      if (typeof this._cancelDeferredWaveform === "function") {
        this._cancelDeferredWaveform();
        this._cancelDeferredWaveform = null;
      }
      this._cancelWaveformRequest();
      this._clearAudioElementSource();
      this._currentSrc = null;
      this._clearPlaybackResume();
      this._progressController?.reset();
      this._audioDurationProbeToken += 1;
      stopLoading(this._card);
      return;
    }
    const _currentSrc = this._currentSrc;
    const _0x417d5b = _currentSrc !== _0x4cae85;
    if (_0x417d5b) {
      this._progressController?.reset();
      this._clearPlaybackResume();
    }
    this._currentSrc = _0x4cae85;
    if (_0x417d5b && _currentSrc) {
      const _0x4462cb = AppStoreDefault.getState().nodes?.[this.id];
      if (Number(_0x4462cb?.audioDuration || 0) > 0) {
        AppStoreDefault.updateNodeData(this.id, {
          audioDuration: 0
        });
      }
    }
    const _0x5237f5 = !!this._getAudioElementCurrentSource();
    const isMediaElementPlaybackSource2 = _0x5237f5 && isMediaElementPlaybackSource(this._audio, _0x4cae85);
    if (this._getAudioElementSource() && !isMediaElementPlaybackSource2) {
      this._clearAudioElementSource();
    }
    if (!isMediaElementPlaybackSource2) {
      this._audio.preload = "none";
    }
    this._bindAudioLoadHandlers(_0x4cae85);
    this._syncKnownAudioDurationUi({
      currentTime: 0,
      showLine: false
    });
    stopLoading(this._card);
    this._ensureWaveform(_0x4cae85);
    if (this._hint) {
      this._hint.style.display = "block";
    }
  }
  prepareRendererVisibleAudioSurface() {
    return false;
  }
  async hydrateDeferredMedia() {
    return false;
  }
  async _loadAudio(_0x33d639, {
    showLoading = true,
    preload = "auto"
  } = {}) {
    if (!_0x33d639) {
      this._prepareAudio("");
      return false;
    }
    const _0x434391 = preload === "metadata" ? "metadata" : "auto";
    const _currentSrc = this._currentSrc;
    const _0x2e4f07 = _currentSrc !== _0x33d639;
    if (_0x2e4f07) {
      this._progressController?.reset();
      this._clearPlaybackResume();
    }
    this._currentSrc = _0x33d639;
    const _0x2c6d75 = Number(this._audioLoadToken || 0) + 1;
    this._audioLoadToken = _0x2c6d75;
    this._audioLoadInFlightSource = _0x33d639;
    this._audioLoadInFlightPreload = _0x434391;
    try {
      const _0x4bb63b = !!this._getAudioElementCurrentSource();
      const _0x38c1ce = !isMediaElementPlaybackSource(this._audio, _0x33d639) || !_0x4bb63b;
      const _0x466ba2 = Number(this._audio?.networkState || 0);
      const _0x259edb = Number(this._audio?.readyState || 0);
      const _0xd529c0 = !_0x38c1ce && _0x259edb === 0 && (_0x466ba2 === 0 || _0x466ba2 === 1 || _0x466ba2 === 3);
      this._bindAudioLoadHandlers(_0x33d639);
      if (!_0x38c1ce && this._isAudioElementReady()) {
        if (_0x434391 === "auto" && this._audio.preload !== "auto") {
          this._audio.preload = "auto";
        }
        this._setPlaybackBuffering(false);
        return true;
      }
      if (showLoading && (_0x38c1ce || _0xd529c0)) {
        this._setPlaybackBuffering(true);
      }
      if (this._audioLoadToken !== _0x2c6d75 || this._currentSrc !== _0x33d639) {
        if (showLoading) {
          this._setPlaybackBuffering(false);
        }
        return false;
      }
      if (!_0x38c1ce) {
        const _0x5a2ba9 = _0x434391 === "auto" || this._audio.preload === "auto" ? "auto" : "metadata";
        if (this._audio.preload !== _0x5a2ba9) {
          this._audio.preload = _0x5a2ba9;
        }
        if (_0xd529c0) {
          try {
            this._audio.load?.();
          } catch {}
        }
      } else {
        await attachMediaElementPlaybackSource(this._audio, _0x33d639, {
          preload: _0x434391,
          warmRanges: false,
          shouldAssign: () => this._audioLoadToken === _0x2c6d75 && this._currentSrc === _0x33d639 && this._audio?.isConnected !== false
        });
      }
      if (this._isAudioElementReady()) {
        this._setPlaybackBuffering(false);
      }
      if (this._hint) {
        this._hint.style.display = "block";
      }
      return true;
    } finally {
      if (this._audioLoadToken === _0x2c6d75) {
        this._audioLoadInFlightSource = "";
        this._audioLoadInFlightPreload = "";
      }
    }
  }
  _cancelWaveformRequest() {
    this._waveformLoadingKey = "";
    this._waveToken = Number(this._waveToken || 0) + 1;
    const _waveformAbortController = this._waveformAbortController;
    this._waveformAbortController = null;
    try {
      _waveformAbortController?.abort?.();
    } catch {}
  }
  async _ensureWaveform(_0x27e723) {
    const _0x20b877 = String(_0x27e723 || "").trim();
    if (!_0x20b877 || this._rendererWaveformVisible !== true) {
      return;
    }
    const _0x137ddb = JSON.stringify([_0x20b877, this._data?.waveformLocalPath || ""]);
    if (_0x137ddb === this._waveformLoadingKey) {
      return;
    }
    this._cancelWaveformRequest();
    if (_0x137ddb === this._waveformLoadedKey) {
      return;
    }
    this._waveformLoadingKey = _0x137ddb;
    const _waveToken = this._waveToken;
    const _0x5b3673 = typeof AbortController === "function" ? new AbortController() : null;
    this._waveformAbortController = _0x5b3673;
    this._waveKey = _0x20b877;
    const _0x58c46a = localPathToUrl(this._data?.waveformLocalPath);
    this._waveformLocalPath = String(this._data?.waveformLocalPath || "").trim();
    let _0x26892f = 0;
    const _0x5b4035 = {
      width: 200,
      height: 80,
      samples: 190,
      signal: _0x5b3673?.signal,
      onDuration: this._readAudioDurationSec() > 0 ? undefined : _0x2068f0 => {
        _0x26892f = _0x2068f0;
      }
    };
    let _0x20b16b = "";
    try {
      _0x20b16b = await getAudioNodeWaveformPath(_0x20b877, _0x58c46a, _0x5b4035);
    } finally {
      if (this._waveformAbortController === _0x5b3673) {
        this._waveformAbortController = null;
        this._waveformLoadingKey = "";
      }
    }
    if (_0x5b3673?.signal?.aborted) {
      return;
    }
    if (!this._audio || !this.el || !this.el.isConnected) {
      return;
    }
    if (_waveToken !== this._waveToken) {
      return;
    }
    this._applyResolvedAudioDuration(_0x26892f, _0x20b877);
    if (!_0x20b16b) {
      return;
    }
    this._waveformLoadedKey = _0x137ddb;
    if (this._waveBgPath) {
      this._waveBgPath.setAttribute("d", _0x20b16b);
    }
    if (this._waveFgPath) {
      this._waveFgPath.setAttribute("d", _0x20b16b);
    }
  }
  _fmt(_0x1678f7) {
    if (!_0x1678f7 || isNaN(_0x1678f7)) {
      return "0:00";
    }
    return Math.floor(_0x1678f7 / 60) + ":" + String(Math.floor(_0x1678f7 % 60)).padStart(2, "0");
  }
  setRendererAudioSurfaceVisible(_0x435daa) {
    if (this._rendererWaveformVisible === _0x435daa) {
      return;
    }
    this._rendererWaveformVisible = _0x435daa;
    if (_0x435daa) {
      this._ensureWaveform(this._currentSrc);
    } else {
      this._cancelWaveformRequest();
    }
  }
  _setIcon(_0x1bbbe4) {
    const element_1d0a45 = this._playBtn.querySelector("svg");
    if (!element_1d0a45) {
      return;
    }
    const _0x534e14 = "http://www.w3.org/2000/svg";
    while (element_1d0a45.firstChild) {
      element_1d0a45.removeChild(element_1d0a45.firstChild);
    }
    if (_0x1bbbe4) {
      const elementNS = document.createElementNS(_0x534e14, "polygon");
      elementNS.setAttribute("points", "5 3 19 12 5 21 5 3");
      element_1d0a45.appendChild(elementNS);
    } else {
      const elementNS = document.createElementNS(_0x534e14, "rect");
      elementNS.setAttribute("x", "6");
      elementNS.setAttribute("y", "4");
      elementNS.setAttribute("width", "4");
      elementNS.setAttribute("height", "16");
      const elementNS2 = document.createElementNS(_0x534e14, "rect");
      elementNS2.setAttribute("x", "14");
      elementNS2.setAttribute("y", "4");
      elementNS2.setAttribute("width", "4");
      elementNS2.setAttribute("height", "16");
      element_1d0a45.appendChild(elementNS);
      element_1d0a45.appendChild(elementNS2);
    }
  }
  update(_0x47f304) {
    this._data = _0x47f304;
    if (!this._audio) {
      return;
    }
    const _0xa9720e = this._resolveAudioSrc(_0x47f304);
    this._syncGeneratingUi(_0x47f304, _0xa9720e);
    if (_0xa9720e && _0xa9720e !== this._currentSrc) {
      this._prepareAudio(_0xa9720e);
    } else if (_0xa9720e) {
      this._syncKnownAudioDurationUi({
        currentTime: this._audio?.currentTime || 0,
        showLine: Number(this._audio?.currentTime || 0) > 0
      });
      if (String(_0x47f304?.waveformLocalPath || "").trim() !== this._waveformLocalPath) {
        this._ensureWaveform(_0xa9720e);
      }
    } else if (!_0xa9720e) {
      if (typeof this._cancelDeferredWaveform === "function") {
        this._cancelDeferredWaveform();
        this._cancelDeferredWaveform = null;
      }
      this._cancelWaveformRequest();
      this._clearAudioElementSource();
      this._currentSrc = null;
      this._clearPlaybackResume();
      this._progressController?.reset();
      this._audioDurationProbeToken += 1;
      if (this._hint) {
        this._hint.style.display = shouldShowGenerationResultLoadingUi(_0x47f304) ? "none" : "block";
      }
    }
    maybeResumeAudioSeparationLeader(this.id);
    if (this._label && _0x47f304.name && document.activeElement !== this._label) {
      this._label.innerText = _0x47f304.name;
    }
  }
  async _playAudio() {
    if (!this._audio || !this._currentSrc || this._audioPlayPending === true) {
      return;
    }
    this._audioPlayPending = true;
    beginAudioPlayback(this.id);
    const _currentSrc = this._currentSrc;
    const _0x3a8671 = Number(this._audioPlayAttemptToken || 0) + 1;
    this._audioPlayAttemptToken = _0x3a8671;
    if (this._audioPlayDeadlineTimer) {
      clearTimeout(this._audioPlayDeadlineTimer);
    }
    const _0x1daf6c = () => {
      if (this._audioPlayAttemptToken !== _0x3a8671) {
        return;
      }
      this._audioPlayPending = false;
      if (this._audioPlayDeadlineTimer) {
        clearTimeout(this._audioPlayDeadlineTimer);
        this._audioPlayDeadlineTimer = null;
      }
    };
    this._audioPlayDeadlineTimer = setTimeout(() => {
      if (this._audioPlayAttemptToken !== _0x3a8671 || this._currentSrc !== _currentSrc) {
        return;
      }
      this._audioPlayDeadlineTimer = null;
      this._clearAudioElementSource();
      this._setIcon(true);
    }, AUDIO_PLAY_LOADING_DEADLINE_MS);
    let _0x1c8634 = false;
    try {
      _0x1c8634 = await this._loadAudio(_currentSrc, {
        showLoading: true,
        preload: "metadata"
      });
    } catch (error_218481) {
      _0x1daf6c();
      this._setPlaybackBuffering(false);
      if (error_218481?.name !== "AbortError") {
        console.warn("[source-audio] load failed:", error_218481);
      }
      return;
    }
    if (!_0x1c8634 || !this._getAudioElementCurrentSource()) {
      _0x1daf6c();
      this._setPlaybackBuffering(false);
      return;
    }
    this._restorePlaybackPosition(_currentSrc);
    this._rewindEndedAudioIfNeeded();
    let _0x333191;
    try {
      _0x333191 = this._audio.play();
    } catch (error_655d95) {
      _0x1daf6c();
      this._setPlaybackBuffering(false);
      console.warn("[source-audio] play failed:", error_655d95);
      return;
    }
    if (_0x333191 && typeof _0x333191.catch === "function") {
      _0x333191.then(() => {
        _0x1daf6c();
        this._rememberAudioDuration();
        this._setPlaybackBuffering(false);
      }).catch(_0x4c8bda => {
        _0x1daf6c();
        this._setPlaybackBuffering(false);
        if (_0x4c8bda?.name === "AbortError") {
          return;
        }
        console.warn("[source-audio] play failed:", _0x4c8bda);
      });
    } else {
      _0x1daf6c();
      this._setPlaybackBuffering(false);
    }
  }
  _stopAudioForExternalPlayback() {
    if (!this._audio) {
      return;
    }
    if (typeof this._cancelDeferredWaveform === "function") {
      this._cancelDeferredWaveform();
      this._cancelDeferredWaveform = null;
    }
    const _0x3d0808 = !!this._getAudioElementCurrentSource();
    const _0x2e5a3a = !!this._audioLoadInFlightSource;
    if (_0x3d0808 && this._currentSrc) {
      const _0x10c8c2 = Number(this._audio.currentTime || 0);
      const _0x52b340 = Number.isFinite(_0x10c8c2) ? Math.max(0, _0x10c8c2) : 0;
      this._playbackResumeSource = this._currentSrc;
      this._playbackResumeTime = _0x52b340;
      this._syncKnownAudioDurationUi({
        currentTime: _0x52b340,
        showLine: _0x52b340 > 0
      });
    }
    if (_0x3d0808 || _0x2e5a3a) {
      this._clearAudioElementSource();
      if (_0x3d0808) {
        this._syncKnownAudioDurationUi({
          currentTime: this._playbackResumeTime,
          showLine: this._playbackResumeTime > 0
        });
      }
    }
    this._setPlaybackBuffering(false);
    this._setIcon(true);
  }
  getRendererMediaState() {
    return {
      deferred: false,
      interactionActive: this._isSeeking === true
    };
  }
  suspendRendererMedia() {
    this.setRendererAudioSurfaceVisible(false);
    if (!this._audio || this._audio.paused === false) {
      return false;
    }
    this._stopAudioForExternalPlayback();
    return true;
  }
  _rememberAudioDuration(_0x3ceb4c = this._currentSrc) {
    if (!this._audio || _0x3ceb4c && this._currentSrc !== _0x3ceb4c) {
      return;
    }
    const _0x15997f = this._readAudioDurationSec();
    if (!(_0x15997f > 0)) {
      return;
    }
    this._applyResolvedAudioDuration(_0x15997f, _0x3ceb4c);
  }
  _subscribeLocaleChanges() {
    if (this._unsubscribeLocale) {
      return;
    }
    this._unsubscribeLocale = onLocaleChange(() => this._syncLocaleTexts());
  }
  _setUploadButtonLabel(_0x11d333) {
    if (!this._uploadBtn) {
      return;
    }
    const _0xa5d5a3 = this._uploadBtn.querySelector("svg")?.cloneNode(true);
    this._uploadBtn.replaceChildren();
    if (_0xa5d5a3) {
      this._uploadBtn.appendChild(_0xa5d5a3);
    }
    this._uploadBtn.appendChild(document.createTextNode(" " + _0x11d333));
  }
  _syncLocaleTexts() {
    if (!this._uploadBtn) {
      return;
    }
    if (this._isUploading) {
      this._uploadBtn.textContent = sourceAudioText("upload.uploading");
      return;
    }
    this._setUploadButtonLabel(sourceAudioText("upload.button"));
  }
  _clearToolbarActionBindings() {
    if (!Array.isArray(this._toolbarActionCleanups)) {
      this._toolbarActionCleanups = [];
      return;
    }
    for (const _0x5ec49d of this._toolbarActionCleanups.splice(0)) {
      _0x5ec49d();
    }
  }
  unmount() {
    this._rendererWaveformVisible = false;
    this._releaseRendererPlaybackPin?.();
    this._releaseRendererPlaybackPin = null;
    this._clearToolbarActionBindings();
    this._unsubscribeLocale?.();
    this._unsubscribeLocale = null;
    this._unregisterAudioPlaybackClient?.();
    this._unregisterAudioPlaybackClient = null;
    this._progressController?.destroy();
    this._progressController = null;
    if (typeof this._cancelDeferredWaveform === "function") {
      this._cancelDeferredWaveform();
      this._cancelDeferredWaveform = null;
    }
    this._cancelWaveformRequest();
    this._clearAudioElementSource();
  }
}
