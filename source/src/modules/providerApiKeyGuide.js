import { t } from "../i18n/index.js";
import { openExternalLink } from "../services/externalLinkService.js";
import { openSettingsPanelToField } from "./settings/panelSettings.js";
export const PROVIDER_API_KEY_GUIDES = Object.freeze({
  apimart: Object.freeze({
    consoleUrl: "https://apimart.ai/register?aff=ashuoai",
    guideImage: "images/apimart-api-key-guide.svg",
    inputIds: Object.freeze(["providerKey-apimart"]),
    imageWidth: 960,
    imageHeight: 2100
  }),
  agnes: Object.freeze({
    consoleUrl: "https://platform.agnes-ai.com/settings/apiKeys",
    guideImage: "images/agnes-api-key-guide.svg",
    inputIds: Object.freeze(["providerKey-agnes"]),
    imageWidth: 960,
    imageHeight: 2100
  }),
  "agnes-domestic": Object.freeze({
    consoleUrl: "https://platform.agnes-ai.cn/settings/apiKeys",
    guideImage: "images/agnes-api-key-guide.svg",
    inputIds: Object.freeze(["providerKey-agnes-domestic"]),
    imageWidth: 960,
    imageHeight: 2100
  }),
  volcengine: Object.freeze({
    consoleUrl: "https://console.volcengine.com/ark/region:ark+cn-beijing/openManagement",
    guideImage: "images/volcengine-ark-api-key-guide.svg",
    inputIds: Object.freeze(["providerKey-volcengine"]),
    imageWidth: 960,
    imageHeight: 2100
  }),
  grsai: Object.freeze({
    consoleUrl: "https://grsai.com/zh/dashboard/api-keys",
    guideImage: "images/grsai-api-key-guide.svg",
    inputIds: Object.freeze(["providerKey-grsai"]),
    imageWidth: 960,
    imageHeight: 2100
  })
});
const GUIDE_BACKDROP_ID = "provider-api-key-guide-backdrop";
const GUIDE_DIALOG_ID = "provider-api-key-guide";
function getGuideConfig(_0x4034ac) {
  const _0x2ae6f7 = String(_0x4034ac || "").trim().toLowerCase();
  if (_0x2ae6f7 && PROVIDER_API_KEY_GUIDES[_0x2ae6f7]) {
    return {
      id: _0x2ae6f7,
      ...PROVIDER_API_KEY_GUIDES[_0x2ae6f7]
    };
  } else {
    return null;
  }
}
function guideText(_0x595296, _0xfc79b4) {
  const _0x469022 = _0x595296 === "agnes-domestic" ? "agnes" : _0x595296;
  return t("settings.apiInput.providers." + _0x469022 + "." + _0xfc79b4);
}
function createEl(_0x13acd8, _0x198d18 = "", _0x1a374a = "") {
  const element = document.createElement(_0x13acd8);
  if (_0x198d18) {
    element.className = _0x198d18;
  }
  if (_0x1a374a) {
    element.textContent = _0x1a374a;
  }
  return element;
}
function iconSvg() {
  return "<svg width=\"18\" height=\"18\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" stroke-linecap=\"round\" stroke-linejoin=\"round\" aria-hidden=\"true\"><path d=\"M4 19.5A2.5 2.5 0 0 1 6.5 17H20\"></path><path d=\"M4 4.5A2.5 2.5 0 0 1 6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5z\"></path></svg>";
}
export function closeProviderApiKeyGuide() {
  document.getElementById(GUIDE_BACKDROP_ID)?.remove?.();
  document.getElementById(GUIDE_DIALOG_ID)?.remove?.();
  document.removeEventListener("keydown", handleGuideKeydown);
}
function handleGuideKeydown(event) {
  if (event.key !== "Escape" || !document.getElementById(GUIDE_DIALOG_ID)) {
    return;
  }
  event.preventDefault?.();
  closeProviderApiKeyGuide();
}
export function openProviderApiKeySettings(_0x1d9b2e) {
  const guideConfig = getGuideConfig(_0x1d9b2e);
  if (!guideConfig) {
    return;
  }
  closeProviderApiKeyGuide();
  openSettingsPanelToField({
    paneName: "api-input",
    fieldIds: guideConfig.inputIds,
    select: true,
    highlight: true
  });
}
function createGuideNote(_0x619400) {
  const el = createEl("li", "audio-voice-api-key-guide-note");
  el.textContent = _0x619400;
  return el;
}
function openGuideExternalLink(_0x1f274a, _0x32ffba, _0x2b7bdb) {
  openExternalLink(_0x32ffba, {
    label: guideText(_0x1f274a, _0x2b7bdb)
  }).catch(_0x23ec36 => {
    globalThis.window?.showToast?.(_0x23ec36?.message || t("coreServices.externalLink.openFailed"), "error");
  });
}
export function showProviderApiKeyGuide(_0x27d3) {
  const guideConfig = getGuideConfig(_0x27d3);
  if (!guideConfig) {
    return;
  }
  closeProviderApiKeyGuide();
  const el = createEl("div", "audio-voice-api-key-guide-backdrop");
  el.id = GUIDE_BACKDROP_ID;
  el.setAttribute("aria-hidden", "true");
  const el2 = createEl("section", "audio-voice-api-key-guide");
  el2.id = GUIDE_DIALOG_ID;
  el2.setAttribute("role", "dialog");
  el2.setAttribute("aria-modal", "true");
  el2.setAttribute("aria-label", guideText(guideConfig.id, "guideTitle"));
  const el3 = createEl("div", "audio-voice-api-key-guide-header");
  const el4 = createEl("span", "audio-voice-api-key-guide-icon");
  el4.setAttribute("aria-hidden", "true");
  el4.innerHTML = iconSvg();
  const el5 = createEl("div", "audio-voice-api-key-guide-title", guideText(guideConfig.id, "guideTitle"));
  const el6 = createEl("button", "audio-voice-api-key-guide-close", "x");
  el6.type = "button";
  el6.title = guideText(guideConfig.id, "close");
  el6.setAttribute("aria-label", guideText(guideConfig.id, "close"));
  el6.dataset.providerApiKeyGuideAction = "close";
  el3.append(el4, el5, el6);
  const el7 = createEl("div", "audio-voice-api-key-guide-body");
  const el8 = createEl("div", "audio-voice-api-key-guide-subtitle", guideText(guideConfig.id, "guideSubtitle"));
  const el9 = createEl("div", "audio-voice-api-key-guide-section-title", guideText(guideConfig.id, "guideChecklistTitle"));
  const el10 = createEl("ol", "audio-voice-api-key-guide-notes");
  ["guideNote1", "guideNote2", "guideNote3", "guideNote4"].forEach(_0x12b698 => el10.appendChild(createGuideNote(guideText(guideConfig.id, _0x12b698))));
  const el11 = createEl("div", "audio-voice-api-key-guide-image-wrap");
  const el12 = createEl("img", "audio-voice-api-key-guide-image");
  el12.src = guideConfig.guideImage;
  el12.alt = guideText(guideConfig.id, "guideAlt");
  el12.width = guideConfig.imageWidth;
  el12.height = guideConfig.imageHeight;
  el12.decoding = "async";
  el12.loading = "eager";
  el12.fetchPriority = "high";
  const el13 = createEl("div", "audio-voice-api-key-guide-image-links");
  [{
    action: "open-console",
    className: "audio-voice-api-key-guide-image-link-console",
    label: guideText(guideConfig.id, "openConsole")
  }, {
    action: "open-settings",
    className: "audio-voice-api-key-guide-image-link-settings",
    label: guideText(guideConfig.id, "openSettings")
  }].forEach(({
    action: _0x11b7c6,
    className: _0x47f56b,
    label: _0x3f6b2e
  }) => {
    const el14 = createEl("button", "audio-voice-api-key-guide-image-link " + _0x47f56b, _0x3f6b2e);
    el14.type = "button";
    el14.dataset.providerApiKeyGuideAction = _0x11b7c6;
    el14.setAttribute("aria-label", _0x3f6b2e);
    el13.appendChild(el14);
  });
  el11.append(el12, el13);
  el7.append(el8, el9, el10, el11);
  const el14 = createEl("div", "audio-voice-api-key-guide-actions");
  const el15 = createEl("button", "audio-voice-api-key-guide-btn audio-voice-api-key-guide-btn-secondary", guideText(guideConfig.id, "openSettings"));
  el15.type = "button";
  el15.dataset.providerApiKeyGuideAction = "open-settings";
  const el16 = createEl("button", "audio-voice-api-key-guide-btn audio-voice-api-key-guide-btn-primary", guideText(guideConfig.id, "openConsole"));
  el16.type = "button";
  el16.dataset.providerApiKeyGuideAction = "open-console";
  el14.append(el15, el16);
  el2.append(el3, el7, el14);
  document.body?.append(el, el2);
  el.addEventListener?.("click", closeProviderApiKeyGuide);
  el2.addEventListener?.("click", event => {
    const _0x357e4b = event.target?.closest?.("[data-provider-api-key-guide-action]");
    if (!_0x357e4b) {
      return;
    }
    event.preventDefault?.();
    const providerApiKeyGuideAction = _0x357e4b.dataset.providerApiKeyGuideAction;
    if (providerApiKeyGuideAction === "close") {
      closeProviderApiKeyGuide();
    }
    if (providerApiKeyGuideAction === "open-settings") {
      openProviderApiKeySettings(guideConfig.id);
    }
    if (providerApiKeyGuideAction === "open-console") {
      openGuideExternalLink(guideConfig.id, guideConfig.consoleUrl, "openConsole");
    }
  });
  document.addEventListener("keydown", handleGuideKeydown);
  el2.classList.add("open");
  el.classList.add("open");
  el6.focus?.();
}
export function bindProviderApiKeyGuideTriggers(_0x2e7dc7 = document) {
  _0x2e7dc7?.querySelectorAll?.("[data-provider-api-key-guide-trigger]")?.forEach(element_48c9a7 => {
    if (element_48c9a7.dataset.providerApiKeyGuideBound === "1") {
      return;
    }
    element_48c9a7.dataset.providerApiKeyGuideBound = "1";
    element_48c9a7.addEventListener("click", event_708ebb => {
      event_708ebb.preventDefault();
      showProviderApiKeyGuide(element_48c9a7.dataset.providerApiKeyGuideTrigger);
    });
  });
}
