import { SCENE_ASSET_COUNT, getSceneAssetCategories, searchSceneAssets } from "../../modules/panoramaSceneNode/sceneAssetCatalog.js";
import { t } from "../../i18n/index.js";
function sceneText(_0x51dbc5, _0x5b13a1 = {}) {
  return t("panoramaSceneNode.assets." + _0x51dbc5, _0x5b13a1);
}
function syncStaticText(element_302e35) {
  const _0xab4c4b = element_302e35.querySelector(".panorama-asset-browser__title");
  if (_0xab4c4b) {
    _0xab4c4b.textContent = sceneText("title", {
      count: SCENE_ASSET_COUNT
    });
  }
  const element_210178 = element_302e35.querySelector(".panorama-asset-browser__category");
  if (element_210178) {
    element_210178.setAttribute("aria-label", sceneText("categoryAria"));
    Array.from(element_210178.options).forEach(_0x5e33aa => {
      _0x5e33aa.textContent = sceneText("categories." + _0x5e33aa.value);
    });
  }
  const element_510ff0 = element_302e35.querySelector(".panorama-asset-browser__search");
  if (element_510ff0) {
    element_510ff0.placeholder = sceneText("searchPlaceholder");
    element_510ff0.setAttribute("aria-label", sceneText("searchAria"));
  }
  const _0x16ff4b = element_302e35.querySelector(".panorama-asset-browser__empty");
  if (_0x16ff4b) {
    _0x16ff4b.textContent = sceneText("empty");
  }
}
function renderResults(element_4bdfcb) {
  const element_e8fc8c = element_4bdfcb.querySelector(".panorama-asset-browser__results");
  if (!element_e8fc8c) {
    return;
  }
  const value = element_4bdfcb.querySelector(".panorama-asset-browser__search")?.value || "";
  const value2 = element_4bdfcb.querySelector(".panorama-asset-browser__category")?.value || "all";
  const _0xe0b3a8 = searchSceneAssets({
    query: value,
    category: value2,
    limit: 120
  });
  element_e8fc8c.replaceChildren(..._0xe0b3a8.map(_0xc4b878 => {
    const element = document.createElement("button");
    element.type = "button";
    element.className = "panorama-asset-browser__item";
    element.dataset.assetId = _0xc4b878.id;
    element.dataset.assetPrimitive = _0xc4b878.parts[0]?.primitive || "box";
    element.title = _0xc4b878.name;
    const element2 = document.createElement("span");
    element2.className = "panorama-asset-browser__preview";
    element2.dataset.assetPrimitive = _0xc4b878.parts[0]?.primitive || "box";
    const element3 = document.createElement("span");
    element3.className = "panorama-asset-browser__label";
    element3.textContent = _0xc4b878.name;
    element.append(element2, element3);
    return element;
  }));
  const _0x64f4b2 = element_4bdfcb.querySelector(".panorama-asset-browser__empty");
  if (_0x64f4b2) {
    _0x64f4b2.hidden = _0xe0b3a8.length > 0;
  }
}
export function createSceneAssetBrowser({
  onSelect: _0x21eed6
} = {}) {
  const element = document.createElement("div");
  element.className = "panorama-asset-browser";
  element.dataset.uiStop = "1";
  const element2 = document.createElement("div");
  element2.className = "panorama-asset-browser__header";
  const element3 = document.createElement("strong");
  element3.className = "panorama-asset-browser__title";
  const element4 = document.createElement("select");
  element4.className = "panorama-asset-browser__category";
  element4.append(...["all", ...getSceneAssetCategories()].map(_0xd7df9d => {
    const element5 = document.createElement("option");
    element5.value = _0xd7df9d;
    return element5;
  }));
  element2.append(element3, element4);
  const element5 = document.createElement("input");
  element5.type = "search";
  element5.className = "panorama-asset-browser__search";
  const element6 = document.createElement("div");
  element6.className = "panorama-asset-browser__results";
  const element7 = document.createElement("div");
  element7.className = "panorama-asset-browser__empty";
  element7.hidden = true;
  element.append(element2, element5, element6, element7);
  element5.addEventListener("input", () => renderResults(element));
  element4.addEventListener("change", () => renderResults(element));
  element6.addEventListener("click", _0x1ef462 => {
    const _0xa2e321 = _0x1ef462.target?.closest?.("[data-asset-id]");
    if (!_0xa2e321) {
      return;
    }
    _0x21eed6?.(_0xa2e321.dataset.assetId);
  });
  syncStaticText(element);
  renderResults(element);
  return element;
}
export function renderSceneAssetBrowser(_0x2e5605) {
  if (!_0x2e5605) {
    return;
  }
  syncStaticText(_0x2e5605);
  renderResults(_0x2e5605);
}
