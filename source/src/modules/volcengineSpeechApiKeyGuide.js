import { t } from "../i18n/index.js";
import { openExternalLink } from "../services/externalLinkService.js";
import { openSettingsPanelToField } from "./settings/panelSettings.js";
export const VOLCENGINE_SPEECH_API_KEY_CONSOLE_URL = "https://console.volcengine.com/speech/new/setting/apikeys?";
export const VOLCENGINE_SPEECH_API_KEY_GUIDE_IMAGE = "images/volcengine-speech-api-key-guide.svg";
const GUIDE_BACKDROP_ID = "audio-voice-api-key-guide-backdrop";
const GUIDE_DIALOG_ID = "audio-voice-api-key-guide";
function guideText(_0x3e4ed5) {
  return t("audioVoicePanel.asrApiKeyHelp." + _0x3e4ed5);
}
function createEl(_0x5d8500, _0x594eae = "", _0x42c18f = "") {
  const element = document.createElement(_0x5d8500);
  if (_0x594eae) {
    element.className = _0x594eae;
  }
  if (_0x42c18f) {
    element.textContent = _0x42c18f;
  }
  return element;
}
function iconSvg(_0x161bf1) {
  const _0x2f2570 = "viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" stroke-linecap=\"round\" stroke-linejoin=\"round\" aria-hidden=\"true\"";
  const _0x237bca = {
    settings: "<path d=\"M12 15.5a3.5 3.5 0 1 0 0-7 3.5 3.5 0 0 0 0 7Z\"></path><path d=\"M19.4 15a1.7 1.7 0 0 0 .3 1.9l.1.1a2 2 0 1 1-2.8 2.8l-.1-.1a1.7 1.7 0 0 0-1.9-.3 1.7 1.7 0 0 0-1 1.6V21a2 2 0 1 1-4 0v-.1a1.7 1.7 0 0 0-1-1.6 1.7 1.7 0 0 0-1.9.3l-.1.1a2 2 0 1 1-2.8-2.8l.1-.1a1.7 1.7 0 0 0 .3-1.9 1.7 1.7 0 0 0-1.6-1H3a2 2 0 1 1 0-4h.1a1.7 1.7 0 0 0 1.6-1 1.7 1.7 0 0 0-.3-1.9l-.1-.1a2 2 0 1 1 2.8-2.8l.1.1a1.7 1.7 0 0 0 1.9.3h.1a1.7 1.7 0 0 0 .9-1.5V3a2 2 0 1 1 4 0v.1a1.7 1.7 0 0 0 1 1.6 1.7 1.7 0 0 0 1.9-.3l.1-.1a2 2 0 1 1 2.8 2.8l-.1.1a1.7 1.7 0 0 0-.3 1.9v.1a1.7 1.7 0 0 0 1.5.9H21a2 2 0 1 1 0 4h-.1a1.7 1.7 0 0 0-1.5.9Z\"></path>"
  };
  return "<svg width=\"18\" height=\"18\" " + _0x2f2570 + ">" + (_0x237bca[_0x161bf1] || "") + "</svg>";
}
export function closeVolcengineSpeechApiKeyGuide() {
  document.getElementById(GUIDE_BACKDROP_ID)?.remove?.();
  document.getElementById(GUIDE_DIALOG_ID)?.remove?.();
  document.removeEventListener("keydown", handleGuideKeydown);
}
function handleGuideKeydown(event) {
  if (event.key !== "Escape" || !document.getElementById(GUIDE_DIALOG_ID)) {
    return;
  }
  event.preventDefault?.();
  closeVolcengineSpeechApiKeyGuide();
}
export function openVolcengineSpeechApiKeySettings() {
  closeVolcengineSpeechApiKeyGuide();
  openSettingsPanelToField({
    paneName: "api-input",
    fieldIds: ["providerKey-volcengine-speech"],
    select: true,
    highlight: true
  });
}
function createGuideNote(_0x58008c) {
  const el = createEl("li", "audio-voice-api-key-guide-note");
  el.textContent = _0x58008c;
  return el;
}
function openGuideExternalLink(_0x3e7e3a, _0x1ff08c) {
  openExternalLink(_0x3e7e3a, {
    label: guideText(_0x1ff08c)
  }).catch(_0x3e3dfb => {
    globalThis.window?.showToast?.(_0x3e3dfb?.message || t("coreServices.externalLink.openFailed"), "error");
  });
}
export function showVolcengineSpeechApiKeyGuide() {
  closeVolcengineSpeechApiKeyGuide();
  const el = createEl("div", "audio-voice-api-key-guide-backdrop");
  el.id = GUIDE_BACKDROP_ID;
  el.setAttribute("aria-hidden", "true");
  const el2 = createEl("section", "audio-voice-api-key-guide");
  el2.id = GUIDE_DIALOG_ID;
  el2.setAttribute("role", "dialog");
  el2.setAttribute("aria-modal", "true");
  el2.setAttribute("aria-label", guideText("guideTitle"));
  const el3 = createEl("div", "audio-voice-api-key-guide-header");
  const el4 = createEl("span", "audio-voice-api-key-guide-icon");
  el4.setAttribute("aria-hidden", "true");
  el4.innerHTML = iconSvg("settings");
  const el5 = createEl("div", "audio-voice-api-key-guide-title", guideText("guideTitle"));
  const el6 = createEl("button", "audio-voice-api-key-guide-close", "x");
  el6.type = "button";
  el6.title = guideText("close");
  el6.setAttribute("aria-label", guideText("close"));
  el6.dataset.volcengineSpeechApiKeyGuideAction = "close";
  el3.append(el4, el5, el6);
  const el7 = createEl("div", "audio-voice-api-key-guide-body");
  const el8 = createEl("div", "audio-voice-api-key-guide-subtitle", guideText("guideSubtitle"));
  const el9 = createEl("div", "audio-voice-api-key-guide-section-title", guideText("guideOfficialKey"));
  const el10 = createEl("ol", "audio-voice-api-key-guide-notes");
  ["guideNote1", "guideNote2", "guideNote3", "guideNote4"].forEach(_0x54e917 => el10.appendChild(createGuideNote(guideText(_0x54e917))));
  const el11 = createEl("div", "audio-voice-api-key-guide-image-wrap");
  const el12 = createEl("img", "audio-voice-api-key-guide-image");
  el12.src = VOLCENGINE_SPEECH_API_KEY_GUIDE_IMAGE;
  el12.alt = guideText("guideAlt");
  el12.width = 960;
  el12.height = 2100;
  el12.decoding = "async";
  el12.loading = "eager";
  el12.fetchPriority = "high";
  const el13 = createEl("div", "audio-voice-api-key-guide-image-links");
  [{
    action: "open-console",
    className: "audio-voice-api-key-guide-image-link-console",
    label: guideText("openConsole")
  }, {
    action: "open-settings",
    className: "audio-voice-api-key-guide-image-link-settings",
    label: guideText("openSettings")
  }].forEach(({
    action: _0x278947,
    className: _0xc24af6,
    label: _0x46cf73
  }) => {
    const el14 = createEl("button", "audio-voice-api-key-guide-image-link " + _0xc24af6, _0x46cf73);
    el14.type = "button";
    el14.dataset.volcengineSpeechApiKeyGuideAction = _0x278947;
    el14.setAttribute("aria-label", _0x46cf73);
    el13.appendChild(el14);
  });
  el11.append(el12, el13);
  el7.append(el8, el9, el10, el11);
  const el14 = createEl("div", "audio-voice-api-key-guide-actions");
  const el15 = createEl("button", "audio-voice-api-key-guide-btn audio-voice-api-key-guide-btn-secondary", guideText("openSettings"));
  el15.type = "button";
  el15.dataset.volcengineSpeechApiKeyGuideAction = "open-settings";
  const el16 = createEl("button", "audio-voice-api-key-guide-btn audio-voice-api-key-guide-btn-primary", guideText("openConsole"));
  el16.type = "button";
  el16.dataset.volcengineSpeechApiKeyGuideAction = "open-console";
  el14.append(el15, el16);
  el2.append(el3, el7, el14);
  document.body?.append(el, el2);
  el.addEventListener?.("click", closeVolcengineSpeechApiKeyGuide);
  el2.addEventListener?.("click", event => {
    const _0x26dd68 = event.target?.closest?.("[data-volcengine-speech-api-key-guide-action]");
    if (!_0x26dd68) {
      return;
    }
    event.preventDefault?.();
    const volcengineSpeechApiKeyGuideAction = _0x26dd68.dataset.volcengineSpeechApiKeyGuideAction;
    if (volcengineSpeechApiKeyGuideAction === "close") {
      closeVolcengineSpeechApiKeyGuide();
    }
    if (volcengineSpeechApiKeyGuideAction === "open-settings") {
      openVolcengineSpeechApiKeySettings();
    }
    if (volcengineSpeechApiKeyGuideAction === "open-console") {
      openGuideExternalLink(VOLCENGINE_SPEECH_API_KEY_CONSOLE_URL, "openConsole");
    }
  });
  document.addEventListener("keydown", handleGuideKeydown);
  el2.classList.add("open");
  el.classList.add("open");
  el6.focus?.();
}
export function bindVolcengineSpeechApiKeyGuideTriggers(_0x27ceb9 = document) {
  _0x27ceb9?.querySelectorAll?.("[data-volcengine-speech-api-key-guide-trigger]")?.forEach(element_336a4 => {
    if (element_336a4.dataset.volcengineSpeechApiKeyGuideBound === "1") {
      return;
    }
    element_336a4.dataset.volcengineSpeechApiKeyGuideBound = "1";
    element_336a4.addEventListener("click", event_17c314 => {
      event_17c314.preventDefault();
      showVolcengineSpeechApiKeyGuide();
    });
  });
}
