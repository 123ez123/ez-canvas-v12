import { t } from "../../i18n/index.js";
export const PANORAMA_MANNEQUIN_COLOR_OPTIONS = Object.freeze([["red", "red"], ["green", "green"], ["blue", "blue"], ["yellow", "yellow"], ["purple", "purple"], ["cyan", "cyan"], ["white", "white"]]);
export const PANORAMA_MANNEQUIN_GENDER_OPTIONS = Object.freeze([["male", "male", "<svg viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" width=\"14\" height=\"14\" aria-hidden=\"true\"><circle cx=\"10\" cy=\"14\" r=\"5\"/><path d=\"M14.5 9.5 21 3\"/><path d=\"M16 3h5v5\"/></svg>"], ["female", "female", "<svg viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" width=\"14\" height=\"14\" aria-hidden=\"true\"><circle cx=\"12\" cy=\"8\" r=\"5\"/><path d=\"M12 13v8\"/><path d=\"M9 18h6\"/></svg>"]]);
function panoramaSceneText(_0x1cb8ee, _0x27a746 = {}) {
  return t("panoramaSceneNode." + _0x1cb8ee, _0x27a746);
}
export function getPanoramaMannequinColorLabel(_0x992d12) {
  return panoramaSceneText("mannequin.colors." + _0x992d12);
}
export function getPanoramaMannequinGenderLabel(_0x5523fc) {
  return panoramaSceneText("mannequin.genders." + (_0x5523fc === "female" ? "female" : "male"));
}
export function resolvePanoramaSceneColorToken(_0x719c15) {
  if (_0x719c15 === "yellow") {
    return "gold";
  }
  return _0x719c15;
}
export function createMannequinQuickMenu({
  onSelectColor: _0x4dd912,
  onSelectGender: _0x50bd60
} = {}) {
  const element = document.createElement("div");
  element.className = "panorama-mannequin-menu";
  element.dataset.uiStop = "1";
  element.dataset.activeGender = "male";
  const element2 = document.createElement("div");
  element2.className = "panorama-mannequin-menu__title";
  element2.textContent = panoramaSceneText("mannequin.title");
  element.appendChild(element2);
  const element3 = document.createElement("div");
  element3.className = "panorama-mannequin-menu__row panorama-mannequin-menu__genders";
  element.appendChild(element3);
  PANORAMA_MANNEQUIN_GENDER_OPTIONS.forEach(([_0x447dc6,, _0x4d079b]) => {
    const panoramaMannequinGenderLabel = getPanoramaMannequinGenderLabel(_0x447dc6);
    const element4 = document.createElement("button");
    element4.type = "button";
    element4.className = "panorama-mannequin-menu__gender-btn";
    element4.dataset.gender = _0x447dc6;
    if (_0x447dc6 === "male") {
      element4.classList.add("is-active");
    }
    element4.setAttribute("aria-label", panoramaSceneText("mannequin.setGenderAria", {
      label: panoramaMannequinGenderLabel
    }));
    element4.innerHTML = _0x4d079b;
    element4.addEventListener("click", () => {
      element.dataset.activeGender = _0x447dc6;
      _0x50bd60?.({
        gender: _0x447dc6
      });
    });
    element3.appendChild(element4);
  });
  const element4 = document.createElement("div");
  element4.className = "panorama-mannequin-menu__row panorama-mannequin-menu__colors";
  element.appendChild(element4);
  PANORAMA_MANNEQUIN_COLOR_OPTIONS.forEach(([_0xfffb99]) => {
    const panoramaMannequinColorLabel = getPanoramaMannequinColorLabel(_0xfffb99);
    const element5 = document.createElement("button");
    element5.type = "button";
    element5.className = "panorama-mannequin-menu__color-btn";
    element5.dataset.colorKey = _0xfffb99;
    if (_0xfffb99 === "blue") {
      element5.classList.add("is-active");
    }
    element5.setAttribute("aria-label", panoramaSceneText("mannequin.createColorAria", {
      label: panoramaMannequinColorLabel
    }));
    element5.addEventListener("click", () => {
      const _0x355011 = element.dataset.activeGender === "female" ? "female" : "male";
      _0x4dd912?.({
        colorKey: _0xfffb99,
        gender: _0x355011
      });
    });
    element4.appendChild(element5);
  });
  return element;
}
export function renderMannequinQuickMenu(element_3d8fea, _0x43b165) {
  if (!element_3d8fea) {
    return;
  }
  const _0x18a4cf = element_3d8fea.querySelector(".panorama-mannequin-menu__title");
  if (_0x18a4cf) {
    _0x18a4cf.textContent = panoramaSceneText("mannequin.title");
  }
  const _0x25df79 = _0x43b165?.gridPlacement?.gender === "female" ? "female" : "male";
  element_3d8fea.dataset.activeGender = _0x25df79;
  element_3d8fea.querySelectorAll(".panorama-mannequin-menu__gender-btn").forEach(element_1c2272 => {
    const _0x1ab571 = element_1c2272.dataset.gender === "female" ? "female" : "male";
    element_1c2272.setAttribute("aria-label", panoramaSceneText("mannequin.setGenderAria", {
      label: getPanoramaMannequinGenderLabel(_0x1ab571)
    }));
    element_1c2272.classList.toggle("is-active", _0x1ab571 === _0x25df79);
  });
  const colorKey = _0x43b165?.gridPlacement?.colorKey || "blue";
  element_3d8fea.querySelectorAll(".panorama-mannequin-menu__color-btn").forEach(element_2b1a58 => {
    const colorKey = element_2b1a58.dataset.colorKey;
    element_2b1a58.setAttribute("aria-label", panoramaSceneText("mannequin.createColorAria", {
      label: getPanoramaMannequinColorLabel(colorKey)
    }));
    element_2b1a58.classList.toggle("is-active", colorKey === colorKey);
    element_2b1a58.style.setProperty("--panorama-scene-swatch-token", "var(--" + resolvePanoramaSceneColorToken(colorKey) + ")");
  });
}
