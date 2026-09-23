import { onLocaleChange, t } from "../../i18n/index.js";
import { activateMenuKeyboard } from "../../modules/floatingMenuKeyboard.js";
import { bindNodeFooterController, bindNodeModelMenuTrigger, closeNodeFooterMenus } from "../shared/nodeFooterControls.js";
import { escapeNodeMenuHtml } from "../shared/nodeModelMenu.js";
import { buildTextModelSmallIconHTML, buildTextProviderMenuGroupsHTML, findTextModelMenuItem } from "./apimartTextModelMenu.js";
import { getCustomTextModels, saveCustomTextModels } from "./customTextModels.js";
import { API_CONFIG_CHANGED_EVENT } from "../../../api/configApi.js";
import { buildModelProviderProfileSelectionPatch, getModelProviderProfileIds, getNextModelProviderProfileId, resolveModelProviderProfileId } from "../../modules/modelProviderProfileSelection.js";
import { getModelProviderProfileReadiness, getModelProviderProfileShortLabel, getModelProviderProfileStyleId, requestModelProviderProfileSelection, resolveConfiguredModelProviderProfileId } from "../shared/modelProviderProfileControl.js";
import { bindModelCredentialMenu, syncModelCredentialMenu } from "../../modules/modelCredentialUi.js";
export const DEFAULT_AIGEN_TEXT_MODEL_ID = "apimart/kimi-k2-instruct";
const CARET_HTML = "<svg width=\"10\" height=\"10\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" class=\"node-menu-caret\"><polyline points=\"6 9 12 15 18 9\"></polyline></svg>";
const FALLBACK_ICON_HTML = "<svg width=\"12\" height=\"12\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\"><polygon points=\"13 2 3 14 12 14 11 22 21 10 12 10 13 2\"/></svg>";
function resolveModelLabel(_0x49cb51, _0x479fa2) {
  return _0x479fa2?.(_0x49cb51) || findTextModelMenuItem(_0x49cb51)?.title || _0x49cb51 || "选择模型";
}
function resolveTriggerIcon(_0x23cde6, _0x84801b) {
  const textModelSmallIconHTML = buildTextModelSmallIconHTML(_0x23cde6);
  if (textModelSmallIconHTML) {
    return textModelSmallIconHTML;
  }
  if (["custom", "openai"].includes(String(_0x84801b || "").toLowerCase())) {
    return "<div class=\"text-model-icon-small text-model-icon-badge\">OA</div>";
  }
  return FALLBACK_ICON_HTML;
}
export function buildAIGenTextModelMenuMarkup({
  activeModel = DEFAULT_AIGEN_TEXT_MODEL_ID,
  allowedModelIds: _0x20e757
} = {}) {
  const isArray = Array.isArray(_0x20e757);
  const _0xc49a4d = isArray ? "" : "<div class=\"custom-group-header floating-menu-item node-menu-group-header\" data-custom-toggle data-node-menu-submenu=\".custom-submenu\">\n          <div class=\"text-model-icon text-model-icon-badge\">OA</div>\n          <div class=\"fmi-content\">\n            <div class=\"fmi-title\" data-aigen-text-locale=\"customModelTitle\">" + t("aigenText.customModelTitle") + "</div>\n            <div class=\"fmi-sub\" data-aigen-text-locale=\"customModelSubtitle\">" + t("aigenText.customModelSubtitle") + "</div>\n          </div>\n          <svg width=\"10\" height=\"10\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2.5\" class=\"node-menu-caret\"><polyline points=\"9 18 15 12 9 6\"></polyline></svg>\n        </div>\n        <div class=\"custom-submenu node-model-submenu node-menu-submenu\"></div>";
  return _0xc49a4d + "\n        " + buildTextProviderMenuGroupsHTML(activeModel, {
    allowedModelIds: _0x20e757
  });
}
export function renderAIGenTextModelSelectorMarkup({
  modelId = DEFAULT_AIGEN_TEXT_MODEL_ID,
  provider = "",
  providerProfileId = "",
  includeRunningHubInternational = false,
  getDisplayModelName: _0x552c68,
  className = "",
  allowedModelIds: _0x5bcdc1
} = {}) {
  const _0x5844fb = String(modelId || DEFAULT_AIGEN_TEXT_MODEL_ID);
  const modelProviderProfileId = resolveModelProviderProfileId({
    model: _0x5844fb,
    providerProfileId: providerProfileId
  });
  const _0x5a40aa = includeRunningHubInternational ? "<button type=\"button\" class=\"model-provider-profile-selector-toggle" + (getModelProviderProfileIds(_0x5844fb).length > 1 ? "" : " is-hidden") + "\" data-provider-profile-id=\"" + escapeNodeMenuHtml(getModelProviderProfileStyleId(modelProviderProfileId)) + "\" data-provider-profile-value=\"" + escapeNodeMenuHtml(modelProviderProfileId) + "\">" + escapeNodeMenuHtml(getModelProviderProfileShortLabel(modelProviderProfileId)) + "</button>" : "";
  const _0x5f0f91 = ["img-model-pills", "aigen-text-model-selector", className].filter(Boolean).join(" ");
  return "<div class=\"" + escapeNodeMenuHtml(_0x5f0f91) + "\" data-aigen-text-model-selector>\n    <div class=\"img-model-wrap\">\n      <button type=\"button\" class=\"img-pill-btn img-model-btn-trigger\">\n        " + resolveTriggerIcon(_0x5844fb, provider) + "\n        <span class=\"img-model-label\">" + escapeNodeMenuHtml(resolveModelLabel(_0x5844fb, _0x552c68)) + "</span>\n        " + CARET_HTML + "\n      </button>\n      <div class=\"floating-menu img-model-menu node-model-menu\">\n        " + buildAIGenTextModelMenuMarkup({
    activeModel: _0x5844fb,
    allowedModelIds: _0x5bcdc1
  }) + "\n      </div>\n    </div>\n    " + _0x5a40aa + "\n    <div class=\"ui-schema-placement ui-schema-mode-slot\" data-aigen-text-ui-schema-mode-slot hidden></div>\n  </div>";
}
function createCustomModelItem(_0x360aaf, _0x59cb91, _0x568bcd) {
  const element = _0x360aaf.createElement("div");
  element.className = "floating-menu-item custom-model-item" + (_0x568bcd === _0x59cb91 ? " active" : "");
  element.dataset.value = _0x59cb91;
  element.dataset.provider = "custom";
  const element2 = _0x360aaf.createElement("div");
  element2.className = "text-model-icon text-model-icon-badge custom-model-icon";
  element2.textContent = "OA";
  const element3 = _0x360aaf.createElement("span");
  element3.className = "custom-model-label";
  element3.textContent = _0x59cb91;
  const element4 = _0x360aaf.createElement("span");
  element4.className = "custom-model-del";
  element4.textContent = "×";
  element.addEventListener("mouseenter", () => element4.classList.add("show"));
  element.addEventListener("mouseleave", () => element4.classList.remove("show"));
  element.append(element2, element3, element4);
  return {
    item: element,
    remove: element4
  };
}
export function bindAIGenTextModelSelector(_0x2c386c, {
  modelId = DEFAULT_AIGEN_TEXT_MODEL_ID,
  provider = "",
  providerProfileId = "",
  providerProfileIdByModel: _0x548b03 = {},
  getDisplayModelName: _0x4b36c4,
  onChange: _0x4a184d,
  getProfileReadiness = getModelProviderProfileReadiness,
  ensureProfileReady: _0x3ddc51,
  onProfileUnavailable: _0x1e9ae0,
  documentObject = globalThis.document
} = {}) {
  const _0x1550de = _0x2c386c?.matches?.("[data-aigen-text-model-selector]") || _0x2c386c?.dataset?.aigenTextModelSelector !== undefined;
  const element_45991b = _0x1550de ? _0x2c386c : _0x2c386c?.querySelector?.("[data-aigen-text-model-selector]");
  if (!element_45991b || !documentObject) {
    return {
      destroy() {}
    };
  }
  const _0x313d3d = element_45991b.querySelector(".img-model-wrap");
  const _0x431421 = element_45991b.querySelector(".img-model-btn-trigger");
  const _0x30a73a = element_45991b.querySelector(".img-model-menu");
  const _0x191ab3 = element_45991b.querySelector(".img-model-label");
  const element_11e523 = element_45991b.querySelector(".custom-submenu");
  const element_6cb1bf = element_45991b.querySelector(".model-provider-profile-selector-toggle");
  let _0x1328fc = String(modelId || DEFAULT_AIGEN_TEXT_MODEL_ID);
  let _0x27a165 = String(provider || findTextModelMenuItem(_0x1328fc)?.provider || "");
  let _0x390c55 = _0x548b03 && typeof _0x548b03 === "object" ? {
    ..._0x548b03
  } : {};
  let modelProviderProfileId = resolveModelProviderProfileId({
    model: _0x1328fc,
    providerProfileId: providerProfileId
  });
  const _0x534909 = [];
  const _0x18f814 = event_317e2d => event_317e2d.stopPropagation();
  element_45991b.addEventListener("pointerdown", _0x18f814);
  _0x534909.push(() => element_45991b.removeEventListener("pointerdown", _0x18f814));
  const _0x4a15e0 = () => {
    if (_0x191ab3) {
      _0x191ab3.textContent = resolveModelLabel(_0x1328fc, _0x4b36c4);
    }
    const triggerIcon = resolveTriggerIcon(_0x1328fc, _0x27a165);
    const element = documentObject.createElement("template");
    element.innerHTML = triggerIcon.trim();
    const firstElementChild = element.content?.firstElementChild;
    const firstElementChild2 = _0x431421?.firstElementChild;
    if (firstElementChild2 && firstElementChild) {
      firstElementChild2.replaceWith(firstElementChild);
    }
  };
  const _0x34a70d = () => {
    if (!element_6cb1bf) {
      return;
    }
    const modelProviderProfileIds = getModelProviderProfileIds(_0x1328fc);
    const _0x405b49 = modelProviderProfileIds.length > 1;
    element_6cb1bf.classList.toggle("is-hidden", !_0x405b49);
    if (!_0x405b49) {
      return;
    }
    const _0x38056c = {
      model: _0x1328fc,
      providerProfileId: modelProviderProfileId,
      providerProfileIdByModel: _0x390c55
    };
    const modelProviderProfileId2 = resolveModelProviderProfileId(_0x38056c);
    const configuredModelProviderProfileId = resolveConfiguredModelProviderProfileId(_0x38056c, getProfileReadiness);
    let _0x1ab006 = _0x38056c;
    if (configuredModelProviderProfileId && configuredModelProviderProfileId !== modelProviderProfileId2) {
      const modelProviderProfileSelectionPatch = buildModelProviderProfileSelectionPatch(_0x38056c, _0x1328fc, configuredModelProviderProfileId);
      modelProviderProfileId = modelProviderProfileSelectionPatch.providerProfileId;
      _0x390c55 = modelProviderProfileSelectionPatch.providerProfileIdByModel || {};
      _0x1ab006 = {
        ..._0x38056c,
        ...modelProviderProfileSelectionPatch
      };
    }
    const nextModelProviderProfileId = getNextModelProviderProfileId(_0x1ab006);
    const modelProviderProfileShortLabel = getModelProviderProfileShortLabel(configuredModelProviderProfileId);
    const modelProviderProfileShortLabel2 = getModelProviderProfileShortLabel(nextModelProviderProfileId);
    element_6cb1bf.textContent = modelProviderProfileShortLabel;
    element_6cb1bf.dataset.providerProfileId = getModelProviderProfileStyleId(configuredModelProviderProfileId);
    element_6cb1bf.dataset.providerProfileValue = configuredModelProviderProfileId;
    element_6cb1bf.title = "当前" + modelProviderProfileShortLabel + "线路，点击切换到" + modelProviderProfileShortLabel2;
    element_6cb1bf.setAttribute("aria-label", "当前" + modelProviderProfileShortLabel + "线路，点击切换到" + modelProviderProfileShortLabel2);
  };
  const _0x78d332 = (_0x33db79, _0x4415d4, _0x588587) => {
    const _0x9dc81b = String(_0x33db79 || "").trim();
    if (!_0x9dc81b) {
      return;
    }
    const modelProviderProfileSelectionPatch = buildModelProviderProfileSelectionPatch({
      model: _0x1328fc,
      providerProfileId: modelProviderProfileId,
      providerProfileIdByModel: _0x390c55
    }, _0x9dc81b, _0x588587);
    _0x1328fc = _0x9dc81b;
    _0x27a165 = String(_0x4415d4 || findTextModelMenuItem(_0x9dc81b)?.provider || "").trim();
    modelProviderProfileId = modelProviderProfileSelectionPatch.providerProfileId;
    _0x390c55 = modelProviderProfileSelectionPatch.providerProfileIdByModel || {};
    _0x30a73a?.querySelectorAll(".floating-menu-item[data-value]").forEach(element_3a8ffc => {
      element_3a8ffc.classList.toggle("active", element_3a8ffc.dataset.value === _0x1328fc);
    });
    _0x30a73a?.classList.remove("show");
    _0x4a15e0();
    _0x34a70d();
    _0x4a184d?.({
      modelId: _0x1328fc,
      provider: _0x27a165,
      providerProfileId: modelProviderProfileId,
      providerProfileIdByModel: _0x390c55
    });
  };
  const _0x2a2f35 = () => {
    if (!element_11e523) {
      return;
    }
    element_11e523.replaceChildren();
    const customTextModels = getCustomTextModels();
    customTextModels.forEach((_0x5bf6ae, _0x5f01e1) => {
      const {
        item: item,
        remove: remove
      } = createCustomModelItem(documentObject, _0x5bf6ae, _0x1328fc);
      remove.addEventListener("click", event_34fb7f => {
        event_34fb7f.preventDefault();
        event_34fb7f.stopPropagation();
        saveCustomTextModels(customTextModels.filter((_0x43e2a6, _0x3f4e37) => _0x3f4e37 !== _0x5f01e1));
        _0x2a2f35();
      });
      element_11e523.appendChild(item);
    });
    if (customTextModels.length) {
      const element = documentObject.createElement("div");
      element.className = "custom-model-separator";
      element_11e523.appendChild(element);
    }
    const element = documentObject.createElement("div");
    element.className = "floating-menu-item custom-model-add";
    element.innerHTML = "<svg class=\"custom-model-add-icon\" width=\"14\" height=\"14\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\"><line x1=\"12\" y1=\"5\" x2=\"12\" y2=\"19\"/><line x1=\"5\" y1=\"12\" x2=\"19\" y2=\"12\"/></svg><span class=\"custom-model-add-label\">" + t("aigenText.customModel.addModel") + "</span>";
    element.addEventListener("click", event_1ed979 => {
      event_1ed979.preventDefault();
      event_1ed979.stopPropagation();
      element.replaceChildren();
      element.classList.add("editing");
      const element2 = documentObject.createElement("input");
      element2.type = "text";
      element2.className = "custom-model-input";
      element2.placeholder = t("aigenText.customModel.namePlaceholder");
      const element3 = documentObject.createElement("button");
      element3.type = "button";
      element3.className = "custom-model-confirm";
      element3.textContent = t("aigenText.customModel.confirm");
      const _0x18eb75 = () => {
        const _0x4d5934 = element2.value.trim();
        if (!_0x4d5934) {
          return;
        }
        const customTextModels2 = getCustomTextModels();
        if (!customTextModels2.includes(_0x4d5934)) {
          saveCustomTextModels([...customTextModels2, _0x4d5934]);
        }
        _0x2a2f35();
      };
      element2.addEventListener("keydown", event_1d487d => {
        event_1d487d.stopPropagation();
        if (event_1d487d.key === "Enter") {
          _0x18eb75();
        }
      });
      element2.addEventListener("click", event_13c949 => event_13c949.stopPropagation());
      element3.addEventListener("click", event_47a230 => {
        event_47a230.stopPropagation();
        _0x18eb75();
      });
      element.append(element2, element3);
      element2.focus();
    });
    element_11e523.appendChild(element);
  };
  const _0x130681 = event_261209 => {
    const _0x5ef3ab = event_261209.target?.closest?.(".floating-menu-item[data-value]");
    if (!_0x5ef3ab || !_0x30a73a?.contains(_0x5ef3ab) || _0x5ef3ab.dataset.disabled === "true") {
      return;
    }
    event_261209.stopPropagation();
    _0x78d332(_0x5ef3ab.dataset.value, _0x5ef3ab.dataset.provider, _0x5ef3ab.dataset.credentialResolvedProviderProfileId);
  };
  _0x30a73a?.addEventListener("click", _0x130681);
  _0x534909.push(() => _0x30a73a?.removeEventListener("click", _0x130681));
  const _0x4aafd5 = event_38cbee => {
    event_38cbee.preventDefault();
    event_38cbee.stopPropagation();
    const _0x4d8e52 = {
      model: _0x1328fc,
      providerProfileId: modelProviderProfileId,
      providerProfileIdByModel: _0x390c55
    };
    const nextModelProviderProfileId = getNextModelProviderProfileId(_0x4d8e52);
    if (!nextModelProviderProfileId) {
      return;
    }
    requestModelProviderProfileSelection({
      nodeData: _0x4d8e52,
      targetProfileId: nextModelProviderProfileId,
      getProfileReadiness: getProfileReadiness,
      ensureProfileReady: _0x3ddc51,
      onUnavailable: _0x1e9ae0,
      onChange: _0x2f272d => {
        modelProviderProfileId = _0x2f272d.providerProfileId;
        _0x390c55 = _0x2f272d.providerProfileIdByModel || {};
        _0x34a70d();
        syncModelCredentialMenu(_0x30a73a, {
          documentObject: documentObject,
          getProviderProfileId: () => modelProviderProfileId
        });
        _0x4a184d?.({
          modelId: _0x1328fc,
          provider: _0x27a165,
          providerProfileId: modelProviderProfileId,
          providerProfileIdByModel: _0x390c55
        });
      }
    });
  };
  element_6cb1bf?.addEventListener("click", _0x4aafd5);
  _0x534909.push(() => element_6cb1bf?.removeEventListener("click", _0x4aafd5));
  _0x534909.push(bindNodeFooterController(element_45991b));
  _0x534909.push(bindNodeModelMenuTrigger({
    root: element_45991b,
    trigger: _0x431421,
    menu: _0x30a73a,
    closeOthers: () => closeNodeFooterMenus(element_45991b, _0x30a73a),
    activateMenuKeyboard: activateMenuKeyboard
  }));
  const _0x39ca5c = onLocaleChange(() => {
    element_45991b.querySelector("[data-aigen-text-locale=\"customModelTitle\"]")?.replaceChildren(documentObject.createTextNode(t("aigenText.customModelTitle")));
    element_45991b.querySelector("[data-aigen-text-locale=\"customModelSubtitle\"]")?.replaceChildren(documentObject.createTextNode(t("aigenText.customModelSubtitle")));
    _0x2a2f35();
    _0x4a15e0();
  });
  _0x534909.push(_0x39ca5c);
  const _0x5a5839 = () => {
    _0x34a70d();
  };
  globalThis.window?.addEventListener?.(API_CONFIG_CHANGED_EVENT, _0x5a5839);
  _0x534909.push(() => globalThis.window?.removeEventListener?.(API_CONFIG_CHANGED_EVENT, _0x5a5839));
  _0x2a2f35();
  _0x4a15e0();
  _0x34a70d();
  const _0x5637bb = bindModelCredentialMenu(_0x30a73a, {
    documentObject: documentObject,
    getProviderProfileId: () => modelProviderProfileId
  });
  return {
    modelWrap: _0x313d3d,
    trigger: _0x431421,
    menu: _0x30a73a,
    getSelection: () => ({
      modelId: _0x1328fc,
      provider: _0x27a165,
      providerProfileId: modelProviderProfileId,
      providerProfileIdByModel: _0x390c55
    }),
    setSelection: ({
      modelId: _0xe02925,
      provider: _0x2b9d95,
      providerProfileId: _0x3d7743,
      providerProfileIdByModel: _0x107bcc
    } = {}) => {
      const _0x5e1ccb = _0x1328fc;
      _0x1328fc = String(_0xe02925 || _0x1328fc);
      _0x27a165 = String(_0x2b9d95 || findTextModelMenuItem(_0x1328fc)?.provider || _0x27a165);
      const modelProviderProfileSelectionPatch = buildModelProviderProfileSelectionPatch({
        model: _0x5e1ccb,
        providerProfileId: modelProviderProfileId,
        providerProfileIdByModel: _0x107bcc || _0x390c55
      }, _0x1328fc, _0x3d7743);
      modelProviderProfileId = modelProviderProfileSelectionPatch.providerProfileId;
      _0x390c55 = modelProviderProfileSelectionPatch.providerProfileIdByModel || {};
      _0x2a2f35();
      _0x4a15e0();
      _0x34a70d();
    },
    destroy() {
      _0x5637bb?.();
      _0x534909.forEach(_0x1bc15c => _0x1bc15c?.());
    }
  };
}
