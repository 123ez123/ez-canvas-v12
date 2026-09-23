import { PANORAMA_CHARACTER_BONES, listMannequinPosePresets, normalizeBonePose } from "../../modules/panoramaSceneNode/poseCatalog.js";
import { t } from "../../i18n/index.js";
function sceneText(_0x4749c6, _0x521697 = {}) {
  return t("panoramaSceneNode.poseEditor." + _0x4749c6, _0x521697);
}
function syncStaticText(element_1a5de1) {
  const _0x3f3f0d = element_1a5de1.querySelector(".panorama-pose-panel__title");
  if (_0x3f3f0d) {
    _0x3f3f0d.textContent = sceneText("title");
  }
  const element_5d9703 = element_1a5de1.querySelector(".panorama-pose-panel__preset");
  if (element_5d9703) {
    element_5d9703.setAttribute("aria-label", sceneText("presetAria"));
  }
  const _0x4ed7e7 = element_5d9703?.querySelector?.("[value=\"custom\"]");
  if (_0x4ed7e7) {
    _0x4ed7e7.textContent = sceneText("custom");
  }
  const element_41e06b = element_1a5de1.querySelector(".panorama-pose-panel__bone");
  if (element_41e06b) {
    element_41e06b.setAttribute("aria-label", sceneText("boneAria"));
    Array.from(element_41e06b.options).forEach(_0x7f585b => {
      _0x7f585b.textContent = sceneText("bones." + _0x7f585b.value);
    });
  }
  const _0x2126cf = element_1a5de1.querySelector(".panorama-pose-panel__save");
  if (_0x2126cf) {
    _0x2126cf.textContent = sceneText("saveCustom");
  }
}
function syncCustomPoseOptions(element_43453b, _0x1077ff) {
  const element_443ef0 = element_43453b.querySelector(".panorama-pose-panel__preset");
  if (!element_443ef0) {
    return;
  }
  element_443ef0.querySelectorAll("[data-custom-pose-option]").forEach(_0x4b3eb5 => _0x4b3eb5.remove());
  (Array.isArray(_0x1077ff?.customPoses) ? _0x1077ff.customPoses : []).forEach(_0x4ea804 => {
    if (!_0x4ea804?.id || _0x4ea804.id === "custom") {
      return;
    }
    const element = document.createElement("option");
    element.value = _0x4ea804.id;
    element.dataset.customPoseOption = "1";
    element.textContent = _0x4ea804.name || sceneText("custom");
    element_443ef0.appendChild(element);
  });
}
function selectedMannequin(_0x427ed8) {
  if (_0x427ed8?.selection?.selectedObjectType !== "mannequin") {
    return null;
  }
  const selectedObjectId = _0x427ed8.selection.selectedObjectId;
  return _0x427ed8.mannequins?.find(_0x1f87d8 => _0x1f87d8.id === selectedObjectId) || null;
}
function radiansToDegrees(_0x55b8a1) {
  return Math.round((Number(_0x55b8a1) || 0) * 180 / Math.PI);
}
function degreesToRadians(_0x3aefde) {
  return (Number(_0x3aefde) || 0) * Math.PI / 180;
}
function syncAxisControls(element_29bc5f) {
  const value = element_29bc5f.querySelector(".panorama-pose-panel__bone")?.value || "pelvis";
  const _0x1e567e = element_29bc5f._draftBonePose?.[value] || {
    x: 0,
    y: 0,
    z: 0
  };
  element_29bc5f.querySelectorAll("[data-pose-axis]").forEach(_0x4812e0 => {
    const poseAxis = _0x4812e0.dataset.poseAxis;
    _0x4812e0.value = String(radiansToDegrees(_0x1e567e[poseAxis]));
    const _0x5e60ad = element_29bc5f.querySelector("[data-pose-value=\"" + poseAxis + "\"]");
    if (_0x5e60ad) {
      _0x5e60ad.textContent = _0x4812e0.value + "°";
    }
  });
}
function updateDraftFromControl(element_69b98, _0x2aa4a5) {
  const value = element_69b98.querySelector(".panorama-pose-panel__bone")?.value || "pelvis";
  const poseAxis = _0x2aa4a5.dataset.poseAxis;
  const _0x200173 = element_69b98._draftBonePose?.[value] || {
    x: 0,
    y: 0,
    z: 0
  };
  element_69b98._draftBonePose = normalizeBonePose({
    ...(element_69b98._draftBonePose || {}),
    [value]: {
      ..._0x200173,
      [poseAxis]: degreesToRadians(_0x2aa4a5.value)
    }
  });
  const _0x3c6d4a = element_69b98.querySelector("[data-pose-value=\"" + poseAxis + "\"]");
  if (_0x3c6d4a) {
    _0x3c6d4a.textContent = _0x2aa4a5.value + "°";
  }
}
export function createMannequinPosePanel({
  onApplyPreset: _0x2aa830,
  onPreview: _0x416f01,
  onCommit: _0x350535,
  onSaveCustom: _0x3f0a1c
} = {}) {
  const element = document.createElement("div");
  element.className = "panorama-pose-panel";
  element.dataset.uiStop = "1";
  element._draftBonePose = {};
  const element2 = document.createElement("div");
  element2.className = "panorama-pose-panel__header";
  const element3 = document.createElement("strong");
  element3.className = "panorama-pose-panel__title";
  const element4 = document.createElement("select");
  element4.className = "panorama-pose-panel__preset";
  element4.append(...listMannequinPosePresets().map(_0x5e76dc => {
    const element5 = document.createElement("option");
    element5.value = _0x5e76dc.id;
    element5.textContent = _0x5e76dc.name;
    return element5;
  }));
  const element5 = document.createElement("option");
  element5.value = "custom";
  element4.appendChild(element5);
  element2.append(element3, element4);
  const element6 = document.createElement("div");
  element6.className = "panorama-pose-panel__bone-row";
  const element7 = document.createElement("select");
  element7.className = "panorama-pose-panel__bone";
  element7.append(...PANORAMA_CHARACTER_BONES.map(_0x4ff734 => {
    const element8 = document.createElement("option");
    element8.value = _0x4ff734;
    return element8;
  }));
  element7.value = "pelvis";
  element6.appendChild(element7);
  const element8 = document.createElement("div");
  element8.className = "panorama-pose-panel__sliders";
  ["x", "y", "z"].forEach(_0x292fd5 => {
    const element9 = document.createElement("label");
    element9.className = "panorama-pose-panel__axis";
    const element10 = document.createElement("span");
    element10.textContent = _0x292fd5.toUpperCase();
    const element11 = document.createElement("input");
    element11.type = "range";
    element11.min = "-180";
    element11.max = "180";
    element11.step = "1";
    element11.value = "0";
    element11.dataset.poseAxis = _0x292fd5;
    const element12 = document.createElement("output");
    element12.dataset.poseValue = _0x292fd5;
    element12.textContent = "0°";
    element9.append(element10, element11, element12);
    element8.appendChild(element9);
  });
  const element9 = document.createElement("button");
  element9.type = "button";
  element9.className = "panorama-pose-panel__save";
  element.append(element2, element6, element8, element9);
  element4.addEventListener("change", () => {
    if (element4.value === "custom") {
      return;
    }
    _0x2aa830?.(element4.value);
  });
  element7.addEventListener("change", () => syncAxisControls(element));
  element8.addEventListener("input", _0x176a35 => {
    const _0x4f6c7a = _0x176a35.target?.closest?.("[data-pose-axis]");
    if (!_0x4f6c7a) {
      return;
    }
    updateDraftFromControl(element, _0x4f6c7a);
    _0x416f01?.(element._draftBonePose);
  });
  element8.addEventListener("change", _0x467447 => {
    const _0x30133e = _0x467447.target?.closest?.("[data-pose-axis]");
    if (!_0x30133e) {
      return;
    }
    updateDraftFromControl(element, _0x30133e);
    _0x350535?.(element._draftBonePose);
  });
  element9.addEventListener("click", () => {
    _0x3f0a1c?.({
      name: sceneText("customName", {
        suffix: Date.now().toString().slice(-4)
      }),
      bones: element._draftBonePose
    });
  });
  syncStaticText(element);
  return element;
}
export function renderMannequinPosePanel(element_37cf1e, _0x218a07) {
  if (!element_37cf1e) {
    return;
  }
  syncStaticText(element_37cf1e);
  syncCustomPoseOptions(element_37cf1e, _0x218a07);
  const _0x2df7c1 = selectedMannequin(_0x218a07);
  element_37cf1e.dataset.mannequinId = _0x2df7c1?.id || "";
  element_37cf1e.classList.toggle("is-disabled", !_0x2df7c1);
  element_37cf1e.querySelectorAll("select, input, button").forEach(_0xf3ac6f => {
    _0xf3ac6f.disabled = !_0x2df7c1;
  });
  if (!_0x2df7c1) {
    return;
  }
  element_37cf1e._draftBonePose = normalizeBonePose(_0x2df7c1.bonePose);
  const _0x192ac6 = element_37cf1e.querySelector(".panorama-pose-panel__preset");
  if (_0x192ac6) {
    const _0x51ab51 = _0x2df7c1.poseId === "custom" && _0x2df7c1.customPoseId ? _0x2df7c1.customPoseId : _0x2df7c1.poseId || "neutral";
    _0x192ac6.value = Array.from(_0x192ac6.options).some(_0x33030e => _0x33030e.value === _0x51ab51) ? _0x51ab51 : "custom";
  }
  syncAxisControls(element_37cf1e);
}
