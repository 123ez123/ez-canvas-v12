import { t } from "../i18n/index.js";
import { openExternalLink } from "../services/externalLinkService.js";
import { openSettingsPanelToField } from "./settings/panelSettings.js";
export const RUNNINGHUB_API_KEY_CONSOLE_URL = "https://www.runninghub.cn/?inviteCode=rh-v1312";
export const RUNNINGHUB_INTERNATIONAL_API_KEY_CONSOLE_URL = "https://www.runninghub.ai/?inviteCode=rh-v1312";
export const RUNNINGHUB_API_KEY_GUIDE_IMAGE = "images/runninghub-api-key-guide.svg";
const RUNNINGHUB_GUIDE_EDITIONS = Object.freeze({
  runninghub: Object.freeze({
    consoleUrl: RUNNINGHUB_API_KEY_CONSOLE_URL,
    fieldIds: ["providerKey-runninghub", "providerKey-runninghub-model"]
  }),
  "runninghub-international": Object.freeze({
    consoleUrl: RUNNINGHUB_INTERNATIONAL_API_KEY_CONSOLE_URL,
    fieldIds: ["providerKey-runninghub-international", "providerKey-runninghub-international-model"]
  })
});
const GUIDE_BACKDROP_ID = "runninghub-api-key-guide-backdrop";
const GUIDE_DIALOG_ID = "runninghub-api-key-guide";
function guideText(_0x3e1936) {
  return t("settings.apiInput.providers.runninghub." + _0x3e1936);
}
function createEl(_0x50ac89, _0x2c2d49 = "", _0x145181 = "") {
  const element = document.createElement(_0x50ac89);
  if (_0x2c2d49) {
    element.className = _0x2c2d49;
  }
  if (_0x145181) {
    element.textContent = _0x145181;
  }
  return element;
}
function iconSvg() {
  return "<svg width=\"18\" height=\"18\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" stroke-linecap=\"round\" stroke-linejoin=\"round\" aria-hidden=\"true\"><path d=\"M4 19.5A2.5 2.5 0 0 1 6.5 17H20\"></path><path d=\"M4 4.5A2.5 2.5 0 0 1 6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5z\"></path></svg>";
}
export function closeRunningHubApiKeyGuide() {
  document.getElementById(GUIDE_BACKDROP_ID)?.remove?.();
  document.getElementById(GUIDE_DIALOG_ID)?.remove?.();
  document.removeEventListener("keydown", handleGuideKeydown);
}
function handleGuideKeydown(event) {
  if (event.key !== "Escape" || !document.getElementById(GUIDE_DIALOG_ID)) {
    return;
  }
  event.preventDefault?.();
  closeRunningHubApiKeyGuide();
}
function getRunningHubGuideEdition(_0x4df92a = "runninghub") {
  return RUNNINGHUB_GUIDE_EDITIONS[String(_0x4df92a || "").trim()] || RUNNINGHUB_GUIDE_EDITIONS.runninghub;
}
export function openRunningHubApiKeySettings(_0x15a4e7 = "runninghub") {
  closeRunningHubApiKeyGuide();
  openSettingsPanelToField({
    paneName: "api-input",
    fieldIds: getRunningHubGuideEdition(_0x15a4e7).fieldIds,
    select: true,
    highlight: true
  });
}
function createGuideNote(_0x5ef5de) {
  const el = createEl("li", "audio-voice-api-key-guide-note");
  el.textContent = _0x5ef5de;
  return el;
}
function openGuideExternalLink(_0xd71bb1, _0x16ee63) {
  openExternalLink(_0xd71bb1, {
    label: guideText(_0x16ee63)
  }).catch(_0x503584 => {
    globalThis.window?.showToast?.(_0x503584?.message || t("coreServices.externalLink.openFailed"), "error");
  });
}
export function showRunningHubApiKeyGuide(_0x2dd378 = "runninghub") {
  closeRunningHubApiKeyGuide();
  const runningHubGuideEdition = getRunningHubGuideEdition(_0x2dd378);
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
  el4.innerHTML = iconSvg();
  const el5 = createEl("div", "audio-voice-api-key-guide-title", guideText("guideTitle"));
  const el6 = createEl("button", "audio-voice-api-key-guide-close", "x");
  el6.type = "button";
  el6.title = guideText("close");
  el6.setAttribute("aria-label", guideText("close"));
  el6.dataset.runninghubApiKeyGuideAction = "close";
  el3.append(el4, el5, el6);
  const el7 = createEl("div", "audio-voice-api-key-guide-body");
  const el8 = createEl("div", "audio-voice-api-key-guide-subtitle", guideText("guideSubtitle"));
  const el9 = createEl("div", "audio-voice-api-key-guide-section-title", guideText("guideChecklistTitle"));
  const el10 = createEl("ol", "audio-voice-api-key-guide-notes");
  ["guideNote1", "guideNote2", "guideNote3", "guideNote4"].forEach(_0x4e3a3b => el10.appendChild(createGuideNote(guideText(_0x4e3a3b))));
  const el11 = createEl("div", "audio-voice-api-key-guide-image-wrap");
  const el12 = createEl("img", "audio-voice-api-key-guide-image");
  el12.src = RUNNINGHUB_API_KEY_GUIDE_IMAGE;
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
    action: _0x34845f,
    className: _0xfadfc7,
    label: _0x31df4e
  }) => {
    const el14 = createEl("button", "audio-voice-api-key-guide-image-link " + _0xfadfc7, _0x31df4e);
    el14.type = "button";
    el14.dataset.runninghubApiKeyGuideAction = _0x34845f;
    el14.setAttribute("aria-label", _0x31df4e);
    el13.appendChild(el14);
  });
  el11.append(el12, el13);
  el7.append(el8, el9, el10, el11);
  const el14 = createEl("div", "audio-voice-api-key-guide-actions");
  const el15 = createEl("button", "audio-voice-api-key-guide-btn audio-voice-api-key-guide-btn-secondary", guideText("openSettings"));
  el15.type = "button";
  el15.dataset.runninghubApiKeyGuideAction = "open-settings";
  const el16 = createEl("button", "audio-voice-api-key-guide-btn audio-voice-api-key-guide-btn-primary", guideText("openConsole"));
  el16.type = "button";
  el16.dataset.runninghubApiKeyGuideAction = "open-console";
  el14.append(el15, el16);
  el2.append(el3, el7, el14);
  document.body?.append(el, el2);
  el.addEventListener?.("click", closeRunningHubApiKeyGuide);
  el2.addEventListener?.("click", event => {
    const _0x46a18b = event.target?.closest?.("[data-runninghub-api-key-guide-action]");
    if (!_0x46a18b) {
      return;
    }
    event.preventDefault?.();
    const runninghubApiKeyGuideAction = _0x46a18b.dataset.runninghubApiKeyGuideAction;
    if (runninghubApiKeyGuideAction === "close") {
      closeRunningHubApiKeyGuide();
    }
    if (runninghubApiKeyGuideAction === "open-settings") {
      openRunningHubApiKeySettings(_0x2dd378);
    }
    if (runninghubApiKeyGuideAction === "open-console") {
      openGuideExternalLink(runningHubGuideEdition.consoleUrl, "openConsole");
    }
  });
  document.addEventListener("keydown", handleGuideKeydown);
  el2.classList.add("open");
  el.classList.add("open");
  el6.focus?.();
}
export function bindRunningHubApiKeyGuideTriggers(_0x39d461 = document) {
  _0x39d461?.querySelectorAll?.("[data-runninghub-api-key-guide-trigger]")?.forEach(element_19c54d => {
    if (element_19c54d.dataset.runninghubApiKeyGuideBound === "1") {
      return;
    }
    element_19c54d.dataset.runninghubApiKeyGuideBound = "1";
    element_19c54d.addEventListener("click", event_5e3f9a => {
      event_5e3f9a.preventDefault();
      showRunningHubApiKeyGuide(element_19c54d.dataset.runninghubApiKeyGuideTrigger || "runninghub");
    });
  });
}
