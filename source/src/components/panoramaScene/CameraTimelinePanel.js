import { normalizeCameraTimeline } from "../../modules/panoramaSceneNode/cameraTimeline.js";
import { t } from "../../i18n/index.js";
function sceneText(_0x2fcf99, _0x445c1c = {}) {
  return t("panoramaSceneNode.cameraTimeline." + _0x2fcf99, _0x445c1c);
}
function formatTime(_0x433fe8) {
  return Math.max(0, Number(_0x433fe8) || 0).toFixed(2) + "s";
}
function syncStaticText(element_30bb45, {
  isPlaying = false
} = {}) {
  const element_14611d = element_30bb45.querySelector(".panorama-camera-timeline__play");
  if (element_14611d) {
    element_14611d.textContent = isPlaying ? "Ⅱ" : "▶";
    element_14611d.title = sceneText(isPlaying ? "pause" : "play");
    element_14611d.setAttribute("aria-label", sceneText(isPlaying ? "pauseAria" : "playAria"));
  }
  const element_57c451 = element_30bb45.querySelector(".panorama-camera-timeline__add");
  if (element_57c451) {
    element_57c451.title = sceneText("addKeyframe");
    element_57c451.setAttribute("aria-label", sceneText("addKeyframeAria"));
  }
  const element_29e01b = element_30bb45.querySelector(".panorama-camera-timeline__track");
  if (element_29e01b) {
    element_29e01b.setAttribute("aria-label", sceneText("trackAria"));
  }
  const element_202a39 = element_30bb45.querySelector(".panorama-camera-timeline__duration");
  if (element_202a39) {
    element_202a39.title = sceneText("duration");
    element_202a39.setAttribute("aria-label", sceneText("durationAria"));
  }
  const element_5d2223 = element_30bb45.querySelector(".panorama-camera-timeline__fps");
  if (element_5d2223) {
    element_5d2223.title = sceneText("fps");
    element_5d2223.setAttribute("aria-label", sceneText("fpsAria"));
  }
  const _0x30c0c0 = element_30bb45.querySelector(".panorama-camera-timeline__loop-text");
  if (_0x30c0c0) {
    _0x30c0c0.textContent = sceneText("loop");
  }
}
export function createCameraTimelinePanel({
  onAddKeyframe: _0x114d19,
  onPlayToggle: _0x354684,
  onScrub: _0x31d3be,
  onScrubCommit: _0x35ff0b,
  onDeleteKeyframe: _0x31b27e,
  onSettingsChange: _0x306712
} = {}) {
  const element = document.createElement("div");
  element.className = "panorama-camera-timeline";
  element.dataset.uiStop = "1";
  const element2 = document.createElement("button");
  element2.type = "button";
  element2.className = "panorama-camera-timeline__icon panorama-camera-timeline__play";
  const element3 = document.createElement("button");
  element3.type = "button";
  element3.className = "panorama-camera-timeline__icon panorama-camera-timeline__add";
  element3.textContent = "+";
  const element4 = document.createElement("output");
  element4.className = "panorama-camera-timeline__time";
  element4.textContent = "0.00s";
  const element5 = document.createElement("div");
  element5.className = "panorama-camera-timeline__track-wrap";
  const element6 = document.createElement("input");
  element6.type = "range";
  element6.className = "panorama-camera-timeline__track";
  element6.min = "0";
  element6.max = "6";
  element6.step = "0.01";
  element6.value = "0";
  const element7 = document.createElement("div");
  element7.className = "panorama-camera-timeline__markers";
  element5.append(element6, element7);
  const element8 = document.createElement("input");
  element8.type = "number";
  element8.className = "panorama-camera-timeline__duration";
  element8.min = "0.1";
  element8.max = "3600";
  element8.step = "0.5";
  element8.value = "6";
  const element9 = document.createElement("select");
  element9.className = "panorama-camera-timeline__fps";
  [12, 24, 25, 30, 50, 60].forEach(_0x5e1d8a => {
    const element10 = document.createElement("option");
    element10.value = String(_0x5e1d8a);
    element10.textContent = _0x5e1d8a + " FPS";
    element9.appendChild(element10);
  });
  const element10 = document.createElement("label");
  element10.className = "panorama-camera-timeline__loop";
  const element11 = document.createElement("input");
  element11.type = "checkbox";
  const element12 = document.createElement("span");
  element12.className = "panorama-camera-timeline__loop-text";
  element10.append(element11, element12);
  element.append(element2, element3, element4, element5, element8, element9, element10);
  element2.addEventListener("click", () => _0x354684?.());
  element3.addEventListener("click", () => _0x114d19?.(Number(element6.value) || 0));
  element6.addEventListener("input", () => {
    const _0x164731 = Number(element6.value) || 0;
    element4.textContent = formatTime(_0x164731);
    _0x31d3be?.(_0x164731);
  });
  element6.addEventListener("change", () => _0x35ff0b?.(Number(element6.value) || 0));
  element8.addEventListener("change", () => {
    _0x306712?.({
      duration: Number(element8.value) || 6
    });
  });
  element9.addEventListener("change", () => {
    _0x306712?.({
      fps: Number(element9.value) || 24
    });
  });
  element11.addEventListener("change", () => {
    _0x306712?.({
      loop: element11.checked
    });
  });
  element7.addEventListener("click", _0x3ddfe7 => {
    const _0x49dc72 = _0x3ddfe7.target?.closest?.("[data-keyframe-id]");
    if (!_0x49dc72) {
      return;
    }
    if (_0x3ddfe7.shiftKey) {
      _0x31b27e?.(_0x49dc72.dataset.keyframeId);
      return;
    }
    const _0x21d343 = Number(_0x49dc72.dataset.keyframeTime) || 0;
    element6.value = String(_0x21d343);
    element4.textContent = formatTime(_0x21d343);
    _0x31d3be?.(_0x21d343);
  });
  element7.addEventListener("contextmenu", event => {
    const _0x4b5e42 = event.target?.closest?.("[data-keyframe-id]");
    if (!_0x4b5e42) {
      return;
    }
    event.preventDefault();
    _0x31b27e?.(_0x4b5e42.dataset.keyframeId);
  });
  syncStaticText(element);
  return element;
}
export function renderCameraTimelinePanel(element_1962cf, _0x64ffc0, {
  currentTime: _0x14942a,
  isPlaying: _0x265463
} = {}) {
  if (!element_1962cf) {
    return;
  }
  const cameraTimeline = normalizeCameraTimeline(_0x64ffc0);
  const _0x1e9aca = Math.max(0, Math.min(cameraTimeline.duration, Number.isFinite(_0x14942a) ? _0x14942a : cameraTimeline.currentTime));
  const _0x18906e = element_1962cf.querySelector(".panorama-camera-timeline__track");
  if (_0x18906e) {
    _0x18906e.max = String(cameraTimeline.duration);
    _0x18906e.step = String(1 / cameraTimeline.fps);
    _0x18906e.value = String(_0x1e9aca);
  }
  const _0x57bdf3 = element_1962cf.querySelector(".panorama-camera-timeline__time");
  if (_0x57bdf3) {
    _0x57bdf3.textContent = formatTime(_0x1e9aca);
  }
  const _0x5c2ab7 = element_1962cf.querySelector(".panorama-camera-timeline__duration");
  if (_0x5c2ab7) {
    _0x5c2ab7.value = String(cameraTimeline.duration);
  }
  const _0x5746cc = element_1962cf.querySelector(".panorama-camera-timeline__fps");
  if (_0x5746cc) {
    _0x5746cc.value = String(cameraTimeline.fps);
  }
  const _0x57a262 = element_1962cf.querySelector(".panorama-camera-timeline__loop input");
  if (_0x57a262) {
    _0x57a262.checked = cameraTimeline.loop;
  }
  syncStaticText(element_1962cf, {
    isPlaying: _0x265463
  });
  const element_ab3be5 = element_1962cf.querySelector(".panorama-camera-timeline__markers");
  if (element_ab3be5) {
    element_ab3be5.replaceChildren(...cameraTimeline.keyframes.map(_0x427bc1 => {
      const element = document.createElement("button");
      element.type = "button";
      element.className = "panorama-camera-timeline__marker";
      element.dataset.keyframeId = _0x427bc1.id;
      element.dataset.keyframeTime = String(_0x427bc1.time);
      const _0x1e9143 = Math.round(_0x427bc1.time * cameraTimeline.fps);
      const _0x314813 = cameraTimeline.duration > 0 ? _0x427bc1.time / cameraTimeline.duration * 100 : 0;
      element.style.setProperty("--panorama-keyframe-position", _0x314813 + "%");
      element.title = sceneText("keyframeTitle", {
        time: formatTime(_0x427bc1.time),
        frame: _0x1e9143
      });
      element.setAttribute("aria-label", sceneText("keyframeAria", {
        time: formatTime(_0x427bc1.time),
        frame: _0x1e9143
      }));
      element.classList.toggle("is-current", Math.abs(_0x427bc1.time - _0x1e9aca) <= 0.5 / cameraTimeline.fps);
      return element;
    }));
  }
}
export function setCameraTimelineDisplayTime(element_22f7a0, _0xe0cb0) {
  if (!element_22f7a0) {
    return;
  }
  const _0x598e6b = element_22f7a0.querySelector(".panorama-camera-timeline__track");
  const _0xbfbfc3 = element_22f7a0.querySelector(".panorama-camera-timeline__time");
  if (_0x598e6b) {
    _0x598e6b.value = String(_0xe0cb0);
  }
  if (_0xbfbfc3) {
    _0xbfbfc3.textContent = formatTime(_0xe0cb0);
  }
}
