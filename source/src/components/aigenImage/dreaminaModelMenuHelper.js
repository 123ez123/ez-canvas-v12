import { getModelManifest, getModelsByKind, resolveModelExecution } from "../../manifests/index.js";
import { renderNodeMenuGroup, renderNodeMenuItem } from "../shared/nodeModelMenu.js";
import { positionNodeSubmenu } from "../shared/nodeFooterControls.js";
import { t } from "../../i18n/index.js";
const DREAMINA_IMAGE_ALLOWED_RATIOS = new Set(["21:9", "16:9", "3:2", "4:3", "1:1", "3:4", "2:3", "9:16"]);
const DREAMINA_IMAGE_ADAPTIVE_RATIO_OPTIONS = [{
  label: "21:9",
  calc: 21 / 9
}, {
  label: "16:9",
  calc: 16 / 9
}, {
  label: "3:2",
  calc: 3 / 2
}, {
  label: "4:3",
  calc: 4 / 3
}, {
  label: "1:1",
  calc: 1
}, {
  label: "3:4",
  calc: 3 / 4
}, {
  label: "2:3",
  calc: 2 / 3
}, {
  label: "9:16",
  calc: 9 / 16
}];
const DREAMINA_IMAGE_ALLOWED_SIZES = new Set(["2K", "4K"]);
const DREAMINA_IMAGE_MENU_ICON_HTML = "<img src=\"images/jimeng.png\" class=\"node-menu-icon\" alt=\"dreamina\">";
function getDreaminaImageMenuMeta(_0x2612cb) {
  const imageMenu = _0x2612cb?.extensions?.imageMenu;
  if (imageMenu && imageMenu.group === "dreamina") {
    return imageMenu;
  } else {
    return null;
  }
}
function getDreaminaImageManifest(_0x268d09) {
  const modelManifest = getModelManifest(_0x268d09);
  if (getDreaminaImageMenuMeta(modelManifest)) {
    return modelManifest;
  } else {
    return null;
  }
}
export function getDreaminaImageModelMenuOptions() {
  return getModelsByKind("image").filter(_0x22bb4a => getDreaminaImageMenuMeta(_0x22bb4a)).sort((_0x37c2d6, _0x586631) => {
    const dreaminaImageMenuMeta = getDreaminaImageMenuMeta(_0x37c2d6);
    const dreaminaImageMenuMeta2 = getDreaminaImageMenuMeta(_0x586631);
    return (dreaminaImageMenuMeta?.order || 0) - (dreaminaImageMenuMeta2?.order || 0);
  }).map(_0x522ad2 => {
    const dreaminaImageMenuMeta = getDreaminaImageMenuMeta(_0x522ad2);
    return {
      model: _0x522ad2.modelId,
      title: dreaminaImageMenuMeta.title || _0x522ad2.displayName || _0x522ad2.modelId,
      subtitle: dreaminaImageMenuMeta.subtitle || _0x522ad2.description || "",
      default: dreaminaImageMenuMeta.default === true
    };
  });
}
export function getDefaultDreaminaImageModelId() {
  const dreaminaImageModelMenuOptions = getDreaminaImageModelMenuOptions();
  return dreaminaImageModelMenuOptions.find(_0x4b1b9c => _0x4b1b9c.default === true)?.model || dreaminaImageModelMenuOptions[0]?.model || "";
}
export const DREAMINA_IMAGE_MODEL_VERSIONS = Object.freeze(getDreaminaImageModelMenuOptions().map(_0x3f491c => getDreaminaRuntimeModelVersion(_0x3f491c.model)).filter(Boolean));
function getDreaminaRuntimeModelVersion(_0x3583da) {
  const modelExecution = resolveModelExecution(_0x3583da, {
    providerHint: "dreamina"
  });
  return String(modelExecution?.executionManifest?.extensions?.dreaminaImage?.modelVersion || "").trim();
}
export function normalizeDreaminaImageModel(_0x227918, _0x562904) {
  const _0x342b71 = String(_0x227918 || "").trim();
  const _0x363917 = String(_0x562904 || "").trim().toLowerCase();
  const dreaminaImageManifest = getDreaminaImageManifest(_0x342b71);
  if (dreaminaImageManifest) {
    return dreaminaImageManifest.modelId;
  }
  if (!_0x342b71 && _0x363917 === "dreamina") {
    return getDefaultDreaminaImageModelId();
  }
  return _0x342b71;
}
export function getDreaminaImageModelVersion(_0x4a1194, _0x1efea4) {
  const dreaminaImageModel = normalizeDreaminaImageModel(_0x4a1194, _0x1efea4);
  if (!dreaminaImageModel.startsWith("dreamina/")) {
    return "";
  }
  return getDreaminaRuntimeModelVersion(dreaminaImageModel);
}
function getDreaminaImageSizeField(_0x30a4c4 = "") {
  const dreaminaImageManifest = getDreaminaImageManifest(_0x30a4c4);
  if (Array.isArray(dreaminaImageManifest?.uiSchema?.fields)) {
    return dreaminaImageManifest.uiSchema.fields.find(_0x848019 => _0x848019?.id === "imageSize");
  } else {
    return null;
  }
}
function getDreaminaImageAllowedSizes(_0x524d33 = "") {
  const dreaminaImageSizeField = getDreaminaImageSizeField(_0x524d33);
  const _0x3ae7b9 = Array.isArray(dreaminaImageSizeField?.options) ? dreaminaImageSizeField.options.map(_0x45a491 => String(_0x45a491?.value || "").trim().toUpperCase()).filter(Boolean) : [];
  if (_0x3ae7b9.length > 0) {
    return new Set(_0x3ae7b9);
  } else {
    return DREAMINA_IMAGE_ALLOWED_SIZES;
  }
}
export function normalizeDreaminaImageSize(_0x5e7999, _0x16ed37 = "") {
  const _0x52db3f = String(_0x5e7999 || "").trim().toUpperCase();
  const dreaminaImageSizeField = getDreaminaImageSizeField(_0x16ed37);
  const dreaminaImageAllowedSizes = getDreaminaImageAllowedSizes(_0x16ed37);
  if (dreaminaImageAllowedSizes.has(_0x52db3f)) {
    return _0x52db3f;
  }
  const _0x450ec6 = String(dreaminaImageSizeField?.defaultValue || "2K").trim().toUpperCase();
  if (dreaminaImageAllowedSizes.has(_0x450ec6)) {
    return _0x450ec6;
  } else {
    return "2K";
  }
}
export function normalizeDreaminaImageAspectRatio(_0xca7ea0) {
  const _0x2e6817 = String(_0xca7ea0 || "").trim();
  if (!_0x2e6817) {
    return _0x2e6817;
  }
  if (_0x2e6817 === "auto") {
    return "自适应";
  }
  if (_0x2e6817 === "5:4") {
    return "4:3";
  }
  if (_0x2e6817 === "4:5") {
    return "3:4";
  }
  return _0x2e6817;
}
export function isDreaminaImageRatioSupported(_0x1612f2) {
  const _0x30bbb2 = String(_0x1612f2 || "").trim();
  if (!_0x30bbb2 || _0x30bbb2 === "自适应" || _0x30bbb2 === "auto") {
    return true;
  }
  return DREAMINA_IMAGE_ALLOWED_RATIOS.has(_0x30bbb2);
}
export function pickClosestDreaminaImageAspectRatio(_0x2702c8, _0x23a5cd) {
  const _0x57e79f = Number(_0x2702c8);
  const _0x145a7d = Number(_0x23a5cd);
  if (!Number.isFinite(_0x57e79f) || !(_0x57e79f > 0) || !Number.isFinite(_0x145a7d) || !(_0x145a7d > 0)) {
    return "1:1";
  }
  const _0x26018e = _0x57e79f / _0x145a7d;
  let _0x2d2f8c = DREAMINA_IMAGE_ADAPTIVE_RATIO_OPTIONS[0];
  let _0xc5283c = Math.abs(_0x26018e - _0x2d2f8c.calc);
  for (let _0x4c932e = 1; _0x4c932e < DREAMINA_IMAGE_ADAPTIVE_RATIO_OPTIONS.length; _0x4c932e += 1) {
    const _0x2dba4d = DREAMINA_IMAGE_ADAPTIVE_RATIO_OPTIONS[_0x4c932e];
    const _0x74740c = Math.abs(_0x26018e - _0x2dba4d.calc);
    if (_0x74740c < _0xc5283c) {
      _0xc5283c = _0x74740c;
      _0x2d2f8c = _0x2dba4d;
    }
  }
  return _0x2d2f8c.label;
}
export function buildDreaminaImageNodeNormalizationPatch(_0xeab0dc) {
  const _0x22d2e4 = _0xeab0dc && typeof _0xeab0dc === "object" ? _0xeab0dc : {};
  if (!isDreaminaImageModel(_0x22d2e4.model, _0x22d2e4.provider)) {
    return null;
  }
  const dreaminaImageModel = normalizeDreaminaImageModel(_0x22d2e4.model, _0x22d2e4.provider);
  const dreaminaImageSize = normalizeDreaminaImageSize(_0x22d2e4.imageSize, dreaminaImageModel);
  const dreaminaImageAspectRatio = normalizeDreaminaImageAspectRatio(_0x22d2e4.aspectRatio);
  const _0x24dba8 = {};
  if (dreaminaImageModel && dreaminaImageModel !== String(_0x22d2e4.model || "").trim()) {
    _0x24dba8.model = dreaminaImageModel;
  }
  if (String(_0x22d2e4.provider || "").trim().toLowerCase() !== "dreamina") {
    _0x24dba8.provider = "dreamina";
  }
  if (dreaminaImageSize !== String(_0x22d2e4.imageSize || "2K").trim().toUpperCase()) {
    _0x24dba8.imageSize = dreaminaImageSize;
  }
  if (dreaminaImageAspectRatio && !isDreaminaImageRatioSupported(dreaminaImageAspectRatio)) {
    _0x24dba8.aspectRatio = "1:1";
  } else if (dreaminaImageAspectRatio && dreaminaImageAspectRatio !== String(_0x22d2e4.aspectRatio || "").trim()) {
    _0x24dba8.aspectRatio = dreaminaImageAspectRatio;
  }
  if (Object.keys(_0x24dba8).length > 0) {
    return _0x24dba8;
  } else {
    return null;
  }
}
export function isDreaminaImageModel(_0x315555, _0x2c133d) {
  const _0x3d3f23 = String(_0x315555 || "").trim();
  const _0x154b1a = String(_0x2c133d || "").trim().toLowerCase();
  return _0x154b1a === "dreamina" || _0x3d3f23.startsWith("dreamina/");
}
export function getDreaminaImageTriggerIconHTML() {
  return "<img src=\"images/jimeng.png\" class=\"image-model-trigger-icon image-model-trigger-icon-dreamina\" alt=\"" + t("aigenImage.dreamina.alt") + "\">";
}
export function getDreaminaImageMenuGroupHTML(_0x5b48a1) {
  const _0x390835 = String(_0x5b48a1 || "").trim();
  const _0x483b20 = isDreaminaImageModel(_0x390835, "") ? normalizeDreaminaImageModel(_0x390835, "dreamina") : "";
  const _0x44f74c = _0x5a4bf0 => {
    const _0x4b1fc7 = _0x483b20 === _0x5a4bf0.model;
    return renderNodeMenuItem({
      modelId: _0x5a4bf0.model,
      provider: "dreamina",
      label: _0x5a4bf0.title,
      description: _0x5a4bf0.subtitle,
      iconHtml: DREAMINA_IMAGE_MENU_ICON_HTML,
      active: _0x4b1fc7
    });
  };
  return renderNodeMenuGroup({
    id: "dreamina",
    headerClass: "dreamina-group-header",
    submenuClass: "dreamina-submenu",
    toggleAttr: "data-dreamina-toggle",
    label: t("aigenImage.dreamina.label"),
    subtitle: t("aigenImage.dreamina.subtitle"),
    iconHtml: DREAMINA_IMAGE_MENU_ICON_HTML,
    itemsHtml: getDreaminaImageModelMenuOptions().map(_0x12266f => _0x44f74c(_0x12266f)).join("")
  });
}
export function setDreaminaImageTriggerIcon(_0x340181) {
  if (!_0x340181) {
    return;
  }
  const firstElementChild = _0x340181.firstElementChild;
  if (!firstElementChild) {
    return;
  }
  const element = document.createElement("img");
  element.src = "images/jimeng.png";
  element.className = "image-model-trigger-icon image-model-trigger-icon-dreamina";
  firstElementChild.replaceWith(element);
}
export function bindDreaminaImageMenu(_0x2fc018) {
  const {
    modelMenu: modelMenu,
    modelTrigger: modelTrigger,
    modelLabel: modelLabel,
    nodeId: nodeId,
    store: store,
    buildModelPatch: buildModelPatch,
    afterSelect: afterSelect
  } = _0x2fc018 || {};
  if (!modelMenu || !modelTrigger || !modelLabel || !nodeId || !store) {
    return null;
  }
  const element_4a1076 = modelMenu.querySelector("[data-dreamina-toggle]");
  const element_14e20d = modelMenu.querySelector(".dreamina-submenu");
  if (!element_4a1076 || !element_14e20d) {
    return null;
  }
  let _0x1f3a4e = null;
  const _0x1802b2 = () => {
    if (_0x1f3a4e) {
      clearTimeout(_0x1f3a4e);
      _0x1f3a4e = null;
    }
    positionNodeSubmenu(element_4a1076, element_14e20d);
  };
  const _0x39b2f6 = () => {
    if (_0x1f3a4e) {
      clearTimeout(_0x1f3a4e);
    }
    _0x1f3a4e = setTimeout(() => {
      element_14e20d.style.display = "none";
    }, 120);
  };
  element_4a1076.addEventListener("mouseenter", _0x1802b2);
  element_4a1076.addEventListener("mouseleave", _0x39b2f6);
  element_14e20d.addEventListener("mouseenter", _0x1802b2);
  element_14e20d.addEventListener("mouseleave", _0x39b2f6);
  element_14e20d.querySelectorAll(".floating-menu-item").forEach(element_2adb74 => {
    element_2adb74.addEventListener("click", event_51a327 => {
      event_51a327.stopPropagation();
      const _0xdf4d42 = String(element_2adb74.dataset.value || getDefaultDreaminaImageModelId()).trim();
      const _0x9a48dd = String(element_2adb74.dataset.provider || "dreamina").trim();
      const _0x317e21 = element_2adb74.querySelector(".fmi-title");
      modelLabel.textContent = _0x317e21 ? _0x317e21.textContent : _0xdf4d42;
      modelMenu.querySelectorAll(".floating-menu-item").forEach(element_fe1948 => element_fe1948.classList.remove("active"));
      element_2adb74.classList.add("active");
      modelMenu.classList.remove("show");
      element_14e20d.style.display = "none";
      const _0x4896a3 = store.getState?.().nodes?.[nodeId] || {};
      const _0x42583c = typeof buildModelPatch === "function" ? buildModelPatch(_0x4896a3, _0xdf4d42, _0x9a48dd) : {
        model: _0xdf4d42,
        provider: _0x9a48dd
      };
      store.updateNodeData(nodeId, _0x42583c);
      setDreaminaImageTriggerIcon(modelTrigger);
      afterSelect?.({
        item: element_2adb74,
        model: _0xdf4d42,
        provider: _0x9a48dd,
        latestNode: _0x4896a3,
        patch: _0x42583c,
        modelMenu: modelMenu,
        submenu: element_14e20d,
        modelTrigger: modelTrigger
      });
    });
  });
  return {
    header: element_4a1076,
    submenu: element_14e20d
  };
}
