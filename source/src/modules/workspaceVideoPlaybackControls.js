function escapeHtml(_0x385875) {
  return String(_0x385875 ?? "").replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/"/g, "&quot;").replace(/'/g, "&#39;");
}
function renderAttributes(_0x62e691 = {}) {
  return Object.entries(_0x62e691 || {}).filter(([, _0xd16da0]) => _0xd16da0 !== false && _0xd16da0 != null).map(([_0x4139fb, _0x1fb3d4]) => _0x1fb3d4 === true ? escapeHtml(_0x4139fb) : escapeHtml(_0x4139fb) + "=\"" + escapeHtml(_0x1fb3d4) + "\"").join(" ");
}
const PLAY_ICON = "<svg class=\"story-video-play-icon\" width=\"18\" height=\"18\" viewBox=\"0 0 24 24\" fill=\"currentColor\" aria-hidden=\"true\"><path d=\"M8 5v14l11-7z\"></path></svg>";
const PAUSE_ICON = "<svg class=\"story-video-pause-icon\" width=\"18\" height=\"18\" viewBox=\"0 0 24 24\" fill=\"currentColor\" aria-hidden=\"true\"><path d=\"M6 5h4v14H6zm8 0h4v14h-4z\"></path></svg>";
const HIGH_VOLUME_ICON = "<svg width=\"17\" height=\"17\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" aria-hidden=\"true\"><path d=\"M11 5 6 9H2v6h4l5 4z\"></path><path d=\"M15.5 8.5a5 5 0 0 1 0 7\"></path><path d=\"M18 6a8.5 8.5 0 0 1 0 12\"></path></svg>";
function clampVolume(_0x269386, _0x24e085 = 0) {
  const _0x551cf6 = Number(_0x269386);
  if (!Number.isFinite(_0x551cf6)) {
    return _0x24e085;
  }
  return Math.min(1, Math.max(0, _0x551cf6));
}
function resolveVolumeMediaElements(_0x5831a1) {
  const _0x34f664 = typeof _0x5831a1 === "function" ? _0x5831a1() : [];
  return Array.from(new Set(Array.isArray(_0x34f664) ? _0x34f664 : [])).filter(_0x3f7efd => _0x3f7efd && typeof _0x3f7efd === "object");
}
export function bindWorkspaceVideoVolumeControls({
  volumeSlider: element_29e67c,
  volumeToggle: _0x5c30aa,
  getMediaElements = () => [],
  defaultVolume = 1,
  getToggleLabel: _0x4ef798,
  onChange: _0x316fa9
} = {}) {
  let _0x25a1b0 = false;
  const volumeMediaElements = resolveVolumeMediaElements(getMediaElements);
  const _0x11b8ba = volumeMediaElements.find(_0x45d11c => _0x45d11c.muted !== true && clampVolume(_0x45d11c.volume) > 0);
  const _0x1efb7e = volumeMediaElements.find(_0x3f6f1 => clampVolume(_0x3f6f1.volume) > 0);
  const _0x40df48 = clampVolume(Number(element_29e67c?.value) / 100);
  let _0x37f677 = clampVolume(_0x11b8ba?.volume ?? _0x1efb7e?.volume ?? _0x40df48, clampVolume(defaultVolume, 1)) || clampVolume(defaultVolume, 1) || 1;
  const _0x36f6fb = () => {
    const volumeMediaElements2 = resolveVolumeMediaElements(getMediaElements);
    const _0x4a972a = volumeMediaElements2.find(_0x5c9d95 => _0x5c9d95.muted !== true && clampVolume(_0x5c9d95.volume) > 0);
    return {
      mediaElements: volumeMediaElements2,
      volume: _0x4a972a ? clampVolume(_0x4a972a.volume) : 0
    };
  };
  const _0x57e19e = () => {
    if (_0x25a1b0) {
      return;
    }
    const _0x1c3c16 = _0x36f6fb();
    const _0x3e70ad = _0x1c3c16.mediaElements.length > 0 ? _0x1c3c16.volume : _0x40df48;
    if (_0x3e70ad > 0) {
      _0x37f677 = _0x3e70ad;
    }
    const _0x5004b6 = Math.round(_0x3e70ad * 100);
    const _0x34689e = _0x5004b6 === 0;
    if (element_29e67c) {
      element_29e67c.value = String(_0x5004b6);
      element_29e67c.style?.setProperty?.("--story-video-volume-progress", _0x5004b6 + "%");
      element_29e67c.setAttribute?.("aria-valuetext", _0x5004b6 + "%");
    }
    _0x5c30aa?.classList?.toggle?.("is-muted", _0x34689e);
    _0x5c30aa?.setAttribute?.("aria-pressed", String(_0x34689e));
    if (typeof _0x4ef798 === "function") {
      const _0x28f947 = String(_0x4ef798(_0x34689e) || "").trim();
      if (_0x28f947) {
        _0x5c30aa?.setAttribute?.("aria-label", _0x28f947);
      }
    }
  };
  const _0x1cbf29 = () => {
    _0x57e19e();
    _0x316fa9?.();
  };
  const _0x3cdfb2 = _0x5ac385 => {
    if (_0x25a1b0) {
      return false;
    }
    const _0x4d8a77 = clampVolume(Number(_0x5ac385) / 100);
    if (_0x4d8a77 > 0) {
      _0x37f677 = _0x4d8a77;
    }
    for (const _0x140275 of resolveVolumeMediaElements(getMediaElements)) {
      _0x140275.volume = _0x4d8a77;
      _0x140275.muted = false;
    }
    _0x1cbf29();
    return true;
  };
  const _0x181843 = () => {
    if (_0x25a1b0) {
      return false;
    }
    const _0xe99191 = _0x36f6fb();
    if (_0xe99191.volume > 0) {
      _0x37f677 = _0xe99191.volume;
      for (const _0x2f86ca of _0xe99191.mediaElements) {
        _0x2f86ca.muted = true;
      }
    } else {
      const _0x132d73 = _0x37f677 || 1;
      for (const _0x4ab32c of _0xe99191.mediaElements) {
        _0x4ab32c.volume = _0x132d73;
        _0x4ab32c.muted = false;
      }
    }
    _0x1cbf29();
    return true;
  };
  const _0xbcbc8e = _0x57b96e => {
    _0x57b96e?.stopPropagation?.();
    _0x3cdfb2(_0x57b96e?.currentTarget?.value ?? element_29e67c?.value);
  };
  const _0x41e8ba = _0x22a470 => {
    _0x22a470?.preventDefault?.();
    _0x22a470?.stopPropagation?.();
    _0x181843();
  };
  element_29e67c?.addEventListener?.("input", _0xbcbc8e);
  _0x5c30aa?.addEventListener?.("click", _0x41e8ba);
  _0x57e19e();
  return Object.freeze({
    sync: _0x57e19e,
    setVolumePercent: _0x3cdfb2,
    toggleMuted: _0x181843,
    dispose() {
      if (_0x25a1b0) {
        return;
      }
      _0x25a1b0 = true;
      element_29e67c?.removeEventListener?.("input", _0xbcbc8e);
      _0x5c30aa?.removeEventListener?.("click", _0x41e8ba);
    }
  });
}
function applyElementAttributes(element_5c4b72, _0x10ee3b = {}) {
  for (const [_0x38f712, _0x177553] of Object.entries(_0x10ee3b || {})) {
    if (_0x177553 === false || _0x177553 == null) {
      continue;
    }
    element_5c4b72.setAttribute(_0x38f712, _0x177553 === true ? "" : String(_0x177553));
  }
}
function setDisabled(element_1f145d, _0x1fb565) {
  element_1f145d.disabled = _0x1fb565 === true;
  if (_0x1fb565) {
    element_1f145d.setAttribute("disabled", "");
  }
}
function appendElementSlot(element_2f82b1, _0x3de316) {
  const _0x3ad4ae = Array.isArray(_0x3de316) ? _0x3de316 : [_0x3de316];
  for (const _0x5a5bfa of _0x3ad4ae) {
    if (!_0x5a5bfa || typeof _0x5a5bfa !== "object") {
      continue;
    }
    element_2f82b1.appendChild(_0x5a5bfa);
  }
}
export function renderWorkspaceVideoPlaybackControls({
  className = "",
  label = "视频",
  disabled = false,
  controlsAttributes = {},
  playAttributes = {},
  currentTimeAttributes = {},
  progressAttributes = {},
  progressFillAttributes = {},
  totalTimeAttributes = {},
  volumeAttributes = {},
  volumeToggleAttributes = {},
  playLabel = "播放" + label,
  playTitle = "",
  progressLabel = label + "播放进度",
  volumeLabel = label + "音量",
  volumeToggleLabel = "静音" + label,
  slots = {}
} = {}) {
  const _0x1bebf8 = ["video-controls", "story-video-controls", className].filter(Boolean).join(" ");
  const _0x3175e7 = renderAttributes(controlsAttributes);
  const _0x582336 = renderAttributes(playAttributes);
  const _0x3bc9cc = renderAttributes(currentTimeAttributes);
  const _0x4d401c = renderAttributes(progressAttributes);
  const _0x41b675 = renderAttributes(progressFillAttributes);
  const _0x16f42f = renderAttributes(totalTimeAttributes);
  const _0x578b4e = renderAttributes(volumeAttributes);
  const _0x5ebc80 = renderAttributes(volumeToggleAttributes);
  const _0x55200e = disabled ? " disabled" : "";
  const _0x24d557 = disabled ? "-1" : "0";
  const _0x1a50e9 = playTitle ? " title=\"" + escapeHtml(playTitle) + "\"" : "";
  return "<div class=\"" + escapeHtml(_0x1bebf8) + "\"" + (_0x3175e7 ? " " + _0x3175e7 : "") + ">\n    <button type=\"button\" class=\"video-play-btn story-video-play-btn\"" + (_0x582336 ? " " + _0x582336 : "") + " aria-label=\"" + escapeHtml(playLabel) + "\"" + _0x1a50e9 + _0x55200e + ">\n      " + PLAY_ICON + "\n      " + PAUSE_ICON + "\n    </button>\n    " + (slots.afterPlay || "") + "\n    <span class=\"video-time-current\"" + (_0x3bc9cc ? " " + _0x3bc9cc : "") + ">0:00</span>\n    <div class=\"media-progress-bar\"" + (_0x4d401c ? " " + _0x4d401c : "") + " role=\"slider\" aria-disabled=\"" + disabled + "\" tabindex=\"" + _0x24d557 + "\" aria-label=\"" + escapeHtml(progressLabel) + "\" aria-valuemin=\"0\" aria-valuemax=\"100\" aria-valuenow=\"0\">\n      <div class=\"media-progress-fill\"" + (_0x41b675 ? " " + _0x41b675 : "") + "><div class=\"media-progress-knob\"></div></div>\n    </div>\n    <span class=\"video-time-total\"" + (_0x16f42f ? " " + _0x16f42f : "") + ">0:00</span>\n    " + (slots.beforeVolume || "") + "\n    <div class=\"story-video-volume-control\">\n      <button type=\"button\" class=\"story-video-volume-toggle\"" + (_0x5ebc80 ? " " + _0x5ebc80 : "") + " aria-label=\"" + escapeHtml(volumeToggleLabel) + "\" aria-pressed=\"false\"" + _0x55200e + ">\n        " + HIGH_VOLUME_ICON + "\n      </button>\n      <input type=\"range\" class=\"story-video-volume-slider\"" + (_0x578b4e ? " " + _0x578b4e : "") + " min=\"0\" max=\"100\" step=\"1\" value=\"100\" aria-label=\"" + escapeHtml(volumeLabel) + "\" aria-valuetext=\"100%\"" + _0x55200e + ">\n    </div>\n    " + (slots.afterVolume || "") + "\n  </div>";
}
export function createWorkspaceVideoPlaybackControls(_0x7e9e7, {
  className = "",
  label = "视频",
  disabled = false,
  controlsAttributes = {},
  playAttributes = {},
  currentTimeAttributes = {},
  progressAttributes = {},
  progressFillAttributes = {},
  totalTimeAttributes = {},
  volumeAttributes = {},
  volumeToggleAttributes = {},
  playLabel = "播放" + label,
  playTitle = "",
  progressLabel = label + "播放进度",
  volumeLabel = label + "音量",
  volumeToggleLabel = "静音" + label,
  slots = {}
} = {}) {
  if (!_0x7e9e7?.createElement) {
    return null;
  }
  const element = _0x7e9e7.createElement("div");
  element.className = ["video-controls", "story-video-controls", className].filter(Boolean).join(" ");
  applyElementAttributes(element, controlsAttributes);
  const element2 = _0x7e9e7.createElement("button");
  element2.type = "button";
  element2.className = "video-play-btn story-video-play-btn";
  element2.innerHTML = "" + PLAY_ICON + PAUSE_ICON;
  element2.setAttribute("aria-label", playLabel);
  if (playTitle) {
    element2.setAttribute("title", playTitle);
  }
  applyElementAttributes(element2, playAttributes);
  setDisabled(element2, disabled);
  const element3 = _0x7e9e7.createElement("span");
  element3.className = "video-time-current";
  element3.textContent = "0:00";
  applyElementAttributes(element3, currentTimeAttributes);
  const element4 = _0x7e9e7.createElement("div");
  element4.className = "media-progress-bar";
  element4.setAttribute("role", "slider");
  element4.setAttribute("aria-disabled", String(disabled === true));
  element4.setAttribute("tabindex", disabled ? "-1" : "0");
  element4.setAttribute("aria-label", progressLabel);
  element4.setAttribute("aria-valuemin", "0");
  element4.setAttribute("aria-valuemax", "100");
  element4.setAttribute("aria-valuenow", "0");
  applyElementAttributes(element4, progressAttributes);
  const element5 = _0x7e9e7.createElement("div");
  element5.className = "media-progress-fill";
  applyElementAttributes(element5, progressFillAttributes);
  const element6 = _0x7e9e7.createElement("div");
  element6.className = "media-progress-knob";
  element5.appendChild(element6);
  element4.appendChild(element5);
  const element7 = _0x7e9e7.createElement("span");
  element7.className = "video-time-total";
  element7.textContent = "0:00";
  applyElementAttributes(element7, totalTimeAttributes);
  const element8 = _0x7e9e7.createElement("div");
  element8.className = "story-video-volume-control";
  const element9 = _0x7e9e7.createElement("button");
  element9.type = "button";
  element9.className = "story-video-volume-toggle";
  element9.innerHTML = HIGH_VOLUME_ICON;
  element9.setAttribute("aria-label", volumeToggleLabel);
  element9.setAttribute("aria-pressed", "false");
  applyElementAttributes(element9, volumeToggleAttributes);
  setDisabled(element9, disabled);
  const element10 = _0x7e9e7.createElement("input");
  element10.type = "range";
  element10.className = "story-video-volume-slider";
  element10.min = "0";
  element10.max = "100";
  element10.step = "1";
  element10.value = "100";
  element10.setAttribute("aria-label", volumeLabel);
  element10.setAttribute("aria-valuetext", "100%");
  applyElementAttributes(element10, volumeAttributes);
  setDisabled(element10, disabled);
  element8.appendChild(element9);
  element8.appendChild(element10);
  element.appendChild(element2);
  appendElementSlot(element, slots.afterPlay);
  element.appendChild(element3);
  element.appendChild(element4);
  element.appendChild(element7);
  appendElementSlot(element, slots.beforeVolume);
  element.appendChild(element8);
  appendElementSlot(element, slots.afterVolume);
  return {
    root: element,
    playButton: element2,
    currentTime: element3,
    progress: element4,
    progressFill: element5,
    progressKnob: element6,
    totalTime: element7,
    volumeControl: element8,
    volumeToggle: element9,
    volume: element10
  };
}
