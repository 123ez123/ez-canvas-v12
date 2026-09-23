import { attachMediaElementPlaybackSource, clearDesktopMediaPlaybackSourceMetadata, isMediaElementPlaybackSource } from "../services/desktopMediaBlobSource.js";
import { claimExternalVideoPlayback, releaseExternalVideoPlayback } from "../components/shared/hoverVideoPlaybackLifecycle.js";
import { bindWorkspaceVideoVolumeControls, createWorkspaceVideoPlaybackControls } from "./workspaceVideoPlaybackControls.js";
const PLAYBACK_SYNC_DRIFT_SECONDS = 0.12;
const VIDEO_CURRENT_DATA_READY_STATE = 2;
const VIDEO_PLAYBACK_READY_STATE = 3;
const LOOP_ICON = "<svg width=\"18\" height=\"18\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" stroke-linecap=\"round\" stroke-linejoin=\"round\" aria-hidden=\"true\"><path d=\"M17 1l4 4-4 4\"></path><path d=\"M3 11V9a4 4 0 0 1 4-4h14\"></path><path d=\"M7 23l-4-4 4-4\"></path><path d=\"M21 13v2a4 4 0 0 1-4 4H3\"></path></svg>";
const PANEL_VOLUME_ICON = "<svg class=\"v2-material-comparison-panel-volume-icon is-unmuted\" width=\"18\" height=\"18\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" stroke-linecap=\"round\" stroke-linejoin=\"round\" aria-hidden=\"true\"><path d=\"M11 5 6 9H2v6h4l5 4z\"></path><path d=\"M15.5 8.5a5 5 0 0 1 0 7\"></path><path d=\"M18 6a8.5 8.5 0 0 1 0 12\"></path></svg>";
const PANEL_MUTED_ICON = "<svg class=\"v2-material-comparison-panel-volume-icon is-muted\" width=\"18\" height=\"18\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" stroke-linecap=\"round\" stroke-linejoin=\"round\" aria-hidden=\"true\"><path d=\"M11 5 6 9H2v6h4l5 4z\"></path><path d=\"m16 9 5 5\"></path><path d=\"m21 9-5 5\"></path></svg>";
function clamp(_0x4caa4d, _0x2fe8e2, _0x4778d3) {
  const _0x3b8eb5 = Number(_0x4caa4d);
  if (!Number.isFinite(_0x3b8eb5)) {
    return _0x2fe8e2;
  }
  return Math.min(_0x4778d3, Math.max(_0x2fe8e2, _0x3b8eb5));
}
function formatPlaybackTime(_0x2c13f9) {
  const _0x4bc9ec = Math.max(0, Number(_0x2c13f9) || 0);
  const _0x37c45f = Math.floor(_0x4bc9ec / 60);
  const _0x3c7c0d = Math.floor(_0x4bc9ec % 60);
  return _0x37c45f + ":" + String(_0x3c7c0d).padStart(2, "0");
}
function setPanelError(_0x156bcb) {
  _0x156bcb.playbackReady = false;
  _0x156bcb.playbackFailed = true;
  _0x156bcb.image.hidden = true;
  _0x156bcb.video.hidden = true;
  _0x156bcb.panel.classList.remove("is-loading");
  _0x156bcb.panel.classList.add("is-error");
  _0x156bcb.panel.setAttribute("aria-busy", "false");
}
function setPanelVideoPending(_0x53f7e9, _0xa1fe4b) {
  const _0x262ec5 = String(_0xa1fe4b || "").trim();
  _0x53f7e9.playbackReady = false;
  _0x53f7e9.playbackFailed = false;
  if (_0x262ec5) {
    _0x53f7e9.video.setAttribute("poster", _0x262ec5);
  } else {
    _0x53f7e9.video.removeAttribute?.("poster");
  }
  _0x53f7e9.panel.classList.toggle("is-loading", !_0x262ec5);
  _0x53f7e9.panel.classList.remove("is-error");
  _0x53f7e9.panel.setAttribute("aria-busy", "true");
}
function revealPanelVideoFrame(_0x1a22fa) {
  if (Number(_0x1a22fa?.video?.readyState || 0) < VIDEO_CURRENT_DATA_READY_STATE) {
    return false;
  }
  _0x1a22fa.video.removeAttribute?.("poster");
  _0x1a22fa.video.poster = "";
  _0x1a22fa.panel.classList.remove("is-loading", "is-error");
  return true;
}
function setPanelReady(_0x3de55e) {
  revealPanelVideoFrame(_0x3de55e);
  _0x3de55e.playbackReady = true;
  _0x3de55e.playbackFailed = false;
  _0x3de55e.panel.classList.remove("is-loading", "is-error");
  _0x3de55e.panel.setAttribute("aria-busy", "false");
}
function setButtonLabel(element_4f530f, _0x466afa) {
  if (!element_4f530f) {
    return;
  }
  element_4f530f.setAttribute("aria-label", _0x466afa);
  element_4f530f.setAttribute("data-tooltip", _0x466afa);
}
function captureAttribute(_0x4c7550, _0x5d4c40) {
  const _0x32f56f = _0x4c7550?.getAttribute?.(_0x5d4c40) || "";
  const _0x3ecae1 = typeof _0x4c7550?.hasAttribute === "function" ? _0x4c7550.hasAttribute(_0x5d4c40) : _0x32f56f !== "";
  return {
    present: _0x3ecae1,
    value: _0x32f56f
  };
}
function restoreAttribute(element_5984d7, _0x2b72a1, _0x31070f) {
  if (!element_5984d7 || !_0x31070f) {
    return;
  }
  if (_0x31070f.present) {
    element_5984d7.setAttribute?.(_0x2b72a1, _0x31070f.value);
  } else {
    element_5984d7.removeAttribute?.(_0x2b72a1);
  }
}
function createLoopButton(_0x5891aa, _0x42b428) {
  const element_56779a = _0x5891aa?.createElement?.("button");
  if (!element_56779a) {
    return null;
  }
  element_56779a.type = "button";
  element_56779a.className = "v2-material-comparison-loop-button";
  element_56779a.innerHTML = LOOP_ICON;
  element_56779a.setAttribute("aria-pressed", "false");
  element_56779a.setAttribute("data-material-comparison-loop", "");
  setButtonLabel(element_56779a, _0x42b428);
  return element_56779a;
}
function createPanelMuteButton(_0x1a24a4, _0x469d64, _0x5af0c2, _0x15759f) {
  const element_25fe7c = _0x1a24a4?.createElement?.("button");
  if (!element_25fe7c) {
    return null;
  }
  element_25fe7c.type = "button";
  element_25fe7c.className = "v2-material-comparison-panel-mute";
  element_25fe7c.innerHTML = "" + PANEL_VOLUME_ICON + PANEL_MUTED_ICON;
  element_25fe7c.hidden = true;
  element_25fe7c.tabIndex = -1;
  element_25fe7c.setAttribute("tabindex", "-1");
  element_25fe7c.setAttribute("aria-pressed", "false");
  element_25fe7c.setAttribute("data-material-comparison-panel-mute", _0x5af0c2);
  setButtonLabel(element_25fe7c, _0x15759f);
  _0x469d64.panel.appendChild(element_25fe7c);
  _0x469d64.muteButton = element_25fe7c;
  return element_25fe7c;
}
export function createMaterialComparisonPlaybackController({
  documentObject: _0x1625f2,
  windowObject: _0x1d616b,
  translate: _0x56e478,
  overlay: _0x54e6b0,
  leftPanel: _0x561a40,
  rightPanel: _0x17444d,
  leftSlot = "left",
  rightSlot = "right",
  videoKind = "video",
  getActiveEntry: _0x153d04,
  onMediaAspect: _0x583e7b,
  onGeometryChange: _0x14cf71,
  videoElementResolver = () => null,
  attachVideoSource = attachMediaElementPlaybackSource,
  playVideo = _0x201d4f => _0x201d4f?.play?.()
} = {}) {
  const _0x28f75d = [[leftSlot, _0x561a40], [rightSlot, _0x17444d]];
  const _0x4db9b1 = _0x2ad92e => _0x56e478("canvasInteraction.materialComparison." + _0x2ad92e);
  const _0x4d5089 = (_0xf6c8b5, _0xd1e2dc) => _0x56e478(_0xd1e2dc ? "canvasInteraction.materialComparison.unmutePanelVideo" : "canvasInteraction.materialComparison.mutePanelVideo", {
    side: _0x4db9b1(_0xf6c8b5)
  });
  const loopButton = createLoopButton(_0x1625f2, _0x56e478("canvasInteraction.materialComparison.enableLoop"));
  const _0x4f6543 = Object.freeze({
    kind: "material-comparison"
  });
  for (const [_0x5b9b08, _0x19c12e] of _0x28f75d) {
    _0x19c12e.fallbackVideo = _0x19c12e.video;
    _0x19c12e.borrowedVideoLease = null;
    _0x19c12e.unbindVideoEvents = null;
    _0x19c12e.video.loop = false;
    createPanelMuteButton(_0x1625f2, _0x19c12e, _0x5b9b08, _0x4d5089(_0x5b9b08, false));
  }
  const workspaceVideoPlaybackControls = createWorkspaceVideoPlaybackControls(_0x1625f2, {
    className: "v2-material-comparison-playback-controls",
    label: _0x56e478("canvasInteraction.materialComparison.playbackLabel"),
    controlsAttributes: {
      "data-material-comparison-playback-controls": true
    },
    playAttributes: {
      "data-material-comparison-playback": true
    },
    currentTimeAttributes: {
      "data-material-comparison-current-time": true
    },
    progressAttributes: {
      "data-material-comparison-progress": true
    },
    progressFillAttributes: {
      "data-material-comparison-progress-fill": true
    },
    totalTimeAttributes: {
      "data-material-comparison-total-time": true
    },
    volumeAttributes: {
      "data-material-comparison-volume": true
    },
    volumeToggleAttributes: {
      "data-material-comparison-volume-toggle": true
    },
    playLabel: _0x56e478("canvasInteraction.materialComparison.playVideos"),
    progressLabel: _0x56e478("canvasInteraction.materialComparison.playbackProgress"),
    volumeLabel: _0x56e478("canvasInteraction.materialComparison.volume"),
    volumeToggleLabel: _0x56e478("canvasInteraction.materialComparison.toggleMute"),
    slots: {
      afterPlay: loopButton
    }
  });
  const root = workspaceVideoPlaybackControls?.root || null;
  if (root) {
    root.hidden = true;
    root.setAttribute("aria-hidden", "true");
  }
  let _0x1de3f5 = false;
  let _0x507d7e = 0;
  let _0x5b10b1 = null;
  let _0x3f65d4 = false;
  let _0x38519d = false;
  let _0x5e96be = false;
  let _0x216187 = null;
  const _0x178fdb = () => [_0x561a40.video, _0x17444d.video];
  const _0x2e732f = _0x369682 => _0x369682?.borrowedVideoLease ? VIDEO_CURRENT_DATA_READY_STATE : VIDEO_PLAYBACK_READY_STATE;
  const _0x4140fd = () => _0x153d04(leftSlot)?.kind === videoKind && _0x153d04(rightSlot)?.kind === videoKind;
  const _0xac84fd = () => _0x4140fd() && _0x28f75d.every(([, _0x302a19]) => _0x302a19.playbackReady === true && Number(_0x302a19.video?.readyState || 0) >= _0x2e732f(_0x302a19));
  const _0x5ace9f = () => {
    const _0x3136be = _0x178fdb().map(_0x3e773d => Number(_0x3e773d?.duration || 0)).filter(_0x2be861 => Number.isFinite(_0x2be861) && _0x2be861 > 0);
    if (_0x3136be.length > 0) {
      return Math.min(..._0x3136be);
    } else {
      return 0;
    }
  };
  const _0x16b872 = (_0x1db78a, _0x29c60f) => {
    const muteButton = _0x1db78a?.muteButton;
    if (!muteButton) {
      return;
    }
    muteButton.hidden = _0x29c60f !== true;
    muteButton.tabIndex = _0x29c60f === true ? 0 : -1;
    muteButton.setAttribute("tabindex", _0x29c60f === true ? "0" : "-1");
  };
  const _0x5551a2 = () => {
    for (const [_0x55a110, _0xbe0b69] of _0x28f75d) {
      const _0x208fe9 = _0xbe0b69.video.muted === true;
      const muteButton = _0xbe0b69.muteButton;
      muteButton?.classList.toggle("is-muted", _0x208fe9);
      muteButton?.setAttribute("aria-pressed", String(_0x208fe9));
      setButtonLabel(muteButton, _0x4d5089(_0x55a110, _0x208fe9));
    }
  };
  const _0x22b4ef = () => {
    _0x5551a2();
    _0x216187?.sync();
  };
  const _0x53eb5b = () => {
    if (!loopButton) {
      return;
    }
    loopButton.classList.toggle("is-active", _0x3f65d4);
    loopButton.setAttribute("aria-pressed", String(_0x3f65d4));
    setButtonLabel(loopButton, _0x56e478(_0x3f65d4 ? "canvasInteraction.materialComparison.disableLoop" : "canvasInteraction.materialComparison.enableLoop"));
  };
  const _0x2f9112 = () => {
    if (_0x1de3f5 || !workspaceVideoPlaybackControls) {
      return;
    }
    const [_0xc4d83f, _0x54c504] = _0x178fdb();
    const _0x5abf23 = _0x5ace9f();
    const _0xe72a1c = clamp(Number(_0xc4d83f?.currentTime || _0x54c504?.currentTime || 0), 0, _0x5abf23 || Number.MAX_SAFE_INTEGER);
    const _0x4395e = _0x5abf23 > 0 ? clamp(_0xe72a1c / _0x5abf23 * 100, 0, 100) : 0;
    const _0x7bb3f2 = _0x4140fd() && _0x178fdb().some(_0x3fc330 => _0x3fc330?.paused === false && _0x3fc330?.ended !== true);
    workspaceVideoPlaybackControls.playButton.classList.toggle("is-playing", _0x7bb3f2);
    workspaceVideoPlaybackControls.playButton.setAttribute("aria-pressed", String(_0x7bb3f2));
    workspaceVideoPlaybackControls.playButton.setAttribute("aria-label", _0x56e478(_0x7bb3f2 ? "canvasInteraction.materialComparison.pauseVideos" : "canvasInteraction.materialComparison.playVideos"));
    workspaceVideoPlaybackControls.currentTime.textContent = formatPlaybackTime(_0xe72a1c);
    workspaceVideoPlaybackControls.totalTime.textContent = formatPlaybackTime(_0x5abf23);
    workspaceVideoPlaybackControls.progressFill.style.setProperty("width", _0x4395e + "%");
    workspaceVideoPlaybackControls.progress.setAttribute("aria-valuenow", String(Math.round(_0x4395e)));
    _0x22b4ef();
    _0x53eb5b();
  };
  const _0x9080da = () => {
    if (!workspaceVideoPlaybackControls || !root) {
      return;
    }
    const _0x1bf0d0 = _0x4140fd();
    const _0x35572f = _0x1bf0d0 && _0x28f75d.some(([, _0x11e646]) => _0x11e646.playbackFailed === true);
    const _0x52e040 = _0x5e96be || _0x1bf0d0 && !_0x35572f && !_0xac84fd();
    root.classList.toggle("is-loading", _0x52e040);
    root.setAttribute("aria-busy", String(_0x52e040));
    workspaceVideoPlaybackControls.playButton.setAttribute("aria-busy", String(_0x52e040));
    workspaceVideoPlaybackControls.playButton.disabled = !_0x1bf0d0 || _0x35572f || _0x52e040;
  };
  const _0x32c289 = _0xbde17f => {
    _0x5e96be = _0xbde17f === true;
    _0x9080da();
  };
  const _0x591c54 = (_0x579391, _0x2b2a98) => {
    const _0x576585 = _0x153d04(_0x579391);
    const _0x2a8743 = String(_0x576585?.sourceUrl || "").trim();
    return _0x576585?.kind === videoKind && _0x2b2a98.entryKind === videoKind && _0x2b2a98.sourceUrl === _0x2a8743 && isMediaElementPlaybackSource(_0x2b2a98.video, _0x2a8743);
  };
  const _0x4db298 = (_0xd21864, _0x24c00b) => {
    if (_0x1de3f5 || !_0x591c54(_0xd21864, _0x24c00b)) {
      return false;
    }
    const _0xd4a73c = Number(_0x24c00b.video?.readyState || 0);
    if (_0xd4a73c >= 1) {
      _0x583e7b(_0xd21864, _0x24c00b, _0x24c00b.video);
    }
    if (_0xd4a73c >= VIDEO_CURRENT_DATA_READY_STATE) {
      revealPanelVideoFrame(_0x24c00b);
    }
    if (_0xd4a73c >= _0x2e732f(_0x24c00b)) {
      setPanelReady(_0x24c00b);
    } else {
      _0x24c00b.playbackReady = false;
      _0x24c00b.panel.setAttribute("aria-busy", "true");
    }
    _0x9080da();
    _0x2f9112();
    return _0x24c00b.playbackReady === true;
  };
  const _0x47e0a3 = () => {
    _0x507d7e += 1;
    _0x38519d = false;
    for (const _0x3645b7 of _0x178fdb()) {
      try {
        _0x3645b7?.pause?.();
      } catch {}
    }
    _0x32c289(false);
    _0x2f9112();
  };
  const _0xb852e3 = _0x41b5fb => {
    const video = _0x41b5fb?.video;
    if (!video) {
      return;
    }
    try {
      video.pause?.();
    } catch {}
    video.controls = _0x41b5fb.controls;
    video.loop = _0x41b5fb.loop;
    video.muted = _0x41b5fb.muted;
    video.volume = _0x41b5fb.volume;
    video.hidden = _0x41b5fb.hidden;
    video.playsInline = _0x41b5fb.playsInline;
    if (!_0x41b5fb.hadComparisonClass) {
      video.classList?.remove?.("v2-material-comparison-video");
    }
    restoreAttribute(video, "style", _0x41b5fb.styleAttribute);
    restoreAttribute(video, "poster", _0x41b5fb.posterAttribute);
    if (_0x41b5fb.parent) {
      const _0xf1232b = _0x41b5fb.nextSibling?.parentNode === _0x41b5fb.parent ? _0x41b5fb.nextSibling : null;
      try {
        _0x41b5fb.parent.insertBefore(video, _0xf1232b);
      } catch {
        try {
          _0x41b5fb.parent.appendChild(video);
        } catch {}
      }
    } else {
      video.remove?.();
    }
    releaseExternalVideoPlayback(video, _0x4f6543);
  };
  const _0x58cbe9 = (_0x4b1956, _0x4b34b1) => {
    const borrowedVideoLease = _0x4b34b1.borrowedVideoLease;
    if (!borrowedVideoLease) {
      return false;
    }
    _0x4b34b1.unbindVideoEvents?.();
    _0x4b34b1.unbindVideoEvents = null;
    _0x4b34b1.borrowedVideoLease = null;
    _0x4b34b1.video = _0x4b34b1.fallbackVideo;
    _0xb852e3(borrowedVideoLease);
    if (!_0x1de3f5) {
      _0x4b34b1.unbindVideoEvents = _0x887327(_0x4b1956, _0x4b34b1);
    }
    return true;
  };
  const _0x2dc030 = (_0x1beac2, _0x1176c2, element_5c8fef) => {
    if (!element_5c8fef || element_5c8fef === _0x1176c2.fallbackVideo) {
      return false;
    }
    const _0x52227e = {
      video: element_5c8fef,
      parent: element_5c8fef.parentNode || null,
      nextSibling: element_5c8fef.nextSibling || null,
      controls: element_5c8fef.controls,
      loop: element_5c8fef.loop,
      muted: element_5c8fef.muted,
      volume: element_5c8fef.volume,
      hidden: element_5c8fef.hidden,
      playsInline: element_5c8fef.playsInline,
      hadComparisonClass: element_5c8fef.classList?.contains?.("v2-material-comparison-video") === true,
      styleAttribute: captureAttribute(element_5c8fef, "style"),
      posterAttribute: captureAttribute(element_5c8fef, "poster")
    };
    if (!claimExternalVideoPlayback(element_5c8fef, _0x4f6543)) {
      return false;
    }
    try {
      element_5c8fef.pause?.();
    } catch {}
    element_5c8fef.controls = false;
    element_5c8fef.loop = false;
    element_5c8fef.muted = false;
    element_5c8fef.volume = 1;
    element_5c8fef.hidden = false;
    element_5c8fef.playsInline = true;
    element_5c8fef.removeAttribute?.("style");
    element_5c8fef.classList?.add?.("v2-material-comparison-video");
    _0x1176c2.fallbackVideo.hidden = true;
    _0x1176c2.unbindVideoEvents?.();
    _0x1176c2.unbindVideoEvents = null;
    try {
      if (typeof _0x1176c2.panel.insertBefore === "function") {
        _0x1176c2.panel.insertBefore(element_5c8fef, _0x1176c2.badge || null);
      } else {
        _0x1176c2.panel.appendChild(element_5c8fef);
      }
      if (element_5c8fef.parentNode !== _0x1176c2.panel) {
        throw new Error("move failed");
      }
    } catch {
      _0xb852e3(_0x52227e);
      _0x1176c2.video = _0x1176c2.fallbackVideo;
      _0x1176c2.unbindVideoEvents = _0x887327(_0x1beac2, _0x1176c2);
      return false;
    }
    _0x1176c2.video = element_5c8fef;
    _0x1176c2.borrowedVideoLease = _0x52227e;
    _0x1176c2.unbindVideoEvents = _0x887327(_0x1beac2, _0x1176c2);
    return true;
  };
  const _0x60248d = (_0x29d27c, _0x69f2dc, _0x1fd4f9) => {
    if (_0x69f2dc.borrowedVideoLease && _0x69f2dc.sourceUrl === _0x1fd4f9 && isMediaElementPlaybackSource(_0x69f2dc.video, _0x1fd4f9)) {
      return _0x69f2dc.video;
    }
    let _0x17b5c2 = null;
    try {
      _0x17b5c2 = videoElementResolver(_0x29d27c) || null;
    } catch {}
    if (!_0x17b5c2 || _0x17b5c2 === _0x69f2dc.fallbackVideo) {
      return null;
    }
    if (_0x28f75d.some(([, _0xe37b14]) => _0xe37b14 !== _0x69f2dc && _0xe37b14.borrowedVideoLease && _0xe37b14.video === _0x17b5c2)) {
      return null;
    }
    if (isMediaElementPlaybackSource(_0x17b5c2, _0x1fd4f9)) {
      return _0x17b5c2;
    } else {
      return null;
    }
  };
  const _0xb34eb0 = _0x25e2e1 => {
    const fallbackVideo = _0x25e2e1.fallbackVideo;
    const _0x1ea079 = !!String(fallbackVideo?.currentSrc || fallbackVideo?.src || fallbackVideo?.getAttribute?.("src") || "").trim();
    try {
      fallbackVideo.pause?.();
    } catch {}
    clearDesktopMediaPlaybackSourceMetadata(fallbackVideo);
    fallbackVideo.removeAttribute?.("src");
    if (_0x1ea079) {
      try {
        fallbackVideo.load?.();
      } catch {}
    }
    fallbackVideo.removeAttribute?.("poster");
    fallbackVideo.poster = "";
    fallbackVideo.loop = false;
    fallbackVideo.muted = false;
    fallbackVideo.hidden = true;
  };
  const _0x4af6e4 = _0x1b6cda => {
    const _0x4fdad6 = _0x1b6cda === _0x561a40 ? leftSlot : rightSlot;
    _0x1b6cda.attachToken += 1;
    _0x1b6cda.sourceUrl = "";
    _0x1b6cda.playbackReady = false;
    _0x1b6cda.playbackFailed = false;
    try {
      _0x1b6cda.video.pause?.();
    } catch {}
    _0x58cbe9(_0x4fdad6, _0x1b6cda);
    _0xb34eb0(_0x1b6cda);
    _0x1b6cda.panel.classList.remove("is-loading", "is-error");
    _0x1b6cda.panel.setAttribute("aria-busy", "false");
    _0x16b872(_0x1b6cda, false);
    _0x22b4ef();
    _0x9080da();
  };
  const _0x32f346 = (_0x476f69, _0x13851c, _0x341d16) => {
    if (_0x1de3f5) {
      return;
    }
    const {
      image: image
    } = _0x13851c;
    const _0x3aef68 = String(_0x341d16?.sourceUrl || "").trim();
    let _0x32e75a = _0x3aef68 ? _0x60248d(_0x341d16, _0x13851c, _0x3aef68) : null;
    const fallbackVideo = _0x32e75a || _0x13851c.fallbackVideo;
    const isMediaElementPlaybackSource2 = _0x13851c.video === fallbackVideo && _0x13851c.sourceUrl === _0x3aef68 && isMediaElementPlaybackSource(fallbackVideo, _0x3aef68);
    if (!isMediaElementPlaybackSource2) {
      _0x13851c.playbackReady = false;
      _0x13851c.playbackFailed = false;
    }
    _0x47e0a3();
    image.hidden = true;
    image.removeAttribute?.("src");
    _0x13851c.entryKind = _0x341d16.kind;
    if (!_0x3aef68) {
      _0x4af6e4(_0x13851c);
      _0x13851c.entryKind = _0x341d16.kind;
      setPanelError(_0x13851c);
      _0x16b872(_0x13851c, false);
      _0x9080da();
      return;
    }
    if (!isMediaElementPlaybackSource2) {
      _0x4af6e4(_0x13851c);
    }
    _0x13851c.entryKind = _0x341d16.kind;
    if (_0x32e75a && _0x13851c.video !== _0x32e75a && !_0x2dc030(_0x476f69, _0x13851c, _0x32e75a)) {
      _0x32e75a = null;
    }
    const video = _0x13851c.video;
    video.hidden = false;
    if (_0x32e75a) {
      _0x13851c.sourceUrl = _0x3aef68;
      if (Number(video.readyState || 0) < VIDEO_CURRENT_DATA_READY_STATE) {
        setPanelVideoPending(_0x13851c, _0x341d16?.thumbnailUrl);
      }
      _0x4db298(_0x476f69, _0x13851c);
      return;
    }
    if (isMediaElementPlaybackSource2) {
      _0x4db298(_0x476f69, _0x13851c);
      return;
    }
    setPanelVideoPending(_0x13851c, _0x341d16?.thumbnailUrl);
    _0x9080da();
    _0x13851c.sourceUrl = _0x3aef68;
    const _0x1f7317 = ++_0x13851c.attachToken;
    Promise.resolve(attachVideoSource(video, _0x3aef68, {
      preload: "auto",
      load: true,
      shouldAssign: () => !_0x1de3f5 && _0x13851c.attachToken === _0x1f7317 && _0x153d04(_0x476f69) === _0x341d16
    })).then(_0x1a29b8 => {
      if (_0x1de3f5 || _0x13851c.attachToken !== _0x1f7317 || _0x153d04(_0x476f69) !== _0x341d16) {
        return;
      }
      if (!String(_0x1a29b8 || "").trim() && !video.src && !video.currentSrc) {
        setPanelError(_0x13851c);
        _0x16b872(_0x13851c, false);
        _0x9080da();
        return;
      }
      _0x4db298(_0x476f69, _0x13851c);
    }).catch(() => {
      if (!_0x1de3f5 && _0x13851c.attachToken === _0x1f7317 && _0x153d04(_0x476f69) === _0x341d16) {
        setPanelError(_0x13851c);
        _0x16b872(_0x13851c, false);
        _0x9080da();
      }
    });
  };
  const _0x20ba48 = () => {
    if (_0x1de3f5) {
      return;
    }
    const _0x488444 = _0x4140fd();
    _0x54e6b0.dataset.comparisonKind = _0x488444 ? videoKind : "image";
    for (const [, _0x41af24] of _0x28f75d) {
      _0x16b872(_0x41af24, _0x488444);
    }
    if (!root) {
      _0x14cf71?.();
      return;
    }
    if (!_0x488444) {
      _0x47e0a3();
    }
    root.hidden = !_0x488444;
    root.setAttribute("aria-hidden", String(!_0x488444));
    _0x9080da();
    _0x2f9112();
    _0x14cf71?.();
  };
  const _0x11777b = _0x378575 => {
    const _0x1813f2 = _0x5ace9f();
    if (!(_0x1813f2 > 0)) {
      return false;
    }
    const _0x5dace3 = clamp(_0x378575, 0, _0x1813f2);
    for (const _0x3a0fe9 of _0x178fdb()) {
      try {
        _0x3a0fe9.currentTime = _0x5dace3;
      } catch {}
    }
    _0x2f9112();
    return true;
  };
  const _0x193cb0 = _0x27a668 => {
    if (!workspaceVideoPlaybackControls || !_0x4140fd()) {
      return false;
    }
    const _0x73aaf2 = workspaceVideoPlaybackControls.progress.getBoundingClientRect?.();
    const _0x14b9fc = Number(_0x73aaf2?.width || 0);
    if (!(_0x14b9fc > 0)) {
      return false;
    }
    const _0x37fd8a = clamp((Number(_0x27a668?.clientX || 0) - Number(_0x73aaf2?.left || 0)) / _0x14b9fc, 0, 1);
    return _0x11777b(_0x5ace9f() * _0x37fd8a);
  };
  function _0x55491d(event_3fc862) {
    if (_0x5b10b1 === null) {
      return;
    }
    if (event_3fc862?.pointerId != null && event_3fc862.pointerId !== _0x5b10b1) {
      return;
    }
    event_3fc862?.preventDefault?.();
    event_3fc862?.stopPropagation?.();
    _0x1d616b?.removeEventListener?.("pointermove", _0x50c637, true);
    _0x1d616b?.removeEventListener?.("pointerup", _0x55491d, true);
    _0x1d616b?.removeEventListener?.("pointercancel", _0x55491d, true);
    _0x5b10b1 = null;
  }
  function _0x50c637(event_4ca18e) {
    if (_0x5b10b1 === null) {
      return;
    }
    if (event_4ca18e?.pointerId != null && event_4ca18e.pointerId !== _0x5b10b1) {
      return;
    }
    event_4ca18e.preventDefault?.();
    event_4ca18e.stopPropagation?.();
    _0x193cb0(event_4ca18e);
  }
  const _0x423898 = event_ecd659 => {
    if (event_ecd659?.button != null && event_ecd659.button !== 0) {
      return;
    }
    if (!_0x193cb0(event_ecd659)) {
      return;
    }
    event_ecd659.preventDefault?.();
    event_ecd659.stopPropagation?.();
    _0x55491d();
    _0x5b10b1 = event_ecd659?.pointerId ?? 0;
    _0x1d616b?.addEventListener?.("pointermove", _0x50c637, true);
    _0x1d616b?.addEventListener?.("pointerup", _0x55491d, true);
    _0x1d616b?.addEventListener?.("pointercancel", _0x55491d, true);
  };
  const _0x39d230 = event => {
    if (event.key !== "ArrowLeft" && event.key !== "ArrowRight") {
      return;
    }
    const _0x3ea36c = Number(_0x561a40.video.currentTime || 0);
    if (!_0x11777b(_0x3ea36c + (event.key === "ArrowRight" ? 1 : -1))) {
      return;
    }
    event.preventDefault?.();
    event.stopPropagation?.();
  };
  const _0x450480 = async (_0xdab95a, {
    busy = false
  } = {}) => {
    if (_0x1de3f5 || !_0xac84fd()) {
      return false;
    }
    const _0x1c8ac3 = _0x178fdb();
    for (const _0x1e1b79 of _0x1c8ac3) {
      try {
        _0x1e1b79.currentTime = _0xdab95a;
      } catch {}
    }
    const _0x150e10 = ++_0x507d7e;
    if (busy) {
      _0x32c289(true);
    }
    const _0x3cc833 = await Promise.all(_0x1c8ac3.map(_0x3d4d51 => Promise.resolve().then(() => playVideo(_0x3d4d51)).then(() => true).catch(() => false)));
    if (_0x1de3f5 || _0x150e10 !== _0x507d7e) {
      return false;
    }
    if (busy) {
      _0x32c289(false);
    }
    if (!_0x3cc833.every(Boolean)) {
      _0x47e0a3();
      return false;
    }
    _0x2f9112();
    return true;
  };
  const _0x19a5d5 = async _0x340029 => {
    _0x340029?.preventDefault?.();
    _0x340029?.stopPropagation?.();
    if (_0x1de3f5 || !_0x4140fd()) {
      return;
    }
    const _0x447af4 = _0x178fdb();
    if (_0x447af4.some(_0x306dff => _0x306dff?.paused === false && _0x306dff?.ended !== true)) {
      _0x47e0a3();
      return;
    }
    if (!_0xac84fd()) {
      _0x9080da();
      return;
    }
    const _0x1b99d6 = _0x5ace9f();
    let _0x535e5c = Math.max(0, Number(_0x561a40.video.currentTime || 0));
    if (_0x1b99d6 > 0 && _0x535e5c >= _0x1b99d6 - 0.05) {
      _0x535e5c = 0;
    }
    await _0x450480(_0x535e5c, {
      busy: true
    });
  };
  const _0xe2d914 = async () => {
    if (_0x1de3f5 || !_0x3f65d4 || _0x38519d || !_0x4140fd()) {
      return;
    }
    _0x38519d = true;
    try {
      await _0x450480(0);
    } finally {
      _0x38519d = false;
    }
  };
  const _0x144b5e = () => {
    if (_0x3f65d4) {
      _0xe2d914();
      return;
    }
    _0x47e0a3();
  };
  const _0x2a4293 = () => {
    if (!_0x4140fd()) {
      return;
    }
    const _0x1f55fe = Number(_0x561a40.video.currentTime || 0);
    const _0x5eff03 = Number(_0x17444d.video.currentTime || 0);
    if (Number.isFinite(_0x1f55fe) && Number.isFinite(_0x5eff03) && Math.abs(_0x1f55fe - _0x5eff03) > PLAYBACK_SYNC_DRIFT_SECONDS && _0x17444d.video.seeking !== true) {
      try {
        _0x17444d.video.currentTime = _0x1f55fe;
      } catch {}
    }
    _0x2f9112();
  };
  const _0x1f67ce = (_0x33fc60, _0x3f0191) => {
    _0x33fc60?.preventDefault?.();
    _0x33fc60?.stopPropagation?.();
    if (_0x1de3f5 || _0x3f0191?.entryKind !== videoKind) {
      return;
    }
    _0x3f0191.video.muted = _0x3f0191.video.muted !== true;
    _0x22b4ef();
  };
  const _0x10f9e9 = _0x283a4c => {
    _0x283a4c?.preventDefault?.();
    _0x283a4c?.stopPropagation?.();
    if (_0x1de3f5) {
      return;
    }
    _0x3f65d4 = !_0x3f65d4;
    _0x53eb5b();
  };
  function _0x887327(_0x3c77c8, _0x262978) {
    const video = _0x262978.video;
    if (!video?.addEventListener) {
      return () => {};
    }
    const _0x4ad93c = () => {
      if (!_0x4db298(_0x3c77c8, _0x262978)) {
        return;
      }
      _0x16b872(_0x262978, _0x4140fd());
    };
    const _0x23d53c = () => {
      if (!_0x1de3f5 && _0x591c54(_0x3c77c8, _0x262978)) {
        setPanelError(_0x262978);
        _0x16b872(_0x262978, false);
        _0x9080da();
      }
    };
    const _0x2919bf = [["loadedmetadata", _0x4ad93c], ["loadeddata", _0x4ad93c], ["canplay", _0x4ad93c], ["error", _0x23d53c], ["play", _0x2f9112], ["pause", _0x2f9112], ["ended", _0x144b5e], ["durationchange", _0x2f9112], ["volumechange", _0x22b4ef], ["timeupdate", _0x3c77c8 === leftSlot ? _0x2a4293 : _0x2f9112]];
    for (const [_0x162766, _0x3c5430] of _0x2919bf) {
      video.addEventListener(_0x162766, _0x3c5430);
    }
    return () => {
      for (const [_0x149dd9, _0xdf6288] of _0x2919bf) {
        video.removeEventListener?.(_0x149dd9, _0xdf6288);
      }
    };
  }
  for (const [_0x3b0a70, _0x1767b0] of _0x28f75d) {
    _0x1767b0.unbindVideoEvents = _0x887327(_0x3b0a70, _0x1767b0);
    _0x1767b0.muteButton?.addEventListener("pointerdown", _0x26dd74 => {
      _0x26dd74?.stopPropagation?.();
    });
    _0x1767b0.muteButton?.addEventListener("click", _0x3cb91a => {
      _0x1f67ce(_0x3cb91a, _0x1767b0);
    });
  }
  if (workspaceVideoPlaybackControls) {
    _0x216187 = bindWorkspaceVideoVolumeControls({
      volumeSlider: workspaceVideoPlaybackControls.volume,
      volumeToggle: workspaceVideoPlaybackControls.volumeToggle,
      getMediaElements: _0x178fdb,
      onChange: _0x5551a2
    });
    workspaceVideoPlaybackControls.playButton.addEventListener("click", _0x19a5d5);
    workspaceVideoPlaybackControls.progress.addEventListener("pointerdown", _0x423898);
    workspaceVideoPlaybackControls.progress.addEventListener("keydown", _0x39d230);
    loopButton?.addEventListener("click", _0x10f9e9);
  }
  _0x22b4ef();
  _0x53eb5b();
  const _0x106301 = () => {
    if (_0x1de3f5) {
      return;
    }
    _0x1de3f5 = true;
    _0x507d7e += 1;
    _0x55491d();
    _0x47e0a3();
    _0x4af6e4(_0x561a40);
    _0x4af6e4(_0x17444d);
    _0x216187?.dispose();
  };
  return Object.freeze({
    root: root,
    controls: workspaceVideoPlaybackControls,
    setPanelSource: _0x32f346,
    clearPanelSource: _0x4af6e4,
    syncVisibility: _0x20ba48,
    pause: _0x47e0a3,
    togglePlayback: _0x19a5d5,
    updatePresentation: _0x2f9112,
    dispose: _0x106301
  });
}
