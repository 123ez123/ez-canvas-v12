import { isRunningHubMediaUploadApiKeyMissingError, RUNNINGHUB_MEDIA_UPLOAD_API_KEY_MISSING_MESSAGE } from "../../api/mediaUploadErrors.js";
import { openExternalLink } from "../services/externalLinkService.js";
import { openProviderApiKeySettings, showProviderApiKeyMissingToast } from "./providerApiKeyMissingToast.js";
const GUIDE_BACKDROP_ID = "runninghub-media-upload-guide-backdrop";
const GUIDE_DIALOG_ID = "runninghub-media-upload-guide";
const RUNNINGHUB_INVITE_URL = "https://www.runninghub.cn/?inviteCode=rh-v1312";
const RUNNINGHUB_MODEL_API_KEY_MISSING_MESSAGE = "需要配置 RunningHub 模型 API Key";
const RUNNINGHUB_MODEL_API_KEY_MISSING_TOAST = "请先填写 RunningHub 模型 API Key";
function createEl(_0x35fe8e, _0x155d96 = "", _0x7ee977 = "") {
  const element = document.createElement(_0x35fe8e);
  if (_0x155d96) {
    element.className = _0x155d96;
  }
  if (_0x7ee977) {
    element.textContent = _0x7ee977;
  }
  return element;
}
export function closeRunningHubMediaUploadGuide() {
  document.getElementById(GUIDE_BACKDROP_ID)?.remove();
  document.getElementById(GUIDE_DIALOG_ID)?.remove();
  document.removeEventListener("keydown", handleGuideKeydown);
}
function handleGuideKeydown(event) {
  if (event.key !== "Escape") {
    return;
  }
  if (!document.getElementById(GUIDE_DIALOG_ID)) {
    return;
  }
  event.preventDefault();
  closeRunningHubMediaUploadGuide();
}
export function openRunningHubModelApiKeySettings() {
  closeRunningHubMediaUploadGuide();
  openProviderApiKeySettings({
    providerId: "runninghub",
    keyType: "modelApi"
  });
}
function appendGuideStep(element_4bb46b, _0xfe1ca7) {
  const el = createEl("li", "", _0xfe1ca7);
  element_4bb46b.appendChild(el);
}
function showRunningHubGuideDialog({
  ariaLabel: _0x316397,
  headerTitle: _0x2838c5,
  title: _0x57ff8d,
  subtitle: _0x21734b,
  sectionTitle: _0x12bb65,
  steps: _0x888fd4,
  footerTitle = "说明",
  footerText: _0x487bda,
  settingsButtonLabel = "打开 API Key 设置",
  settingsButtonPrimary = false
} = {}) {
  closeRunningHubMediaUploadGuide();
  const el = createEl("div", "update-banner-backdrop open");
  el.id = GUIDE_BACKDROP_ID;
  el.setAttribute("aria-hidden", "true");
  const el2 = createEl("section", "update-banner runninghub-media-upload-guide open");
  el2.id = GUIDE_DIALOG_ID;
  el2.setAttribute("role", "dialog");
  el2.setAttribute("aria-modal", "true");
  el2.setAttribute("aria-label", _0x316397 || "RunningHub 配置");
  const el3 = createEl("div", "update-banner-header");
  const el4 = createEl("span", "update-banner-icon runninghub-media-upload-guide-icon", "RH");
  el4.setAttribute("aria-hidden", "true");
  const el5 = createEl("div", "update-banner-header-title");
  el5.textContent = _0x2838c5 || "配置 RunningHub";
  const el6 = createEl("button", "update-banner-close", "x");
  el6.type = "button";
  el6.title = "关闭";
  el6.setAttribute("aria-label", "关闭");
  el6.dataset.runninghubUploadGuideAction = "close";
  el3.append(el4, el5, el6);
  const el7 = createEl("div", "update-banner-text");
  const el8 = createEl("div", "update-banner-title", _0x57ff8d || RUNNINGHUB_MODEL_API_KEY_MISSING_MESSAGE);
  const el9 = createEl("div", "update-banner-sub", _0x21734b || "当前模型需要 RunningHub 模型 API Key 才能提交生成。");
  const el10 = createEl("div", "update-banner-notes");
  const el11 = createEl("div", "update-banner-section-title", _0x12bb65 || "按这几步完成设置");
  const el12 = createEl("ol", "update-banner-note-list");
  (Array.isArray(_0x888fd4) ? _0x888fd4 : []).forEach(_0x580c97 => {
    appendGuideStep(el12, _0x580c97);
  });
  el10.append(el11, el12);
  if (_0x487bda) {
    const el13 = createEl("div", "update-banner-note-footer");
    const el14 = createEl("div", "update-banner-note-footer-title", footerTitle);
    const el15 = createEl("p", "update-banner-note-paragraph", _0x487bda);
    el13.append(el14, el15);
    el10.append(el13);
  }
  el7.append(el8, el9, el10);
  const el13 = createEl("div", "update-banner-actions");
  const el14 = createEl("button", settingsButtonPrimary ? "update-banner-btn is-primary" : "update-banner-btn", settingsButtonLabel);
  el14.type = "button";
  el14.dataset.runninghubUploadGuideAction = "settings";
  const el15 = createEl("button", settingsButtonPrimary ? "update-banner-btn" : "update-banner-btn is-primary", "打开 RunningHub");
  el15.type = "button";
  el15.dataset.runninghubUploadGuideAction = "open-runninghub";
  el13.append(el14, el15);
  el2.append(el3, el7, el13);
  document.body?.append(el, el2);
  el.addEventListener("click", closeRunningHubMediaUploadGuide);
  el2.addEventListener("click", event => {
    const _0x3ec3bc = event.target?.closest?.("[data-runninghub-upload-guide-action]");
    if (!_0x3ec3bc) {
      return;
    }
    event.preventDefault();
    const runninghubUploadGuideAction = _0x3ec3bc.dataset.runninghubUploadGuideAction;
    if (runninghubUploadGuideAction === "close") {
      closeRunningHubMediaUploadGuide();
    }
    if (runninghubUploadGuideAction === "settings") {
      openRunningHubModelApiKeySettings();
    }
    if (runninghubUploadGuideAction === "open-runninghub") {
      openExternalLink(RUNNINGHUB_INVITE_URL, {
        label: "RunningHub"
      }).catch(_0x517688 => {
        window.showToast?.(_0x517688?.message || "打开 RunningHub 失败", "error");
      });
    }
  });
  document.addEventListener("keydown", handleGuideKeydown);
}
export function showRunningHubMediaUploadGuide() {
  showRunningHubGuideDialog({
    ariaLabel: "RunningHub 上传配置",
    headerTitle: "配置 RunningHub 上传",
    title: RUNNINGHUB_MEDIA_UPLOAD_API_KEY_MISSING_MESSAGE,
    subtitle: "当前模型需要先把本地视频/音频上传为公网 URL，然后再提交给模型 API。",
    sectionTitle: "按这几步连接 RunningHub",
    steps: ["点击下方按钮打开 RunningHub，并使用推广连接进入。", "登录后进入 API Key 页面，复制可用于上传的 API Key。", "回到本应用的设置 > API Key > RunningHub。", "优先粘贴到“模型 API 密钥”，保存后重新生成。"],
    footerText: "RunningHub 上传返回的是临时公网链接，适合本次生成使用；后续可切换到你自己的 Cloudflare R2 存储。"
  });
}
export function showRunningHubModelApiKeyMissingToast() {
  showProviderApiKeyMissingToast(RUNNINGHUB_MODEL_API_KEY_MISSING_TOAST, {
    providerId: "runninghub",
    keyType: "modelApi"
  });
}
export function isRunningHubModelApiKeyMissingError(_0x444734) {
  const _0x54b858 = String(_0x444734?.provider || "").trim().toLowerCase();
  const _0x3e3399 = String(_0x444734?.message || _0x444734 || "").trim();
  if (_0x54b858 && _0x54b858 !== "runninghub") {
    return false;
  }
  if (!/api\s*key/i.test(_0x3e3399)) {
    return false;
  }
  if (!/(未配置|not configured|is not configured)/i.test(_0x3e3399)) {
    return false;
  }
  return _0x54b858 === "runninghub" || /runninghub/i.test(_0x3e3399);
}
export function showRunningHubModelApiKeyMissingToastForError(_0x2b74d3) {
  if (!isRunningHubModelApiKeyMissingError(_0x2b74d3)) {
    return false;
  }
  showRunningHubModelApiKeyMissingToast();
  return true;
}
export function showRunningHubMediaUploadGuideForError(_0x2f36d3) {
  if (!isRunningHubMediaUploadApiKeyMissingError(_0x2f36d3)) {
    return false;
  }
  showRunningHubMediaUploadGuide();
  return true;
}
