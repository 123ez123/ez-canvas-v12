import { findTextModelMenuItem } from "../../components/aigenText/apimartTextModelMenu.js";
import { createAgentConversationActions } from "./agentConversationActions.js";
import { createAgentPanelContinuity } from "./agentPanelContinuity.js";
import { buildAIGenTextModelMenuMarkup } from "../../components/aigenText/modelSelector.js";
import { createPromptAttachmentButtonHTML } from "../../components/refAttachmentButton.js";
import { closeNodeFooterMenus } from "../../components/shared/nodeFooterControls.js";
import { ADVANCED_SETTINGS_TUNE_ICON_MARKUP } from "../../components/sharedIconMarkup.js";
import { getLocale, onLocaleChange } from "../../i18n/index.js";
import { openImagePreview } from "../imagePreview.js";
import { createLinkCursor, getCursorSize } from "../cursorUtils.js";
import { createReferenceFallbackThumbElement } from "../referenceThumbnailFallback.js";
import { showContextMenu } from "../interaction/contextMenuPresenter.js";
import { bindAgentModelControls } from "./agentModelControls.js";
export { commitAgentModelSelection } from "./agentModelControls.js";
import { AGENT_CONVERSATION_INPUT_REF_LIMIT, createAgentConversationPresentation, normalizeAgentRenderableMediaUrl } from "./agentConversationPresentation.js";
import { AGENT_PANEL_LOCALES, agentPanelText, formatAgentPanelText } from "./agentPanelText.js";
import { agentIconSvg, createAgentButton, createAgentElement } from "./agentPanelElements.js";
import { createAgentSkillPanel } from "./agentSkillPanel.js";
import { createAgentSkillPicker } from "./agentSkillPicker.js";
import { createAgentComposerAttachmentController } from "./agentComposerAttachmentController.js";
import { renderAgentConversationChoices } from "./agentConversationChoices.js";
export { formatAgentAssistantMarkdown } from "./agentConversationPresentation.js";
const AGENT_QUICK_ACTIONS = Object.freeze([{
  id: "expand-prompt",
  labelKey: "quickActionCanvasReviewLabel",
  promptKey: "quickActionCanvasReviewPrompt"
}, {
  id: "canvas-gap-check",
  labelKey: "quickActionGapCheckLabel",
  promptKey: "quickActionGapCheckPrompt"
}, {
  id: "storyboard-plan",
  labelKey: "quickActionStoryboardLabel",
  promptKey: "quickActionStoryboardPrompt"
}, {
  id: "selected-node-tune",
  labelKey: "quickActionSelectedTuneLabel",
  promptKey: "quickActionSelectedTunePrompt"
}]);
const AGENT_LEGACY_QUICK_ACTIONS = Object.freeze([{
  id: "expand-prompt",
  labelKey: "legacyQuickActionExpandPromptLabel",
  promptKey: "legacyQuickActionExpandPromptPrompt"
}, {
  id: "storyboard-plan",
  labelKey: "legacyQuickActionStoryboardLabel",
  promptKey: "legacyQuickActionStoryboardPrompt"
}, {
  id: "canvas-gap-check",
  labelKey: "legacyQuickActionGapCheckLabel",
  promptKey: "legacyQuickActionGapCheckPrompt"
}]);
const PLACEHOLDER_ACTION_MESSAGES = Object.freeze({
  upload: "placeholderUpload",
  custom: "placeholderCustom",
  skills: "placeholderSkills"
});
const AGENT_PANEL_WIDTH_STORAGE_KEY = "aiCanvas.agentSidebarWidth.v1";
const AGENT_CUSTOM_QUICK_ACTIONS_STORAGE_KEY = "aiCanvas.agentCustomQuickActions.v1";
const AGENT_CUSTOM_QUICK_ACTIONS_SEEDED_STORAGE_KEY = "aiCanvas.agentCustomQuickActionsSeeded.v1";
const AGENT_CUSTOM_QUICK_ACTIONS_VERSION_STORAGE_KEY = "aiCanvas.agentCustomQuickActionsVersion.v1";
const AGENT_CUSTOM_QUICK_ACTIONS_VERSION = "canvas-defaults-v2";
const AGENT_PANEL_WIDTH_LIMITS = Object.freeze({
  min: 560,
  max: 860
});
const AGENT_CUSTOM_QUICK_ACTION_LIMIT = 8;
const AGENT_NOTICE_AUTO_HIDE_MS = 3200;
function createAgentPromptAttachmentButton({
  title = "",
  className = ""
} = {}) {
  const element = document.createElement("div");
  element.innerHTML = createPromptAttachmentButtonHTML({
    tooltip: title,
    stroke: "currentColor",
    fill: "var(--white-05)",
    circleFill: "currentColor"
  });
  const firstElementChild = element.firstElementChild;
  if (firstElementChild) {
    className.split(/\s+/).filter(Boolean).forEach(_0x5f5044 => firstElementChild.classList.add(_0x5f5044));
    firstElementChild.setAttribute("role", "button");
    firstElementChild.tabIndex = 0;
    return firstElementChild;
  }
  const agentElement = createAgentElement("div", ["prompt-attachment-btn", className].filter(Boolean).join(" "));
  if (title) {
    agentElement.title = title;
    agentElement.setAttribute("aria-label", title);
  }
  agentElement.setAttribute("role", "button");
  agentElement.tabIndex = 0;
  const agentElement2 = createAgentElement("span", "btn-icon");
  agentElement2.innerHTML = "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"28\" height=\"28\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"1.5\" stroke-linecap=\"round\" stroke-linejoin=\"round\" aria-hidden=\"true\"><path d=\"M4 4l7.07 16.97 2.51-7.39 7.39-2.51L4 4z\" fill=\"var(--white-05)\" /><circle cx=\"20\" cy=\"20\" r=\"2.5\" fill=\"currentColor\" /><path d=\"M12 12 Q 17 12 19 18\" stroke-dasharray=\"3 3\" /></svg>";
  agentElement.appendChild(agentElement2);
  return agentElement;
}
function setEditorText(_0x1b68f3, _0x4223f2 = "") {
  _0x1b68f3.textContent = String(_0x4223f2 || "");
  _0x1b68f3.dispatchEvent?.(new Event("input", {
    bubbles: true
  }));
}
function getEditorText(_0x1fc6ef) {
  return String(_0x1fc6ef?.innerText || _0x1fc6ef?.textContent || "").trim();
}
function truncateUiText(_0xb3347a, _0x2a8323 = 40) {
  const _0x4570e7 = String(_0xb3347a || "").replace(/\s+/g, " ").trim();
  if (_0x4570e7.length <= _0x2a8323) {
    return _0x4570e7;
  } else {
    return _0x4570e7.slice(0, Math.max(0, _0x2a8323 - 3)) + "...";
  }
}
function writeJsonArrayToStorage(_0x135808, _0x3ca38e, _0x3fafe6) {
  try {
    _0x135808?.localStorage?.setItem?.(_0x3ca38e, JSON.stringify(_0x3fafe6));
  } catch {}
}
function normalizeQuickAction(payload = {}, _0x1771b4 = "", _0x10ee9e = getLocale()) {
  const _0x48200e = String(payload.promptKey ? agentPanelText(payload.promptKey, _0x10ee9e) : payload.prompt || "").trim();
  if (!_0x48200e) {
    return null;
  }
  const _0x440fb8 = String(payload.id || _0x1771b4 || "").trim() || "custom-" + Date.now();
  const _0x30ba3c = payload.labelKey ? agentPanelText(payload.labelKey, _0x10ee9e) : payload.label;
  return {
    id: _0x440fb8,
    label: truncateUiText(_0x30ba3c || _0x48200e, 28),
    prompt: _0x48200e,
    custom: payload.custom === true
  };
}
function normalizeQuickActionList(_0x232d90 = [], _0x42aca5 = getLocale()) {
  return _0x232d90.map((_0x4f944f, _0x439892) => normalizeQuickAction(_0x4f944f, "custom-" + _0x439892, _0x42aca5)).filter(Boolean).slice(0, AGENT_CUSTOM_QUICK_ACTION_LIMIT);
}
function getDefaultQuickActions(_0x4f4b79 = getLocale()) {
  return normalizeQuickActionList(AGENT_QUICK_ACTIONS, _0x4f4b79);
}
function getLegacyQuickActions(_0x28af8f = getLocale()) {
  return normalizeQuickActionList(AGENT_LEGACY_QUICK_ACTIONS, _0x28af8f);
}
function isSameQuickActionContent(payload = {}, payload2 = {}) {
  return String(payload.id || "") === String(payload2.id || "") && String(payload.label || "") === String(payload2.label || "") && String(payload.prompt || "") === String(payload2.prompt || "");
}
function mergeSeedQuickActions(_0x513c0c = []) {
  const set = new Set();
  const _0x5bc3e5 = [];
  [...getDefaultQuickActions(), ...normalizeQuickActionList(_0x513c0c)].forEach(_0x3df019 => {
    const _0x216c8b = String(_0x3df019?.id || "").trim();
    if (!_0x216c8b || set.has(_0x216c8b)) {
      return;
    }
    set.add(_0x216c8b);
    _0x5bc3e5.push(_0x3df019);
  });
  return _0x5bc3e5.slice(0, AGENT_CUSTOM_QUICK_ACTION_LIMIT);
}
function migrateQuickActionsToCurrentDefaults(_0x136692 = []) {
  const defaultQuickActions = getDefaultQuickActions();
  const map = new Map(defaultQuickActions.map(_0x3b97d8 => [_0x3b97d8.id, _0x3b97d8]));
  const map2 = new Map(getLegacyQuickActions().map(_0x2e6f2f => [_0x2e6f2f.id, _0x2e6f2f]));
  const _0x3d63db = normalizeQuickActionList(_0x136692).map(_0x201a79 => {
    const _0x438ec1 = map.get(_0x201a79.id);
    const _0x578509 = map2.get(_0x201a79.id);
    if (_0x438ec1 && _0x578509 && isSameQuickActionContent(_0x201a79, _0x578509)) {
      return _0x438ec1;
    }
    return _0x201a79;
  });
  const set = new Set(_0x3d63db.map(_0x6ac9aa => _0x6ac9aa.id));
  defaultQuickActions.forEach(_0x5c825c => {
    if (set.has(_0x5c825c.id)) {
      return;
    }
    if (map2.has(_0x5c825c.id)) {
      return;
    }
    _0x3d63db.push(_0x5c825c);
    set.add(_0x5c825c.id);
  });
  return _0x3d63db.slice(0, AGENT_CUSTOM_QUICK_ACTION_LIMIT);
}
function isKnownDefaultQuickActionContent(_0x35f211 = {}) {
  if (_0x35f211.custom === true) {
    return false;
  }
  return AGENT_PANEL_LOCALES.some(_0xbad612 => [...getDefaultQuickActions(_0xbad612), ...getLegacyQuickActions(_0xbad612)].some(_0x231c49 => isSameQuickActionContent(_0x35f211, _0x231c49)));
}
function localizeStoredDefaultQuickActions(_0xab3ce9 = []) {
  const map = new Map(getDefaultQuickActions().map(_0x2227ae => [_0x2227ae.id, _0x2227ae]));
  return normalizeQuickActionList(_0xab3ce9).map(_0x1aa235 => {
    const _0x52d8e5 = map.get(_0x1aa235.id);
    if (_0x52d8e5 && isKnownDefaultQuickActionContent(_0x1aa235)) {
      return _0x52d8e5;
    } else {
      return _0x1aa235;
    }
  });
}
function readQuickActionsStorage(_0x4b5cc8 = globalThis.window) {
  try {
    const _0x3bc982 = _0x4b5cc8?.localStorage?.getItem?.(AGENT_CUSTOM_QUICK_ACTIONS_STORAGE_KEY);
    if (_0x3bc982 == null) {
      return null;
    }
    const _0x22eef5 = JSON.parse(_0x3bc982);
    if (Array.isArray(_0x22eef5)) {
      return _0x22eef5;
    } else {
      return null;
    }
  } catch {
    return null;
  }
}
function markCustomQuickActionsSeeded(_0x3f7c6e = globalThis.window) {
  try {
    _0x3f7c6e?.localStorage?.setItem?.(AGENT_CUSTOM_QUICK_ACTIONS_SEEDED_STORAGE_KEY, "true");
    _0x3f7c6e?.localStorage?.setItem?.(AGENT_CUSTOM_QUICK_ACTIONS_VERSION_STORAGE_KEY, AGENT_CUSTOM_QUICK_ACTIONS_VERSION);
  } catch {}
}
function seedCustomQuickActionsIfNeeded(_0x3be90a = globalThis.window) {
  try {
    const _0x497d87 = _0x3be90a?.localStorage?.getItem?.(AGENT_CUSTOM_QUICK_ACTIONS_SEEDED_STORAGE_KEY) === "true";
    const _0xfe1870 = _0x3be90a?.localStorage?.getItem?.(AGENT_CUSTOM_QUICK_ACTIONS_VERSION_STORAGE_KEY);
    if (_0x497d87 && _0xfe1870 === AGENT_CUSTOM_QUICK_ACTIONS_VERSION) {
      return;
    }
    const quickActionsStorage = readQuickActionsStorage(_0x3be90a) || [];
    const _0x2d7f38 = _0x497d87 ? migrateQuickActionsToCurrentDefaults(quickActionsStorage) : mergeSeedQuickActions(quickActionsStorage);
    writeJsonArrayToStorage(_0x3be90a, AGENT_CUSTOM_QUICK_ACTIONS_STORAGE_KEY, _0x2d7f38);
    markCustomQuickActionsSeeded(_0x3be90a);
  } catch {}
}
function readCustomQuickActions(_0x1e95fb = globalThis.window) {
  const quickActionsStorage = readQuickActionsStorage(_0x1e95fb);
  if (quickActionsStorage === null) {
    return getDefaultQuickActions();
  } else {
    return localizeStoredDefaultQuickActions(quickActionsStorage);
  }
}
function writeCustomQuickActions(_0x426d23 = [], _0x1069f6 = globalThis.window) {
  const quickActionList = normalizeQuickActionList(_0x426d23);
  writeJsonArrayToStorage(_0x1069f6, AGENT_CUSTOM_QUICK_ACTIONS_STORAGE_KEY, quickActionList);
  markCustomQuickActionsSeeded(_0x1069f6);
  return quickActionList;
}
function inferAgentInputKind(_0x1f2e5a = "") {
  const _0x5dff54 = String(_0x1f2e5a || "").trim();
  if (_0x5dff54.includes("image")) {
    return "image";
  }
  if (_0x5dff54.includes("video")) {
    return "video";
  }
  if (_0x5dff54.includes("audio")) {
    return "audio";
  }
  if (_0x5dff54.includes("text")) {
    return "text";
  }
  return _0x5dff54 || "node";
}
function isLikelyRenderableImageUrl(_0x580ac8 = "") {
  const _0x1eccf2 = String(_0x580ac8 || "").trim().toLowerCase();
  if (!_0x1eccf2) {
    return false;
  }
  if (_0x1eccf2.startsWith("data:image/")) {
    return true;
  }
  return /\.(png|jpe?g|webp|gif|bmp|svg|avif)(\?|#|$)/i.test(_0x1eccf2);
}
function resolveFirstAgentThumbUrl(_0x219cd2 = [], {
  imageLikeOnly = false
} = {}) {
  for (const _0x4c8f50 of _0x219cd2) {
    const agentRenderableMediaUrl = normalizeAgentRenderableMediaUrl(_0x4c8f50);
    if (imageLikeOnly && !isLikelyRenderableImageUrl(agentRenderableMediaUrl)) {
      continue;
    }
    if (agentRenderableMediaUrl) {
      return agentRenderableMediaUrl;
    }
  }
  return "";
}
function getPrimaryVideoItem(_0x28fd9b = {}) {
  const _0x5dd5f8 = Array.isArray(_0x28fd9b.videos) ? _0x28fd9b.videos : [];
  if (_0x5dd5f8.length === 0) {
    return null;
  }
  const _0x2d1bc7 = Number.isFinite(Number(_0x28fd9b.mainVideoIndex)) ? Math.max(0, Math.trunc(Number(_0x28fd9b.mainVideoIndex))) : 0;
  return _0x5dd5f8[_0x2d1bc7] || _0x5dd5f8[0] || null;
}
function resolveAgentInputRefThumbUrl(_0x419c22 = {}, _0x25b7eb = inferAgentInputKind(_0x419c22?.type)) {
  const _0x5c9197 = String(_0x25b7eb || "").trim();
  if (_0x5c9197 === "audio") {
    return resolveFirstAgentThumbUrl([_0x419c22.thumbUrl, _0x419c22.thumbnailUrl, _0x419c22.imageUrl, _0x419c22.coverUrl, _0x419c22.posterUrl, _0x419c22.waveformThumbUrl, _0x419c22.waveformImageUrl, _0x419c22.thumbLocalPath, _0x419c22.posterLocalPath], {
      imageLikeOnly: true
    });
  }
  if (_0x5c9197 === "video") {
    const primaryVideoItem = getPrimaryVideoItem(_0x419c22);
    return resolveFirstAgentThumbUrl([primaryVideoItem?.thumbUrl, primaryVideoItem?.thumbLocalPath, _0x419c22.thumbUrl, _0x419c22.thumbnailUrl, _0x419c22.posterUrl, _0x419c22.videoThumbSrc, _0x419c22.firstFrameUrl, _0x419c22.firstFrameThumbUrl, _0x419c22.imageUrl, _0x419c22.coverUrl, _0x419c22.thumbLocalPath, _0x419c22.posterLocalPath], {
      imageLikeOnly: true
    });
  }
  return resolveFirstAgentThumbUrl([_0x419c22.thumbUrl, _0x419c22.thumbnailUrl, _0x419c22.imageUrl, _0x419c22.src, _0x419c22.coverUrl, _0x419c22.thumbLocalPath, _0x419c22.displayLocalPath, _0x419c22.localPath, _0x419c22.originalLocalPath]);
}
function normalizeAgentInputRefFromNode(node = {}, {
  source = "canvas"
} = {}) {
  const _0x1ec45e = String(node.id || node.nodeId || "").trim();
  if (!_0x1ec45e) {
    return null;
  }
  const _0x2c5af2 = String(node.type || "").trim();
  const _0x1e844d = inferAgentInputKind(_0x2c5af2);
  const _0x3fc93f = truncateUiText(node.name || node.label || node.title || _0x1ec45e, 60);
  const _0x47c9b5 = Number(node.width);
  const _0x545060 = Number(node.height);
  const _0x53cbad = {
    id: _0x1ec45e,
    nodeId: _0x1ec45e,
    type: _0x2c5af2,
    kind: _0x1e844d,
    name: _0x3fc93f,
    label: _0x3fc93f,
    source: source,
    thumbUrl: resolveAgentInputRefThumbUrl(node, _0x1e844d)
  };
  if (Number.isFinite(_0x47c9b5) && _0x47c9b5 > 0) {
    _0x53cbad.width = Math.round(_0x47c9b5);
  }
  if (Number.isFinite(_0x545060) && _0x545060 > 0) {
    _0x53cbad.height = Math.round(_0x545060);
  }
  return _0x53cbad;
}
function isAgentMaterialRef(_0x2e4cda = {}) {
  return ["image", "video", "audio", "text"].includes(String(_0x2e4cda.kind || ""));
}
function getImageFileFromClipboardData(_0x8fb812 = null) {
  const _0x94bce8 = Array.from(_0x8fb812?.files || []);
  const _0x2fdfc6 = _0x94bce8.find(_0x159392 => String(_0x159392?.type || "").startsWith("image/"));
  if (_0x2fdfc6) {
    return _0x2fdfc6;
  }
  const _0x297d0c = Array.from(_0x8fb812?.items || []);
  for (const _0x26230c of _0x297d0c) {
    if (String(_0x26230c?.kind || "") !== "file") {
      continue;
    }
    if (!String(_0x26230c?.type || "").startsWith("image/")) {
      continue;
    }
    const _0x1aafcb = _0x26230c.getAsFile?.();
    if (_0x1aafcb) {
      return _0x1aafcb;
    }
  }
  return null;
}
function normalizePastedImageFile(_0x41c7e7 = null) {
  if (!_0x41c7e7 || !String(_0x41c7e7.type || "").startsWith("image/")) {
    return null;
  }
  if (String(_0x41c7e7.name || "").trim()) {
    return _0x41c7e7;
  }
  try {
    const _0x1ebf89 = String(_0x41c7e7.type || "").split("/")[1] || "png";
    return new File([_0x41c7e7], "agent-paste-image." + _0x1ebf89, {
      type: _0x41c7e7.type
    });
  } catch {
    return _0x41c7e7;
  }
}
function getStoreState(_0xfa4722) {
  return _0xfa4722?.getStateRaw?.() || _0xfa4722?.getState?.() || {};
}
function clampAgentSidebarWidth(_0x731226, _0x2abeaf = globalThis.window?.innerWidth) {
  const _0x1810cb = Number(_0x731226);
  const _0x5bc8dc = Number.isFinite(Number(_0x2abeaf)) ? Math.max(320, Number(_0x2abeaf) - 24) : AGENT_PANEL_WIDTH_LIMITS.max;
  const _0x2f0ddb = Math.min(AGENT_PANEL_WIDTH_LIMITS.max, _0x5bc8dc);
  const _0x50f9b1 = Math.min(AGENT_PANEL_WIDTH_LIMITS.min, _0x2f0ddb);
  return Math.max(_0x50f9b1, Math.min(_0x2f0ddb, _0x1810cb));
}
function readStoredSidebarWidth(_0x707b4c = globalThis.window) {
  const _0x414903 = Number(_0x707b4c?.localStorage?.getItem?.(AGENT_PANEL_WIDTH_STORAGE_KEY));
  if (Number.isFinite(_0x414903) && _0x414903 > 0) {
    return _0x414903;
  } else {
    return null;
  }
}
function writeStoredSidebarWidth(_0x3d5394, _0x2b93d8 = globalThis.window) {
  try {
    _0x2b93d8?.localStorage?.setItem?.(AGENT_PANEL_WIDTH_STORAGE_KEY, String(Math.round(_0x3d5394)));
  } catch {}
}
export function normalizeAgentSidebarWidth(_0x1fcec2, _0x1729fc) {
  return clampAgentSidebarWidth(_0x1fcec2, _0x1729fc);
}
export function normalizeAgentExecutionMode(_0x48a338) {
  if (String(_0x48a338 || "").trim() === "auto") {
    return "auto";
  } else {
    return "manual";
  }
}
export function getAgentExecutionModeLabel(_0x32e050) {
  if (normalizeAgentExecutionMode(_0x32e050) === "auto") {
    return agentPanelText("executionModeAuto");
  } else {
    return agentPanelText("executionModeManual");
  }
}
export function getAgentPlaceholderActionMessage(_0x1889c5) {
  const _0x4f65d3 = PLACEHOLDER_ACTION_MESSAGES[_0x1889c5] || "placeholderFallback";
  return agentPanelText(_0x4f65d3);
}
export function resolveAgentModelLabel(_0x312ef8) {
  const _0x31f497 = String(_0x312ef8 || "").trim();
  if (!_0x31f497) {
    return agentPanelText("modelSelection");
  }
  return findTextModelMenuItem(_0x31f497)?.title || _0x31f497;
}
function getCreateActionLabel(_0x3b1fd7) {
  const _0x47c732 = String(_0x3b1fd7 || "");
  if (_0x47c732 === "ai-image") {
    return agentPanelText("nodeCreateImage");
  }
  if (_0x47c732 === "ai-video") {
    return agentPanelText("nodeCreateVideo");
  }
  if (_0x47c732 === "ai-audio") {
    return agentPanelText("nodeCreateAudio");
  }
  if (_0x47c732 === "ai-text" || _0x47c732 === "source-text") {
    return agentPanelText("nodeCreateText");
  }
  return agentPanelText("nodeCreate");
}
function formatActionSummary(_0x3ef8a9 = {}) {
  if (_0x3ef8a9.label) {
    const _0x4878cc = [];
    if (_0x3ef8a9.promptSummary) {
      _0x4878cc.push("“" + _0x3ef8a9.promptSummary + "”");
    }
    if (Number.isFinite(Number(_0x3ef8a9.args?.gap))) {
      _0x4878cc.push(formatAgentPanelText("gapValue", {
        value: Number(_0x3ef8a9.args.gap)
      }));
    }
    if (_0x4878cc.length) {
      return _0x3ef8a9.label + "：" + _0x4878cc.join("，");
    } else {
      return _0x3ef8a9.label;
    }
  }
  const _0x42b832 = String(_0x3ef8a9.type || "");
  const args = _0x3ef8a9.args || {};
  const _0x760c1b = _0x42b832 === "node.create" ? getCreateActionLabel(args.type) : _0x42b832 === "node.setPrompt" || _0x42b832 === "node.appendPrompt" ? agentPanelText("nodeSetPrompt") : _0x42b832 === "node.setParams" ? agentPanelText("nodeSetParams") : _0x42b832 === "graph.connect" ? agentPanelText("graphConnect") : _0x42b832 === "layout.arrangeRow" ? agentPanelText("layoutArrangeRow") : _0x42b832 === "layout.align" ? agentPanelText("layoutAlign") : _0x42b832 === "generation.run" ? agentPanelText("generate") : _0x42b832 === "generation.runBatch" ? agentPanelText("generateBatch") : _0x42b832 === "node.delete" ? agentPanelText("nodeDelete") : _0x42b832;
  const _0x4b9cc8 = [];
  const prompt = args.prompt || args.text;
  if (prompt) {
    _0x4b9cc8.push("“" + String(prompt).slice(0, 36) + "”");
  }
  if (Number.isFinite(Number(args.gap))) {
    _0x4b9cc8.push(formatAgentPanelText("gapValue", {
      value: Number(args.gap)
    }));
  }
  if (_0x4b9cc8.length) {
    return _0x760c1b + "：" + _0x4b9cc8.join("，");
  } else {
    return _0x760c1b;
  }
}
function readParamControlValue(_0x341f76, _0x54a1fa = {}) {
  const _0x3e4c6d = String(_0x54a1fa.type || "").toLowerCase();
  if (_0x3e4c6d === "toggle") {
    return _0x341f76.checked === true;
  }
  if (_0x3e4c6d === "slider" || _0x3e4c6d === "stepper") {
    const _0x1ec5dc = Number(_0x341f76.value);
    if (Number.isFinite(_0x1ec5dc)) {
      return _0x1ec5dc;
    } else {
      return _0x341f76.value;
    }
  }
  return _0x341f76.value;
}
function getSelectedParamOption(_0x539ae7 = {}) {
  const value = _0x539ae7.value;
  return (Array.isArray(_0x539ae7.options) ? _0x539ae7.options : []).find(_0x2a8e45 => String(_0x2a8e45?.value ?? "") === String(value ?? "")) || null;
}
function getParamOptionLabel(_0x319efc = {}, {
  selected = false
} = {}) {
  const _0x98ce75 = selected ? _0x319efc.displayLabel ?? _0x319efc.selectedLabel ?? _0x319efc.label : _0x319efc.label ?? _0x319efc.selectedLabel ?? _0x319efc.displayLabel;
  return String(_0x98ce75 ?? "");
}
function createParamControl(_0x4d69cc = {}, _0x154eab = null, _0x507687 = null) {
  const _0xc3c7b0 = String(_0x4d69cc.id || "").trim();
  if (!_0xc3c7b0) {
    return null;
  }
  const agentElement = createAgentElement("div", "agent-param-control");
  agentElement.dataset.agentParamId = _0xc3c7b0;
  const _0x5e9bb4 = String(_0x4d69cc.label || "").trim();
  if (!_0x5e9bb4) {
    return null;
  }
  agentElement.appendChild(createAgentElement("span", "agent-param-label", _0x5e9bb4));
  const _0x4d79f1 = String(_0x4d69cc.type || "").toLowerCase();
  let element_ee2891;
  let _0x291f54 = _0x5e9bb4;
  if (Array.isArray(_0x4d69cc.options) && _0x4d69cc.options.length > 0) {
    element_ee2891 = createAgentButton("agent-param-input agent-param-select-trigger", "");
    element_ee2891.value = _0x4d69cc.value;
    element_ee2891.setAttribute("aria-haspopup", "menu");
    element_ee2891.setAttribute("aria-expanded", "false");
    const selectedParamOption = getSelectedParamOption(_0x4d69cc);
    const _0x327b17 = selectedParamOption ? getParamOptionLabel(selectedParamOption, {
      selected: true
    }) : "—";
    _0x291f54 = _0x5e9bb4 + "：" + _0x327b17;
    element_ee2891.append(createAgentElement("span", "agent-param-select-value", _0x327b17), createAgentElement("span", "agent-caret agent-param-select-caret"));
    const _0x176ea3 = element_ee2891.querySelector(".agent-param-select-caret");
    if (_0x176ea3) {
      _0x176ea3.innerHTML = "<svg width=\"10\" height=\"10\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\"><polyline points=\"6 9 12 15 18 9\"></polyline></svg>";
    }
    element_ee2891.addEventListener("click", event_d91a1e => {
      event_d91a1e.preventDefault?.();
      event_d91a1e.stopPropagation?.();
      _0x507687?.({
        trigger: element_ee2891,
        field: _0x4d69cc,
        onSelect: _0x3e5157 => _0x154eab?.(_0xc3c7b0, _0x3e5157, _0x4d69cc)
      });
    });
  } else if (_0x4d79f1 === "toggle") {
    element_ee2891 = createAgentElement("input", "agent-param-input agent-param-checkbox");
    element_ee2891.type = "checkbox";
    element_ee2891.checked = _0x4d69cc.value === true;
  } else {
    element_ee2891 = createAgentElement("input", "agent-param-input agent-param-number");
    element_ee2891.type = _0x4d79f1 === "slider" || _0x4d79f1 === "stepper" ? "number" : "text";
    element_ee2891.value = String(_0x4d69cc.value ?? "");
    if (_0x4d69cc.min !== undefined) {
      element_ee2891.setAttribute("min", _0x4d69cc.min);
    }
    if (_0x4d69cc.max !== undefined) {
      element_ee2891.setAttribute("max", _0x4d69cc.max);
    }
    if (_0x4d69cc.step !== undefined) {
      element_ee2891.setAttribute("step", _0x4d69cc.step);
    }
  }
  element_ee2891.dataset.agentParamId = _0xc3c7b0;
  element_ee2891.setAttribute("aria-label", _0x291f54);
  if (!Array.isArray(_0x4d69cc.options) || _0x4d69cc.options.length === 0) {
    element_ee2891.addEventListener("change", () => {
      _0x154eab?.(_0xc3c7b0, readParamControlValue(element_ee2891, _0x4d69cc), _0x4d69cc);
    });
  }
  agentElement.appendChild(element_ee2891);
  return agentElement;
}
function isAdvancedEditableParam(_0x491c2f = {}) {
  return String(_0x491c2f.placement || "").trim().toLowerCase().endsWith("advanced");
}
function renderEditableParams(element_508e18, _0x15e59a = [], _0x42680b = null, _0x125d1f = null, {
  advancedExpanded = false,
  onAdvancedExpandedChange = null
} = {}) {
  if (!Array.isArray(_0x15e59a) || _0x15e59a.length === 0) {
    return;
  }
  const _0x356b47 = _0x15e59a.filter(isAdvancedEditableParam);
  const _0x111e59 = _0x15e59a.filter(_0x9c1edf => !isAdvancedEditableParam(_0x9c1edf));
  const agentElement = createAgentElement("div", "agent-param-editor");
  agentElement.appendChild(createAgentElement("div", "agent-plan-group-title", agentPanelText("editableParams")));
  const _0x503c5b = (_0x3d0091, _0x4e73cd = "agent-param-list") => {
    if (_0x3d0091.length === 0) {
      return null;
    }
    const agentElement2 = createAgentElement("div", _0x4e73cd);
    _0x3d0091.map(_0x47ace7 => createParamControl(_0x47ace7, _0x42680b, _0x125d1f)).filter(Boolean).forEach(_0xb15b5c => agentElement2.appendChild(_0xb15b5c));
    agentElement.appendChild(agentElement2);
    return agentElement2;
  };
  _0x503c5b(_0x111e59);
  if (_0x356b47.length > 0) {
    const agentElement2 = createAgentElement("button", "agent-param-advanced-toggle advanced-settings-icon-button");
    const _0x1b209b = agentPanelText("advancedSettings");
    agentElement2.type = "button";
    agentElement2.setAttribute("aria-expanded", advancedExpanded ? "true" : "false");
    agentElement2.setAttribute("aria-label", _0x1b209b);
    agentElement2.dataset.tooltip = _0x1b209b;
    const agentElement3 = createAgentElement("span", "agent-param-advanced-icon");
    agentElement3.setAttribute("aria-hidden", "true");
    agentElement3.innerHTML = ADVANCED_SETTINGS_TUNE_ICON_MARKUP;
    agentElement2.append(agentElement3, createAgentElement("span", "agent-param-advanced-caret", "⌄"));
    agentElement2.querySelector(".agent-param-advanced-caret")?.setAttribute("aria-hidden", "true");
    agentElement.appendChild(agentElement2);
    const _0x446343 = _0x503c5b(_0x356b47, "agent-param-list agent-param-advanced-list");
    _0x446343.hidden = !advancedExpanded;
    agentElement2.addEventListener("click", () => {
      const hidden = _0x446343.hidden;
      _0x446343.hidden = !hidden;
      agentElement2.setAttribute("aria-expanded", hidden ? "true" : "false");
      onAdvancedExpandedChange?.(hidden);
    });
  } else {
    onAdvancedExpandedChange?.(false);
  }
  element_508e18.appendChild(agentElement);
}
function renderActionGroup(element_10e332, _0x52db12, _0x1cafca = []) {
  if (!Array.isArray(_0x1cafca) || _0x1cafca.length === 0) {
    return;
  }
  const agentElement = createAgentElement("div", "agent-plan-group");
  agentElement.appendChild(createAgentElement("div", "agent-plan-group-title", _0x52db12));
  const agentElement2 = createAgentElement("div", "agent-plan-list");
  _0x1cafca.forEach(_0x2ed0da => {
    agentElement2.appendChild(createAgentElement("div", "agent-plan-item", formatActionSummary(_0x2ed0da)));
  });
  agentElement.appendChild(agentElement2);
  element_10e332.appendChild(agentElement);
}
function renderTraceSummary(element_3a424e, _0x4f431b, _0x15a2cb = []) {
  if (!Array.isArray(_0x15a2cb) || _0x15a2cb.length === 0) {
    return;
  }
  const agentElement = createAgentElement("div", "agent-plan-group");
  agentElement.appendChild(createAgentElement("div", "agent-plan-group-title", _0x4f431b));
  const agentElement2 = createAgentElement("div", "agent-plan-list");
  _0x15a2cb.forEach(_0x3ce41d => {
    agentElement2.appendChild(createAgentElement("div", "agent-plan-item", _0x3ce41d));
  });
  agentElement.appendChild(agentElement2);
  element_3a424e.appendChild(agentElement);
}
function renderPlanPreview(element_40bb51, _0x52d802, {
  onParamChange = null,
  onOpenParamOptions = null
} = {}) {
  element_40bb51.replaceChildren();
  if (!_0x52d802) {
    delete element_40bb51.dataset.agentAdvancedExpanded;
    element_40bb51.hidden = true;
    return;
  }
  const confirmationSummary = _0x52d802.confirmationSummary || null;
  const _0xcaa6dd = Array.isArray(_0x52d802.actions) ? _0x52d802.actions : [];
  if (!confirmationSummary && _0xcaa6dd.length === 0) {
    element_40bb51.hidden = true;
    return;
  }
  element_40bb51.hidden = false;
  const agentElement = createAgentElement("div", "agent-plan-title", agentPanelText("confirmTitle"));
  const agentElement2 = createAgentElement("div", "agent-plan-body");
  if (confirmationSummary) {
    renderActionGroup(agentElement2, agentPanelText("completed"), confirmationSummary.completedActions || []);
    renderActionGroup(agentElement2, agentPanelText("pending"), confirmationSummary.pendingActions || []);
    renderTraceSummary(agentElement2, agentPanelText("traceSummary"), confirmationSummary.debugTraceSummary || []);
    if (confirmationSummary.generation) {
      const agentElement3 = createAgentElement("div", "agent-plan-meta");
      [[agentPanelText("batchNodes"), Number(confirmationSummary.generation.batchSize || 0) > 1 ? "" + confirmationSummary.generation.batchSize : ""], [agentPanelText("model"), confirmationSummary.generation.modelLabel || confirmationSummary.generation.model || ""], [agentPanelText("prompt"), confirmationSummary.generation.promptSummary || ""], [agentPanelText("inputSource"), confirmationSummary.generation.inputSource || ""]].forEach(([_0x23ff16, _0x1cb7c8]) => {
        if (!_0x1cb7c8) {
          return;
        }
        const agentElement4 = createAgentElement("div", "agent-plan-meta-row");
        agentElement4.append(createAgentElement("span", "agent-plan-meta-label", _0x23ff16), createAgentElement("span", "agent-plan-meta-value", _0x1cb7c8));
        agentElement3.appendChild(agentElement4);
      });
      agentElement2.appendChild(agentElement3);
      renderEditableParams(agentElement2, confirmationSummary.generation.editableParams || [], onParamChange, onOpenParamOptions, {
        advancedExpanded: element_40bb51.dataset.agentAdvancedExpanded === "true",
        onAdvancedExpandedChange: _0x16667b => {
          element_40bb51.dataset.agentAdvancedExpanded = _0x16667b ? "true" : "false";
        }
      });
    }
    if (confirmationSummary.cancelNotice) {
      agentElement2.appendChild(createAgentElement("div", "agent-plan-notice", confirmationSummary.cancelNotice));
    }
  } else {
    const agentElement3 = createAgentElement("div", "agent-plan-list");
    _0xcaa6dd.forEach(_0x1a0a60 => {
      agentElement3.appendChild(createAgentElement("div", "agent-plan-item", formatActionSummary(_0x1a0a60)));
    });
    agentElement2.appendChild(agentElement3);
  }
  element_40bb51.append(agentElement, agentElement2);
}
function renderRecovery(element_296ed7, _0x2500eb, _0xed8f3f, _0x2d7537, _0x1e31ae = null, {
  editor = null,
  setNotice = null
} = {}) {
  element_296ed7.replaceChildren();
  const recovery = _0x2500eb?.recovery || null;
  const _0x224966 = Array.isArray(recovery?.options) ? recovery.options : [];
  element_296ed7.hidden = _0x224966.length === 0;
  if (_0x224966.length === 0) {
    return;
  }
  element_296ed7.appendChild(createAgentElement("div", "agent-recovery-title", agentPanelText("recoveryTitle")));
  const agentElement = createAgentElement("div", "agent-recovery-actions");
  for (const _0x34b66c of _0x224966) {
    const agentElement2 = createAgentElement("button", "agent-recovery-btn", _0x34b66c.label || _0x34b66c.id);
    agentElement2.type = "button";
    agentElement2.dataset.recoveryAction = _0x34b66c.id;
    agentElement2.addEventListener("click", async () => {
      const _0x49c36e = String(_0x34b66c.id || "");
      if (_0x49c36e === "editPrompt") {
        setEditorText(editor, agentPanelText("recoveryEditPromptDraft"));
        editor?.focus?.();
        setNotice?.(agentPanelText("recoveryEditPromptNotice"));
        element_296ed7.hidden = true;
        return;
      }
      if (_0x49c36e === "changeModel") {
        setEditorText(editor, agentPanelText("recoveryChangeModelDraft"));
        editor?.focus?.();
        setNotice?.(agentPanelText("recoveryChangeModelNotice"));
        element_296ed7.hidden = true;
        return;
      }
      if (_0x49c36e === "editRequest") {
        setEditorText(editor, _0x34b66c.draft || "");
        editor?.focus?.();
        setNotice?.(agentPanelText("recoveryEditRequestNotice"));
        element_296ed7.hidden = true;
        return;
      }
      _0x1e31ae?.(true, {
        stoppable: true
      });
      try {
        const _0x55530a = _0x49c36e === "keepPrepared" ? await _0xed8f3f.keepPreparedPlan?.() : _0x49c36e === "retryPlanner" ? await _0xed8f3f.retryPlannerRun?.() : await _0xed8f3f.retryFailedPlan?.();
        _0x2d7537(_0x55530a || {
          ok: false,
          status: "failed",
          reply: "Recovery failed."
        });
      } catch (error_ad0a4a) {
        _0x2d7537({
          ok: false,
          status: "failed",
          reply: error_ad0a4a?.message || "Agent recovery failed."
        });
      } finally {
        _0x1e31ae?.(false, {
          stoppable: false
        });
      }
    });
    agentElement.appendChild(agentElement2);
  }
  element_296ed7.appendChild(agentElement);
}
function formatHistoryTime(_0x8d208c) {
  const date = new Date(Number(_0x8d208c) || Date.now());
  return date.toLocaleString(getLocale(), {
    month: "numeric",
    day: "numeric",
    hour: "2-digit",
    minute: "2-digit"
  });
}
function getLastMessageSummary(_0x2d1622 = {}) {
  const _0x23e1e8 = Array.isArray(_0x2d1622.messages) ? _0x2d1622.messages : [];
  const _0x27074d = _0x23e1e8[_0x23e1e8.length - 1] || null;
  return String(_0x27074d?.content || _0x2d1622.lastPlanSummary || _0x2d1622.title || "").trim();
}
function renderHistory(element_508a02, _0x499e05, {
  onSelect = null,
  onDelete = null
} = {}) {
  element_508a02.replaceChildren();
  const agentElement = createAgentElement("div", "agent-history-title", agentPanelText("historyTitle"));
  const _0x51c6d1 = _0x499e05?.listConversations?.() || [];
  const _0x6b3c82 = _0x499e05?.getActiveConversation?.() || null;
  if (!_0x51c6d1.length) {
    element_508a02.append(agentElement, createAgentElement("div", "agent-history-empty", agentPanelText("historyEmpty")));
    return;
  }
  const agentElement2 = createAgentElement("div", "agent-history-list");
  _0x51c6d1.forEach(_0x50dfbe => {
    const agentElement3 = createAgentElement("div", "agent-history-item");
    agentElement3.dataset.conversationId = _0x50dfbe.id;
    agentElement3.classList.toggle("is-active", _0x50dfbe.id === _0x6b3c82?.id);
    const agentElement4 = createAgentElement("button", "agent-history-main");
    agentElement4.type = "button";
    agentElement4.append(createAgentElement("span", "agent-history-name", _0x50dfbe.title || agentPanelText("newConversationFallback")), createAgentElement("span", "agent-history-time", formatHistoryTime(_0x50dfbe.updatedAt)), createAgentElement("span", "agent-history-content", getLastMessageSummary(_0x50dfbe)));
    agentElement4.addEventListener("click", () => onSelect?.(_0x50dfbe.id));
    const agentButton = createAgentButton("agent-history-delete", "×", {
      title: agentPanelText("historyDelete")
    });
    agentButton.addEventListener("click", event_4fe5eb => {
      event_4fe5eb.preventDefault?.();
      event_4fe5eb.stopPropagation?.();
      onDelete?.(_0x50dfbe.id);
    });
    agentElement3.append(agentElement4, agentButton);
    agentElement2.appendChild(agentElement3);
  });
  element_508a02.append(agentElement, agentElement2);
}
function isAgentPopoverOpen(element_112bad) {
  if (!element_112bad) {
    return false;
  }
  if (element_112bad.classList?.contains("agent-history-popover")) {
    return element_112bad.hidden !== true;
  }
  return element_112bad.classList?.contains("show");
}
function hideAgentPopover(element_27f7d8) {
  if (!element_27f7d8) {
    return;
  }
  if (element_27f7d8.classList?.contains("agent-history-popover")) {
    element_27f7d8.hidden = true;
    element_27f7d8.classList?.remove?.("show");
    return;
  }
  element_27f7d8.classList?.remove?.("show");
  element_27f7d8.agentPopoverTrigger?.setAttribute?.("aria-expanded", "false");
}
function showAgentPopover(element_17e101) {
  if (!element_17e101) {
    return;
  }
  if (element_17e101.classList?.contains("agent-history-popover")) {
    element_17e101.hidden = false;
    element_17e101.classList?.add?.("show");
    return;
  }
  element_17e101.classList?.add?.("show");
  element_17e101.agentPopoverTrigger?.setAttribute?.("aria-expanded", "true");
}
function closeFloatingMenus(_0x18f0ed, _0x33fa97 = null) {
  _0x18f0ed?.querySelectorAll?.(".agent-floating-menu.show, .agent-model-menu.show, .agent-history-popover")?.forEach(_0x4c4438 => {
    if (_0x4c4438 !== _0x33fa97) {
      hideAgentPopover(_0x4c4438);
    }
  });
  if (!_0x33fa97) {
    closeNodeFooterMenus(_0x18f0ed);
  }
}
function setMenuOpen(_0x4bcfae, _0x336aa0, _0x3634e1) {
  closeFloatingMenus(_0x3634e1, _0x336aa0 ? _0x4bcfae : null);
  if (_0x336aa0) {
    showAgentPopover(_0x4bcfae);
  } else {
    hideAgentPopover(_0x4bcfae);
  }
}
function isAgentMenuSurface(_0x4443c5) {
  return !!_0x4443c5?.closest?.(".agent-menu-wrap, .agent-floating-menu, .agent-model-menu, .agent-history-popover, .agent-history-btn");
}
function hasOpenFloatingMenus(_0x250751) {
  return Array.from(_0x250751?.querySelectorAll?.(".agent-floating-menu.show, .agent-model-menu.show, .agent-history-popover") || []).some(isAgentPopoverOpen);
}
export function initAgentPanel({
  runtime: _0x265548,
  modelSettings: _0x4919fb,
  store = null,
  uploadMaterial = null,
  validateDocumentFile = null,
  skillRegistry = null,
  refreshAgentSkills = null,
  installAgentSkill = null,
  deleteAgentSkill = null,
  saveAgentSkill = null,
  fabBtnEl = document.getElementById("fabBtn"),
  root = document.body,
  stateRoot = document.body,
  surface = {},
  replyActions = []
} = {}) {
  if (!_0x265548 || !fabBtnEl || !root) {
    return null;
  }
  const agentElement = createAgentElement("aside", "agent-sidebar");
  agentElement.setAttribute("aria-label", agentPanelText("panelAria"));
  agentElement.setAttribute("aria-hidden", "true");
  agentElement.dataset.readonlyTextSelectionRoot = "true";
  const agentElement2 = createAgentElement("div", "agent-sidebar-resize-handle");
  agentElement2.setAttribute("role", "separator");
  agentElement2.setAttribute("aria-orientation", "vertical");
  agentElement2.setAttribute("aria-label", agentPanelText("resizeAria"));
  agentElement2.tabIndex = 0;
  const agentElement3 = createAgentElement("div", "agent-sidebar-header");
  const agentElement4 = createAgentElement("div", "agent-sidebar-title");
  agentElement4.append(createAgentElement("span", "agent-sidebar-title-main", surface.title || "EZ Canvas Agent"), createAgentElement("span", "agent-sidebar-title-badge", agentPanelText("betaBadge")));
  const agentElement5 = createAgentElement("div", "agent-header-actions");
  const agentButton = createAgentButton("agent-icon-btn agent-new-chat-btn", "", {
    title: agentPanelText("newConversation"),
    icon: agentIconSvg("plus")
  });
  const agentButton2 = createAgentButton("agent-icon-btn agent-history-btn", "", {
    title: agentPanelText("historyTitle"),
    icon: agentIconSvg("history")
  });
  const agentButton3 = createAgentButton("agent-icon-btn agent-close-btn", "", {
    title: agentPanelText("close"),
    icon: agentIconSvg("close")
  });
  agentElement5.append(agentButton, agentButton2, agentButton3);
  agentElement3.append(agentElement4, agentElement5);
  const agentElement6 = createAgentElement("div", "agent-sidebar-main");
  const agentElement7 = createAgentElement("div", "agent-greeting");
  agentElement7.append(createAgentElement("div", "agent-greeting-kicker", surface.kicker || agentPanelText("greetingKicker")), createAgentElement("div", "agent-greeting-title", surface.greeting || agentPanelText("greetingTitle")));
  const agentElement8 = createAgentElement("div", "agent-messages");
  const agentElement9 = createAgentElement("div", "agent-run-steps");
  agentElement9.hidden = true;
  const agentElement10 = createAgentElement("div", "agent-history-popover");
  agentElement10.hidden = true;
  agentElement6.append(agentElement7, agentElement8, agentElement9, agentElement10);
  const agentElement11 = createAgentElement("div", "agent-quick-actions-shell");
  const agentElement12 = createAgentElement("div", "agent-quick-actions");
  agentElement11.appendChild(agentElement12);
  const window = globalThis.window;
  let _0x22a4f8 = null;
  const _0x5ffb95 = () => {
    _0x22a4f8?.close?.();
    _0x22a4f8 = null;
  };
  const _0x521682 = (event, _0x37c1b6) => {
    if (!Array.isArray(_0x37c1b6) || _0x37c1b6.length === 0) {
      return;
    }
    event.preventDefault?.();
    event.stopPropagation?.();
    closeFloatingMenus(agentElement);
    _0x5ffb95();
    _0x22a4f8 = showContextMenu(Number(event.clientX) || 0, Number(event.clientY) || 0, _0x37c1b6, {
      className: "v2-canvas-ctx-menu agent-context-menu",
      ensureItemIcons: true,
      ownerElement: event.target,
      ownerRoot: agentElement
    });
  };
  const _0x27a727 = ({
    trigger: element_5e0643,
    field: _0x32c85d,
    onSelect: _0x4982cc
  } = {}) => {
    if (!element_5e0643 || !Array.isArray(_0x32c85d?.options) || _0x32c85d.options.length === 0) {
      return;
    }
    if (element_5e0643.getAttribute("aria-expanded") === "true") {
      _0x5ffb95();
      return;
    }
    closeFloatingMenus(agentElement);
    _0x5ffb95();
    const _0x2dc43c = _0x32c85d.options.map(_0x31c73e => {
      const paramOptionLabel = getParamOptionLabel(_0x31c73e);
      if (!paramOptionLabel) {
        return null;
      }
      return {
        label: paramOptionLabel,
        checked: String(_0x31c73e?.value ?? "") === String(_0x32c85d.value ?? ""),
        disabled: _0x31c73e?.disabled === true,
        action: () => _0x4982cc?.(_0x31c73e.value),
        paramValue: _0x31c73e.value
      };
    }).filter(Boolean);
    if (_0x2dc43c.length === 0) {
      return;
    }
    const _0x265ad4 = element_5e0643.getBoundingClientRect?.() || {};
    element_5e0643.setAttribute("aria-expanded", "true");
    let _0x574868 = null;
    _0x574868 = showContextMenu(Number(_0x265ad4.left) || 0, (Number(_0x265ad4.bottom) || 0) + 4, _0x2dc43c, {
      className: "v2-canvas-ctx-menu v2-sb-dropdown agent-param-dropdown-menu",
      restoreTarget: element_5e0643,
      ownerElement: element_5e0643,
      ownerRoot: agentElement,
      dismissOnOwnerPointerDown: false,
      ariaLabel: String(_0x32c85d.label || ""),
      onClose: () => {
        element_5e0643.setAttribute("aria-expanded", "false");
        if (_0x22a4f8 === _0x574868) {
          _0x22a4f8 = null;
        }
      }
    });
    _0x22a4f8 = _0x574868;
    _0x574868.menu.dataset.agentParamId = String(_0x32c85d.id || "");
    _0x574868.menu.querySelectorAll?.(".v2-menu-row")?.forEach((_0x30e339, _0x1c58fc) => {
      _0x30e339.dataset.agentParamValue = String(_0x2dc43c[_0x1c58fc]?.paramValue ?? "");
    });
  };
  seedCustomQuickActionsIfNeeded(window);
  function _0x1cc79e() {
    agentElement12.replaceChildren();
    (surface.quickActions || readCustomQuickActions(window)).forEach(payload => {
      const agentButton4 = createAgentButton("agent-quick-card", payload.label, {
        icon: payload.custom === true ? agentIconSvg("wand") : payload.id === "canvas-gap-check" ? agentIconSvg("scan") : payload.id === "storyboard-plan" ? agentIconSvg("flow") : agentIconSvg("wand")
      });
      agentButton4.dataset.prompt = payload.prompt;
      agentElement12.appendChild(agentButton4);
    });
    _0x3ffb01();
  }
  _0x1cc79e();
  const agentElement13 = createAgentElement("div", "agent-custom-panel");
  agentElement13.hidden = true;
  agentElement13.setAttribute("aria-hidden", "true");
  const agentElement14 = createAgentElement("div", "agent-custom-panel-header");
  const agentElement15 = createAgentElement("div", "agent-custom-panel-copy");
  agentElement15.append(createAgentElement("div", "agent-custom-panel-title", agentPanelText("customShortcutPanelTitle")), createAgentElement("div", "agent-custom-panel-desc", agentPanelText("customShortcutPanelDesc")));
  const agentButton4 = createAgentButton("agent-custom-close-btn", "×", {
    title: agentPanelText("customShortcutClose")
  });
  agentElement14.append(agentElement15, agentButton4);
  const agentButton5 = createAgentButton("agent-secondary-btn agent-custom-new-btn", agentPanelText("customShortcutNew"));
  const agentElement16 = createAgentElement("div", "agent-custom-panel-body");
  const agentElement17 = createAgentElement("div", "agent-custom-sidebar");
  const agentElement18 = createAgentElement("div", "agent-custom-list");
  agentElement18.setAttribute("role", "list");
  agentElement17.append(agentButton5, agentElement18);
  const agentElement19 = createAgentElement("div", "agent-custom-editor");
  const agentElement20 = createAgentElement("label", "agent-custom-field");
  agentElement20.appendChild(createAgentElement("span", "agent-custom-label", agentPanelText("customShortcutNameLabel")));
  const agentElement21 = createAgentElement("input", "agent-custom-input");
  agentElement21.type = "text";
  agentElement21.maxLength = 28;
  agentElement21.placeholder = agentPanelText("customShortcutNamePlaceholder");
  agentElement20.appendChild(agentElement21);
  const agentElement22 = createAgentElement("label", "agent-custom-field");
  agentElement22.appendChild(createAgentElement("span", "agent-custom-label", agentPanelText("customShortcutPromptLabel")));
  const agentElement23 = createAgentElement("textarea", "agent-custom-textarea");
  agentElement23.rows = 4;
  agentElement23.placeholder = agentPanelText("customShortcutPromptPlaceholder");
  agentElement22.appendChild(agentElement23);
  const agentElement24 = createAgentElement("div", "agent-custom-editor-actions");
  const agentButton6 = createAgentButton("agent-primary-btn agent-custom-save-btn", agentPanelText("customShortcutSave"));
  agentElement24.append(agentButton6);
  agentElement19.append(agentElement20, agentElement22, agentElement24);
  agentElement16.append(agentElement17, agentElement19);
  agentElement13.append(agentElement14, agentElement16);
  const agentElement25 = createAgentElement("div", "agent-notice");
  agentElement25.hidden = true;
  const agentElement26 = createAgentElement("div", "agent-plan-preview");
  agentElement26.hidden = true;
  const agentElement27 = createAgentElement("div", "agent-options");
  agentElement27.hidden = true;
  const agentElement28 = createAgentElement("div", "agent-recovery");
  agentElement28.hidden = true;
  const agentElement29 = createAgentElement("div", "agent-actions");
  agentElement29.hidden = true;
  const agentButton7 = createAgentButton("agent-primary-btn", agentPanelText("confirmExecute"));
  const agentButton8 = createAgentButton("agent-secondary-btn", agentPanelText("cancel"));
  agentElement29.append(agentButton7, agentButton8);
  const agentElement30 = createAgentElement("form", "agent-compose");
  const agentElement31 = createAgentElement("div", "agent-prompt-panel text-prompt-panel");
  const agentElement32 = createAgentElement("div", "agent-ref-bar node-ref-bar active");
  const agentPromptAttachmentButton = createAgentPromptAttachmentButton({
    title: agentPanelText("addSelectedReference"),
    className: "agent-connect-btn"
  });
  const agentElement33 = createAgentElement("div", "agent-ref-placeholder", agentPanelText("addReference"));
  const agentElement34 = createAgentElement("div", "ref-thumb-container agent-input-ref-list");
  agentElement34.setAttribute("role", "list");
  agentElement32.append(agentPromptAttachmentButton, agentElement33, agentElement34);
  if (surface.textOnly) {
    agentElement32.hidden = true;
  }
  const agentElement35 = createAgentElement("div", "agent-input-wrapper prompt-input-wrapper");
  const agentElement36 = createAgentElement("div", "agent-compose-input prompt-textarea custom-textarea");
  agentElement36.contentEditable = "true";
  agentElement36.spellcheck = false;
  agentElement36.dataset.placeholder = surface.placeholder || agentPanelText("inputPlaceholder");
  agentElement35.appendChild(agentElement36);
  const agentElement37 = createAgentElement("div", "agent-compose-footer prompt-panel-footer");
  const agentElement38 = createAgentElement("div", "agent-compose-left");
  const agentElement39 = createAgentElement("div", "agent-menu-wrap");
  const agentButton9 = createAgentButton("agent-round-btn", "", {
    title: agentPanelText("add"),
    icon: agentIconSvg("plus")
  });
  const agentElement40 = createAgentElement("div", "agent-floating-menu agent-add-menu");
  [["upload", agentPanelText("uploadMaterial"), "upload"], ["document", agentPanelText("readDocument"), "upload"], ["custom", agentPanelText("customShortcutPanelTitle"), "wand"], ["skills", agentPanelText("skillManage"), "skills"]].forEach(([_0x50e52c, _0xe9518e, _0x3c79d3]) => {
    const agentButton10 = createAgentButton("agent-menu-item", _0xe9518e, {
      icon: agentIconSvg(_0x3c79d3)
    });
    agentButton10.dataset.placeholderAction = _0x50e52c;
    agentElement40.appendChild(agentButton10);
  });
  agentElement39.append(agentButton9, agentElement40);
  if (surface.textOnly) {
    agentElement39.hidden = true;
  }
  const _0x11636e = _0x4919fb?.getSettings?.() || {};
  const agentElement41 = createAgentElement("div", "img-model-pills aigen-text-model-selector agent-text-model-selector");
  agentElement41.dataset.aigenTextModelSelector = "";
  const agentElement42 = createAgentElement("div", "agent-menu-wrap agent-model-wrap img-model-wrap");
  const agentButton10 = createAgentButton("agent-pill-btn agent-model-btn img-model-btn-trigger", "", {
    title: agentPanelText("modelSelection")
  });
  const agentElement43 = createAgentElement("span", "agent-model-icon-slot");
  agentElement43.innerHTML = agentIconSvg("model");
  const agentElement44 = createAgentElement("span", "agent-model-label img-model-label", resolveAgentModelLabel(_0x11636e.model));
  const agentElement45 = createAgentElement("span", "agent-caret node-menu-caret");
  agentElement45.innerHTML = "<svg width=\"10\" height=\"10\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\"><polyline points=\"6 9 12 15 18 9\"></polyline></svg>";
  agentButton10.append(agentElement43, agentElement44, agentElement45);
  const agentElement46 = createAgentElement("div", "floating-menu img-model-menu node-model-menu agent-model-menu");
  agentElement46.innerHTML = buildAIGenTextModelMenuMarkup({
    activeModel: _0x11636e.model
  });
  agentElement42.append(agentButton10, agentElement46);
  const agentButton11 = createAgentButton("model-provider-profile-selector-toggle is-hidden", "");
  const agentElement47 = createAgentElement("div", "ui-schema-placement ui-schema-mode-slot");
  agentElement47.dataset.aigenTextUiSchemaModeSlot = "";
  agentElement47.hidden = true;
  agentElement41.append(agentElement42, agentButton11, agentElement47);
  const agentElement48 = createAgentElement("div", "agent-menu-wrap");
  const agentButton12 = createAgentButton("agent-pill-btn agent-mode-btn", "", {
    title: agentPanelText("agentMode"),
    icon: agentIconSvg("mode")
  });
  const agentElement49 = createAgentElement("span", "agent-mode-label", getAgentExecutionModeLabel(_0x11636e.executionMode));
  const agentElement50 = createAgentElement("span", "agent-caret");
  agentElement50.innerHTML = "<svg width=\"10\" height=\"10\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\"><polyline points=\"6 9 12 15 18 9\"></polyline></svg>";
  agentButton12.append(agentElement49, agentElement50);
  const agentElement51 = createAgentElement("div", "agent-floating-menu agent-mode-menu");
  [["manual", getAgentExecutionModeLabel("manual")], ["auto", getAgentExecutionModeLabel("auto")]].forEach(([_0xb32e77, _0x21515c]) => {
    const agentButton13 = createAgentButton("agent-menu-item", _0x21515c, {
      icon: agentIconSvg("check")
    });
    agentButton13.dataset.executionMode = _0xb32e77;
    agentButton13.classList.toggle("active", normalizeAgentExecutionMode(_0x11636e.executionMode) === _0xb32e77);
    agentElement51.appendChild(agentButton13);
  });
  agentElement48.append(agentButton12, agentElement51);
  agentElement48.hidden = true;
  const agentSkillPicker = createAgentSkillPicker({
    registry: skillRegistry,
    text: agentPanelText,
    slashTrigger: agentElement36,
    onSelect: _0x2cfe5d => {
      const _0x14032a = String(_0x2cfe5d?.id || "").trim();
      if (_0x14032a) {
        setEditorText(agentElement36, "$" + _0x14032a + " ");
      }
      setMenuOpen(agentSkillPicker.menu, false, agentElement);
      agentElement36.focus();
    }
  });
  agentElement38.append(agentElement39, agentElement41);
  const agentButton13 = createAgentButton("agent-send-btn", "", {
    title: agentPanelText("send"),
    icon: agentIconSvg("send")
  });
  agentButton13.type = "submit";
  const agentButton14 = createAgentButton("agent-stop-btn", "", {
    title: agentPanelText("stop"),
    icon: agentIconSvg("stop")
  });
  agentButton14.type = "button";
  agentButton14.hidden = true;
  agentElement37.append(agentElement38, agentButton13, agentButton14);
  agentElement31.append(agentElement32, agentElement35, agentElement37, agentSkillPicker.element);
  const agentSkillPanel = createAgentSkillPanel({
    registry: skillRegistry,
    refreshSkills: refreshAgentSkills,
    installSkill: installAgentSkill,
    deleteSkill: deleteAgentSkill,
    saveSkill: saveAgentSkill,
    text: agentPanelText,
    formatText: formatAgentPanelText,
    onInsert: _0x57e0ae => {
      setEditorText(agentElement36, "" + _0x57e0ae + getEditorText(agentElement36));
      agentElement36.focus();
    },
    onUse: _0x458e2a => {
      const _0x5d5b68 = String(_0x458e2a || "").trim();
      const editorText = getEditorText(agentElement36);
      if (_0x5d5b68) {
        const _0x212cad = "$" + _0x5d5b68;
        setEditorText(agentElement36, editorText === _0x212cad || editorText.startsWith(_0x212cad + " ") ? "" + editorText + (editorText === _0x212cad ? " " : "") : "" + _0x212cad + (editorText ? " " + editorText : " "));
      }
      setMenuOpen(agentSkillPicker.menu, false, agentElement);
      agentElement36.focus();
    },
    onCatalogChange: agentSkillPicker.render,
    onNotice: _0x5c3b58,
    windowObject: window
  });
  function _0x3b2b67() {
    _0x50c239(false);
    agentSkillPanel.open();
  }
  const agentComposerAttachmentController = createAgentComposerAttachmentController({
    documentObject: document,
    uploadMaterial: uploadMaterial,
    validateDocumentFile: validateDocumentFile,
    normalizeMaterialNode: _0x1103f0 => normalizeAgentInputRefFromNode(_0x1103f0, {
      source: "upload"
    }),
    addInputRefs: _0x5511cd,
    setBusy: _0x1ad907,
    getBusy: () => _0x69b3e3,
    captureContext: () => agentPanelContinuity.capture(),
    isContextCurrent: _0x2e7f45 => agentPanelContinuity.isCurrent(_0x2e7f45),
    setNotice: _0x5c3b58,
    text: agentPanelText,
    formatText: formatAgentPanelText,
    focusInput: () => agentElement36.focus(),
    onDocumentChange: _0x43043c
  });
  agentElement30.append(agentElement11, agentElement13, agentSkillPanel.element, agentElement26, agentElement27, agentElement28, agentElement29, agentElement31, agentComposerAttachmentController.materialInput, agentComposerAttachmentController.documentInput);
  agentElement.append(agentElement2, agentElement3, agentElement6, agentElement30);
  root.appendChild(agentElement);
  stateRoot.appendChild(agentElement25);
  let _0x3c6208 = null;
  agentButton10.addEventListener("click", () => {
    if (agentElement46.classList.contains("show")) {
      return;
    }
    closeFloatingMenus(agentElement, agentElement46);
    const _0x38915d = _0x4919fb?.getSettings?.() || _0x11636e;
    _0x3c6208?.sync?.(_0x38915d);
  });
  _0x3c6208 = bindAgentModelControls(agentElement41, {
    modelSettings: _0x4919fb,
    initialSettings: _0x11636e,
    documentObject: document
  });
  let _0x69b3e3 = false;
  const agentPanelContinuity = createAgentPanelContinuity({
    getConversation: () => _0x265548.sessionStore?.getActiveConversation?.() || _0x265548.getActiveConversation?.(),
    getHistory: _0xe10870,
    getMessageCount: () => agentElement8.children.length
  });
  let _0x576f7a = null;
  let _0xa85738 = null;
  let _0x1b33f0 = null;
  let _0x1e4a8b = false;
  let _0x2aa431 = null;
  const storedSidebarWidth = readStoredSidebarWidth(window);
  if (storedSidebarWidth) {
    stateRoot.style?.setProperty?.("--agent-sidebar-width", clampAgentSidebarWidth(storedSidebarWidth) + "px");
  }
  function _0x32c721() {
    if (_0x1b33f0 !== null) {
      clearTimeout(_0x1b33f0);
      _0x1b33f0 = null;
    }
  }
  function _0x5c3b58(_0x28027f, {
    sticky = false
  } = {}) {
    _0x32c721();
    const _0x527141 = agentElement.classList.contains("is-open") && _0x265548.sessionStore?.getPersistenceError?.();
    _0x1e4a8b = Boolean(_0x527141);
    if (_0x527141) {
      _0x28027f = _0x527141;
      sticky = true;
    }
    agentElement25.textContent = String(_0x28027f || "");
    agentElement25.hidden = !agentElement25.textContent;
    if (agentElement25.textContent && !sticky) {
      _0x1b33f0 = setTimeout(() => {
        _0x1b33f0 = null;
        agentElement25.textContent = "";
        agentElement25.hidden = true;
      }, AGENT_NOTICE_AUTO_HIDE_MS);
      _0x1b33f0?.unref?.();
    }
  }
  async function _0x4a0617(_0x1cf917 = "") {
    const _0x3ed5a3 = String(_0x1cf917 || "").trim();
    if (!_0x3ed5a3) {
      return false;
    }
    try {
      const clipboard = window?.navigator?.clipboard || globalThis.navigator?.clipboard;
      if (!clipboard?.writeText) {
        throw new Error("Clipboard unavailable");
      }
      await clipboard.writeText(_0x3ed5a3);
      _0x5c3b58(agentPanelText("copyMessageDone"));
      return true;
    } catch {
      _0x5c3b58(agentPanelText("copyMessageFailed"));
      return false;
    }
  }
  function _0x9f10c9(_0x558f57 = "", _0x2b3d7e = "") {
    const _0x1fa730 = String(_0x558f57 || "").trim();
    if (!_0x1fa730) {
      return;
    }
    openImagePreview(_0x1fa730, {
      alt: _0x2b3d7e || agentPanelText("imageResultOpen"),
      sidebarSubmenuOwner: "agent"
    });
  }
  function _0x1731bc(_0x5e8e87 = agentElement) {
    const _0x18d981 = document?.getSelection?.() || window?.getSelection?.() || globalThis.getSelection?.();
    const _0x50486f = String(_0x18d981?.toString?.() || "").trim();
    if (!_0x50486f || _0x18d981?.isCollapsed === true) {
      return "";
    }
    const _0x56cd2e = Number(_0x18d981?.rangeCount) || 0;
    if (_0x56cd2e > 0 && typeof _0x18d981.getRangeAt === "function") {
      for (let _0x249497 = 0; _0x249497 < _0x56cd2e; _0x249497 += 1) {
        const rangeAt = _0x18d981.getRangeAt(_0x249497);
        if (_0x5e8e87.contains(rangeAt.commonAncestorContainer) || _0x5e8e87.contains(rangeAt.startContainer) || _0x5e8e87.contains(rangeAt.endContainer)) {
          return _0x50486f;
        }
      }
      return "";
    }
    if (_0x5e8e87.contains(_0x18d981?.anchorNode) || _0x5e8e87.contains(_0x18d981?.focusNode)) {
      return _0x50486f;
    } else {
      return "";
    }
  }
  function _0x2d1242(event_3b0db6) {
    const _0x2d5cef = _0x1731bc();
    if (!_0x2d5cef) {
      return;
    }
    event_3b0db6.stopPropagation?.();
    if (event_3b0db6.clipboardData?.setData) {
      event_3b0db6.preventDefault?.();
      event_3b0db6.clipboardData.setData("text/plain", _0x2d5cef);
    }
  }
  function _0x78996e() {
    const _0x5a104c = Math.max(0, Number(agentElement12.scrollWidth) || 0);
    const _0xc1c4ca = Number(agentElement12.getBoundingClientRect?.().width) || 0;
    const _0x2f10b3 = Math.max(0, Number(agentElement12.clientWidth) || _0xc1c4ca || Number(agentElement12.offsetWidth) || 0);
    const _0x5a717f = Math.max(0, _0x5a104c - _0x2f10b3);
    const _0x3d6c09 = Math.min(_0x5a717f, Math.max(0, Number(agentElement12.scrollLeft) || 0));
    return {
      clientWidth: _0x2f10b3,
      maxScroll: _0x5a717f,
      scrollLeft: _0x3d6c09,
      scrollWidth: _0x5a104c
    };
  }
  function _0x3ffb01() {
    const {
      maxScroll: maxScroll,
      scrollLeft: scrollLeft
    } = _0x78996e();
    const _0xd5ebba = maxScroll > 1;
    agentElement11.classList.toggle("has-overflow", _0xd5ebba);
    agentElement11.classList.toggle("has-left-fade", _0xd5ebba && scrollLeft > 1);
    agentElement11.classList.toggle("has-right-fade", _0xd5ebba && scrollLeft < maxScroll - 1);
  }
  function _0x156b87(_0x42f0e3) {
    const _0x2e0590 = _0x42f0e3 === true;
    agentElement12.hidden = _0x2e0590;
    agentElement11.hidden = _0x2e0590;
    _0x3ffb01();
  }
  function _0x570337(_0xf77e5b) {
    const {
      maxScroll: maxScroll,
      scrollLeft: scrollLeft
    } = _0x78996e();
    if (maxScroll <= 1) {
      return;
    }
    const _0x2620be = Number(_0xf77e5b?.deltaY) || 0;
    const _0x3289a4 = Number(_0xf77e5b?.deltaX) || 0;
    const _0x1799cc = Math.abs(_0x3289a4) > Math.abs(_0x2620be) && _0x3289a4 !== 0 ? _0x3289a4 : _0x2620be;
    if (!_0x1799cc) {
      return;
    }
    const _0x1142f4 = _0x1799cc < 0 && scrollLeft > 1;
    const _0x57be54 = _0x1799cc > 0 && scrollLeft < maxScroll - 1;
    if (!_0x1142f4 && !_0x57be54) {
      return;
    }
    _0xf77e5b?.preventDefault?.();
    agentElement12.scrollLeft = Math.min(maxScroll, Math.max(0, scrollLeft + _0x1799cc));
    _0x3ffb01();
  }
  function _0x50c239(_0x20ef1a) {
    if (_0x20ef1a) {
      agentElement13.hidden = false;
      agentElement13.setAttribute("aria-hidden", "false");
      agentElement13.classList.remove("is-open");
      agentElement13.offsetWidth;
      agentElement13.classList.add("is-open");
      return;
    }
    agentElement13.classList.remove("is-open");
    agentElement13.setAttribute("aria-hidden", "true");
    agentElement13.hidden = true;
  }
  let _0x32d3ec = false;
  let _0xf866c2 = [];
  let _0x568604 = false;
  let _0x5b3902 = null;
  function _0x1c0f47(element_4a39ef, _0x5426c5) {
    if (!element_4a39ef) {
      return;
    }
    const _0x366044 = String(_0x5426c5 || "");
    if (_0x366044) {
      element_4a39ef.title = _0x366044;
      element_4a39ef.setAttribute?.("aria-label", _0x366044);
    } else {
      element_4a39ef.title = "";
      element_4a39ef.removeAttribute?.("aria-label");
    }
  }
  function _0xdb79f(element_4ef8dc, _0x4a24e6) {
    if (!element_4ef8dc) {
      return;
    }
    const _0x18553f = element_4ef8dc.querySelector?.(".agent-btn-label");
    if (_0x18553f) {
      _0x18553f.textContent = _0x4a24e6;
      return;
    }
    element_4ef8dc.textContent = _0x4a24e6;
  }
  function _0x4c118c() {
    const _0x238f1 = _0x4919fb?.getSettings?.() || _0x11636e;
    agentElement.setAttribute("aria-label", agentPanelText("panelAria"));
    agentElement2.setAttribute("aria-label", agentPanelText("resizeAria"));
    agentElement.querySelector(".agent-sidebar-title-badge").textContent = agentPanelText("betaBadge");
    _0x1c0f47(agentButton, agentPanelText("newConversation"));
    _0x1c0f47(agentButton2, agentPanelText("historyTitle"));
    _0x1c0f47(agentButton3, agentPanelText("close"));
    agentElement7.querySelector(".agent-greeting-kicker").textContent = surface.kicker || agentPanelText("greetingKicker");
    agentElement7.querySelector(".agent-greeting-title").textContent = surface.greeting || agentPanelText("greetingTitle");
    agentElement13.querySelector(".agent-custom-panel-title").textContent = agentPanelText("customShortcutPanelTitle");
    agentElement13.querySelector(".agent-custom-panel-desc").textContent = agentPanelText("customShortcutPanelDesc");
    _0x1c0f47(agentButton4, agentPanelText("customShortcutClose"));
    _0xdb79f(agentButton5, agentPanelText("customShortcutNew"));
    const _0x44b08c = agentElement19.querySelectorAll(".agent-custom-label");
    if (_0x44b08c[0]) {
      _0x44b08c[0].textContent = agentPanelText("customShortcutNameLabel");
    }
    if (_0x44b08c[1]) {
      _0x44b08c[1].textContent = agentPanelText("customShortcutPromptLabel");
    }
    agentElement21.placeholder = agentPanelText("customShortcutNamePlaceholder");
    agentElement23.placeholder = agentPanelText("customShortcutPromptPlaceholder");
    _0xdb79f(agentButton6, agentPanelText("customShortcutSave"));
    _0xdb79f(agentButton7, agentPanelText("confirmExecute"));
    _0xdb79f(agentButton8, agentPanelText("cancel"));
    _0x1c0f47(agentPromptAttachmentButton, agentPanelText("addSelectedReference"));
    agentPromptAttachmentButton.setAttribute?.("data-tooltip", agentPanelText("addSelectedReference"));
    agentElement33.textContent = agentPanelText("addReference");
    agentElement36.dataset.placeholder = surface.placeholder || agentPanelText("inputPlaceholder");
    _0x1c0f47(agentButton9, agentPanelText("add"));
    agentElement40.querySelectorAll(".agent-menu-item").forEach(_0x54c429 => {
      const placeholderAction = _0x54c429.dataset?.placeholderAction;
      if (placeholderAction === "upload") {
        _0xdb79f(_0x54c429, agentPanelText("uploadMaterial"));
      }
      if (placeholderAction === "document") {
        _0xdb79f(_0x54c429, agentPanelText("readDocument"));
      }
      if (placeholderAction === "custom") {
        _0xdb79f(_0x54c429, agentPanelText("customShortcutPanelTitle"));
      }
      if (placeholderAction === "skills") {
        _0xdb79f(_0x54c429, agentPanelText("skillManage"));
      }
    });
    _0x1c0f47(agentButton10, agentPanelText("modelSelection"));
    _0x3c6208?.sync?.(_0x238f1);
    _0x1c0f47(agentButton12, agentPanelText("agentMode"));
    agentElement49.textContent = getAgentExecutionModeLabel(_0x238f1.executionMode);
    agentElement51.querySelectorAll("[data-execution-mode]").forEach(_0x22dccc => {
      _0xdb79f(_0x22dccc, getAgentExecutionModeLabel(_0x22dccc.dataset.executionMode));
    });
    _0x1c0f47(agentButton13, agentPanelText("send"));
    _0x1c0f47(agentButton14, agentPanelText("stop"));
    agentSkillPicker.refreshText();
    agentSkillPanel.refreshText();
    _0x1cc79e();
    _0x43043c();
    if (isAgentPopoverOpen(agentElement10)) {
      renderHistory(agentElement10, _0x265548, {
        onSelect: _0x1eaedf,
        onDelete: _0x3de0cd
      });
    }
    if (!agentElement13.hidden) {
      renderCustomShortcutList();
    }
    if (_0x568604) {
      _0x5c3b58(agentPanelText("materialPickStarted"), {
        sticky: true
      });
    }
  }
  function _0x3fe6af(_0x9facfd = {}) {
    if (_0x9facfd.thumbUrl) {
      const agentElement52 = createAgentElement("img", "ref-thumb-media agent-input-ref-media");
      agentElement52.src = _0x9facfd.thumbUrl;
      agentElement52.alt = _0x9facfd.label || _0x9facfd.nodeId || "";
      agentElement52.draggable = false;
      return agentElement52;
    }
    if (String(_0x9facfd.kind || "") === "audio") {
      const referenceFallbackThumbElement = createReferenceFallbackThumbElement("audio", "ref-thumb-media agent-input-ref-fallback") || createAgentElement("div", "ref-thumb-media ref-thumb-fallback agent-input-ref-fallback");
      referenceFallbackThumbElement.classList?.add?.("agent-input-ref-audio-thumb");
      referenceFallbackThumbElement.textContent = "";
      const agentElement52 = createAgentElement("span", "agent-audio-thumb-bars");
      for (let _0x2ede89 = 0; _0x2ede89 < 9; _0x2ede89 += 1) {
        agentElement52.appendChild(createAgentElement("span", "agent-audio-thumb-bar"));
      }
      referenceFallbackThumbElement.appendChild(agentElement52);
      return referenceFallbackThumbElement;
    }
    const agentElement52 = createAgentElement("div", "ref-thumb-media ref-thumb-fallback agent-input-ref-fallback", String(_0x9facfd.kind || "node").slice(0, 3).toUpperCase());
    agentElement52.setAttribute("aria-hidden", "true");
    return agentElement52;
  }
  function _0x43043c() {
    agentElement34.replaceChildren();
    const _0x18ff46 = [..._0xf866c2, ...agentComposerAttachmentController.getDocumentDisplayRefs()];
    _0x18ff46.forEach(_0x27817a => {
      const agentElement52 = createAgentElement("div", "ref-thumb-wrap agent-input-ref-thumb");
      const _0x13c56e = String(_0x27817a.label || _0x27817a.name || _0x27817a.nodeId || "").trim();
      agentElement52.title = _0x13c56e;
      agentElement52.setAttribute("aria-label", _0x13c56e);
      agentElement52.setAttribute("role", "listitem");
      agentElement52.dataset.inputRefId = _0x27817a.nodeId;
      agentElement52.appendChild(_0x3fe6af(_0x27817a));
      const _0x1500c4 = agentPanelText("removeReference");
      const agentElement53 = createAgentElement("button", "ref-thumb-delete agent-input-ref-remove", "×");
      agentElement53.type = "button";
      agentElement53.title = _0x1500c4;
      agentElement53.setAttribute("aria-label", _0x1500c4);
      agentElement53.dataset.inputRefRemove = _0x27817a.nodeId;
      agentElement52.appendChild(agentElement53);
      agentElement34.appendChild(agentElement52);
    });
    agentElement32.classList.add("active");
    agentElement32.classList.toggle("has-input-refs", _0x18ff46.length > 0);
    agentElement33.hidden = _0x18ff46.length > 0;
  }
  function _0x5511cd(_0x264cc4 = []) {
    const map = new Map(_0xf866c2.map(_0xe758e => [_0xe758e.nodeId, _0xe758e]));
    _0x264cc4.filter(Boolean).forEach(_0x4cd678 => {
      if (!_0x4cd678.nodeId || map.has(_0x4cd678.nodeId)) {
        return;
      }
      map.set(_0x4cd678.nodeId, _0x4cd678);
    });
    _0xf866c2 = Array.from(map.values()).slice(0, AGENT_CONVERSATION_INPUT_REF_LIMIT);
    _0x43043c();
    return _0xf866c2.length;
  }
  function _0x4e59da() {
    _0xf866c2 = [];
    agentComposerAttachmentController.clearDocuments({
      notify: false
    });
    _0x43043c();
  }
  function _0x48bd85({
    clearWhenMissing = false
  } = {}) {
    const pendingClarification = _0x265548?.sessionStore?.getPendingClarification?.() || _0x265548?.sessionStore?.getState?.().pendingClarification || null;
    const _0x38fa06 = (Array.isArray(pendingClarification?.inputRefs) ? pendingClarification.inputRefs : []).filter(_0x6cba49 => String(_0x6cba49?.nodeId || _0x6cba49?.id || "").trim()).map(_0x571d8d => ({
      ..._0x571d8d,
      id: String(_0x571d8d.nodeId || _0x571d8d.id || "").trim(),
      nodeId: String(_0x571d8d.nodeId || _0x571d8d.id || "").trim()
    })).slice(0, AGENT_CONVERSATION_INPUT_REF_LIMIT);
    if (_0x38fa06.length === 0 && !clearWhenMissing) {
      return false;
    }
    _0xf866c2 = _0x38fa06;
    _0x43043c();
    return _0x38fa06.length > 0;
  }
  function _0x3ff026() {
    return document?.getElementById?.("v2-wrap") || null;
  }
  function _0x1ed0e7() {
    return document?.documentElement || globalThis.document?.documentElement || null;
  }
  function _0x32b607() {
    try {
      return createLinkCursor({
        size: getCursorSize()
      });
    } catch {
      return createLinkCursor({
        size: "small"
      });
    }
  }
  function _0x180e76() {
    _0x5b3902?.classList?.remove?.("agent-material-pick-hover");
    _0x5b3902 = null;
  }
  function _0x2c84f8(_0x37a204) {
    if (_0x5b3902 === _0x37a204) {
      return;
    }
    _0x180e76();
    _0x5b3902 = _0x37a204 || null;
    _0x5b3902?.classList?.add?.("agent-material-pick-hover");
  }
  function _0x289dad({
    noticeText = ""
  } = {}) {
    if (!_0x568604) {
      return;
    }
    _0x568604 = false;
    _0x180e76();
    agentElement.classList.remove("is-material-picking");
    agentPromptAttachmentButton.classList.remove("is-picking", "is-connecting-active");
    agentPromptAttachmentButton.setAttribute("aria-pressed", "false");
    const _0x3c507d = _0x3ff026();
    _0x3c507d?.classList?.remove?.("is-connecting", "agent-material-pick-mode");
    const _0x5acfd2 = _0x1ed0e7();
    _0x5acfd2?.classList?.remove?.("is-connecting-mode");
    _0x5acfd2?.style?.removeProperty?.("--connect-cursor");
    document?.removeEventListener?.("click", _0x22ad1e, true);
    document?.removeEventListener?.("pointermove", _0x182c1a, true);
    document?.removeEventListener?.("keydown", _0x1f3253, true);
    if (noticeText) {
      _0x5c3b58(noticeText);
    }
  }
  function _0x275f86({
    toggle = true
  } = {}) {
    if (_0x568604) {
      if (toggle) {
        _0x289dad({
          noticeText: agentPanelText("materialPickCancelled")
        });
      }
      return;
    }
    _0x568604 = true;
    agentElement.classList.add("is-material-picking");
    agentPromptAttachmentButton.classList.add("is-picking", "is-connecting-active");
    agentPromptAttachmentButton.setAttribute("aria-pressed", "true");
    const _0x189262 = _0x3ff026();
    _0x189262?.classList?.add?.("is-connecting", "agent-material-pick-mode");
    const _0x392dd0 = _0x1ed0e7();
    _0x392dd0?.classList?.add?.("is-connecting-mode");
    _0x392dd0?.style?.setProperty?.("--connect-cursor", _0x32b607());
    document?.addEventListener?.("click", _0x22ad1e, true);
    document?.addEventListener?.("pointermove", _0x182c1a, true);
    document?.addEventListener?.("keydown", _0x1f3253, true);
    _0x5c3b58(agentPanelText("materialPickStarted"), {
      sticky: true
    });
  }
  function _0x5b10e0(_0x1e642d) {
    const _0x18491c = _0x1e642d?.closest?.(".v2-node") || null;
    const _0x400afb = String(_0x18491c?.id || "").trim();
    if (!_0x400afb) {
      return {
        nodeEl: null,
        node: null,
        ref: null
      };
    }
    const _0xc05e4e = getStoreState(store).nodes?.[_0x400afb] || null;
    const agentInputRefFromNode = normalizeAgentInputRefFromNode(_0xc05e4e, {
      source: "canvas-pick"
    });
    return {
      nodeEl: _0x18491c,
      node: _0xc05e4e,
      ref: agentInputRefFromNode
    };
  }
  function _0x182c1a(_0xccb77c) {
    if (!_0x568604 || agentElement.contains(_0xccb77c.target)) {
      return;
    }
    const {
      nodeEl: nodeEl,
      ref: ref
    } = _0x5b10e0(_0xccb77c.target);
    _0x2c84f8(nodeEl && isAgentMaterialRef(ref) ? nodeEl : null);
  }
  function _0x22ad1e(event) {
    if (!_0x568604) {
      return;
    }
    if (agentElement.contains(event.target)) {
      return;
    }
    const {
      ref: ref
    } = _0x5b10e0(event.target);
    if (!ref) {
      return;
    }
    event.preventDefault?.();
    event.stopPropagation?.();
    event.stopImmediatePropagation?.();
    if (!isAgentMaterialRef(ref)) {
      _0x5c3b58(agentPanelText("materialPickUnsupported"), {
        sticky: true
      });
      return;
    }
    _0x5511cd([ref]);
    _0x5c3b58(formatAgentPanelText("attachSelected", {
      count: 1
    }), {
      sticky: true
    });
  }
  function _0x1f3253(event) {
    if (!_0x568604 || event.key !== "Escape") {
      return;
    }
    event.preventDefault?.();
    event.stopPropagation?.();
    _0x289dad({
      noticeText: agentPanelText("materialPickCancelled")
    });
  }
  function _0xe87137() {
    const storeState = getStoreState(store);
    const _0x3e703e = Array.isArray(storeState.selectedNodeIds) ? storeState.selectedNodeIds.map(_0x15ce92 => String(_0x15ce92 || "")).filter(Boolean) : [];
    const _0x5dca59 = _0x3e703e.map(_0x481b9a => normalizeAgentInputRefFromNode(storeState.nodes?.[_0x481b9a], {
      source: "canvas-selection"
    })).filter(Boolean);
    const _0x5d9071 = _0x5dca59.filter(isAgentMaterialRef);
    if (_0x5d9071.length === 0) {
      _0x5c3b58(agentPanelText("attachSelectedEmpty"));
      return 0;
    }
    const _0x1b937a = _0xf866c2.length;
    _0x5511cd(_0x5d9071);
    const _0x2a3202 = Math.max(0, _0xf866c2.length - _0x1b937a);
    _0x5c3b58(formatAgentPanelText("attachSelected", {
      count: _0x2a3202 || _0x5d9071.length
    }));
    agentElement36.focus();
    return _0x2a3202 || _0x5d9071.length;
  }
  function _0x433f14({
    toggle = true
  } = {}) {
    if (_0x568604) {
      _0x275f86({
        toggle: toggle
      });
      return 0;
    }
    const _0x30d70f = _0xe87137();
    if (_0x30d70f > 0) {
      return _0x30d70f;
    }
    _0x275f86({
      toggle: false
    });
    return 0;
  }
  let _0x31a1b9 = "";
  function _0x276fa0() {
    const customQuickActions = readCustomQuickActions(window);
    agentElement18.replaceChildren();
    if (customQuickActions.length === 0) {
      const agentElement52 = createAgentElement("div", "agent-custom-empty", agentPanelText("customShortcutEmpty"));
      agentElement18.appendChild(agentElement52);
      return customQuickActions;
    }
    customQuickActions.forEach(payload => {
      const _0x467122 = String(payload.label || payload.prompt || "").trim();
      const agentElement52 = createAgentElement("div", "agent-custom-item");
      const agentButton15 = createAgentButton("agent-custom-item-main", _0x467122);
      const agentButton16 = createAgentButton("agent-custom-item-delete", "×");
      agentElement52.dataset.agentCustomActionId = payload.id;
      agentElement52.setAttribute("role", "listitem");
      agentElement52.classList.toggle("is-active", payload.id === _0x31a1b9);
      agentButton16.setAttribute("aria-label", agentPanelText("customShortcutDelete"));
      agentButton16.dataset.agentCustomDeleteActionId = payload.id;
      agentElement52.append(agentButton15, agentButton16);
      agentElement18.appendChild(agentElement52);
    });
    return customQuickActions;
  }
  function _0x21f7e9(_0x2278bf) {
    const _0x5eb8ab = String(_0x2278bf || "").trim();
    if (!_0x5eb8ab) {
      return null;
    }
    const _0x5a9a4b = readCustomQuickActions(window).find(_0x1672ac => _0x1672ac.id === _0x5eb8ab);
    if (!_0x5a9a4b) {
      return null;
    }
    _0x5a5311(_0x5a9a4b);
    return _0x5a9a4b;
  }
  function _0x5a5311(payload = {}) {
    _0x31a1b9 = String(payload.id || "").trim();
    const _0x59d813 = String(payload.prompt || "").trim();
    agentElement21.value = String(payload.label || "").trim();
    agentElement23.value = _0x59d813;
    _0x276fa0();
    if (!agentElement21.value && _0x59d813) {
      agentElement21.value = truncateUiText(_0x59d813, 18);
    }
  }
  function _0x255e00({
    prefillFromInput = false
  } = {}) {
    _0x50c239(true);
    const customQuickActions = readCustomQuickActions(window);
    const _0x51edeb = prefillFromInput ? getEditorText(agentElement36) : "";
    if (_0x51edeb) {
      _0x5a5311({
        label: truncateUiText(_0x51edeb, 18),
        prompt: _0x51edeb
      });
    } else {
      _0x5a5311(customQuickActions[0] || {});
    }
    agentElement23.focus?.();
  }
  function _0x527c05() {
    const _0x2abffc = String(agentElement23.value || "").trim();
    if (!_0x2abffc) {
      _0x5c3b58(agentPanelText("customShortcutEmpty"));
      agentElement23.focus?.();
      return;
    }
    const _0x4ebd0f = truncateUiText(agentElement21.value || _0x2abffc, 28);
    const customQuickActions = readCustomQuickActions(window);
    const _0x3fd25a = customQuickActions.find(_0xb025d3 => _0xb025d3.id === _0x31a1b9);
    const _0x19fed3 = {
      id: _0x31a1b9 || "custom-" + Date.now(),
      label: _0x4ebd0f,
      prompt: _0x2abffc,
      custom: _0x3fd25a ? _0x3fd25a.custom === true : true
    };
    const index = customQuickActions.findIndex(_0x120f24 => _0x120f24.id === _0x19fed3.id);
    const _0x3cfd03 = index >= 0 ? customQuickActions.map(_0x5c81cc => _0x5c81cc.id === _0x19fed3.id ? _0x19fed3 : _0x5c81cc) : [_0x19fed3, ...customQuickActions.filter(payload => payload.prompt !== _0x2abffc)];
    const _0x30976d = writeCustomQuickActions(_0x3cfd03, window);
    _0x31a1b9 = _0x19fed3.id;
    _0x1cc79e();
    _0x276fa0();
    _0x156b87(agentElement8.children.length > 0);
    _0x5c3b58(agentPanelText("customShortcutSaved"));
    return _0x30976d;
  }
  function _0x40a07a(_0x2b3335) {
    const _0x34f307 = String(_0x2b3335 || "").trim();
    if (!_0x34f307) {
      return [];
    }
    const _0x30ff9f = writeCustomQuickActions(readCustomQuickActions(window).filter(_0x554b90 => _0x554b90.id !== _0x34f307), window);
    _0x1cc79e();
    _0x156b87(agentElement8.children.length > 0);
    if (_0x31a1b9 === _0x34f307) {
      _0x5a5311(_0x30ff9f[0] || {});
    } else {
      _0x276fa0();
    }
    _0x5c3b58(agentPanelText("customShortcutDeleted"));
    return _0x30ff9f;
  }
  function _0xe10870() {
    return _0x265548?.sessionStore?.getHistory?.() || _0x265548?.sessionStore?.getState?.().history || [];
  }
  function _0x4b1fb8() {
    _0x5ffb95();
    renderPlanPreview(agentElement26, null);
    agentElement27.replaceChildren();
    agentElement27.hidden = true;
    agentElement28.replaceChildren();
    agentElement28.hidden = true;
    agentElement29.hidden = true;
  }
  function _0x1dc279(_0x367879 = {}) {
    _0x576f7a?.appendEntry(_0x367879);
  }
  function _0x527774({
    hasMessages: _0x11a62a
  } = {}) {
    const _0x1f9a8f = _0x11a62a ?? agentElement8.children.length > 0;
    agentElement7.hidden = _0x1f9a8f;
    _0x156b87(_0x1f9a8f);
    if (_0x1f9a8f) {
      _0x50c239(false);
    }
  }
  function _0x1dfe59({
    preserveNotice = false
  } = {}) {
    if (!agentElement.classList.contains("is-open")) {
      _0x5c3b58("");
      return;
    }
    if (_0x265548.sessionStore?.getPersistenceError?.()) {
      _0x5c3b58("");
      return;
    }
    const activeConversation = _0x265548?.getActiveConversation?.() || _0x265548?.sessionStore?.getState?.().activeConversation || null;
    if (activeConversation?.hasUnfinishedOperation) {
      _0x5c3b58(agentPanelText("unfinishedNotice"), {
        sticky: true
      });
      return;
    }
    if (!preserveNotice) {
      _0x5c3b58("");
    }
  }
  function _0x914e27({
    preserveNotice = false,
    restorePendingInputRefs = false
  } = {}) {
    _0x4b1fb8();
    const _0x43c755 = _0x265548?.sessionStore?.getState?.() || {};
    _0x576f7a?.render({
      history: _0xe10870(),
      sessionSnapshot: _0x43c755
    });
    const pendingPlan = _0x43c755.pendingPlan || null;
    if (pendingPlan) {
      renderPlanPreview(agentElement26, pendingPlan, {
        onParamChange: _0x295355,
        onOpenParamOptions: _0x27a727
      });
      agentElement29.hidden = false;
    }
    if (restorePendingInputRefs) {
      _0x48bd85({
        clearWhenMissing: true
      });
    }
    _0x390827(_0x265548.getPendingAssistantChoice?.() || _0x43c755.pendingClarification);
    _0x527774();
    _0x1dfe59({
      preserveNotice: preserveNotice
    });
  }
  function _0x5c6129() {
    const _0x19850f = _0xe10870();
    const _0x361570 = Array.isArray(_0x19850f) ? _0x19850f : [];
    _0x576f7a?.renderMessages(_0x361570);
    _0x527774();
    return _0x361570.length > 0;
  }
  function _0x1ad907(_0x57fa9c, {
    stoppable = false
  } = {}) {
    _0x69b3e3 = _0x57fa9c === true;
    if (_0x69b3e3) {
      _0x5ffb95();
    }
    agentElement30.setAttribute("aria-busy", _0x69b3e3 ? "true" : "false");
    agentButton14.setAttribute("aria-busy", _0x69b3e3 && stoppable ? "true" : "false");
    agentButton13.disabled = _0x69b3e3;
    agentButton13.hidden = _0x69b3e3 && stoppable;
    agentButton14.hidden = !_0x69b3e3 || !stoppable;
    agentButton7.disabled = _0x69b3e3;
    agentButton8.disabled = _0x69b3e3;
    agentElement27.querySelectorAll?.(".agent-option-btn")?.forEach(_0x44e88c => {
      _0x44e88c.disabled = _0x69b3e3;
    });
    agentElement28.querySelectorAll?.(".agent-recovery-btn")?.forEach(_0x325ae9 => {
      _0x325ae9.disabled = _0x69b3e3;
    });
    agentElement26.querySelectorAll?.(".agent-param-input")?.forEach(_0x49e541 => {
      _0x49e541.disabled = _0x69b3e3;
    });
    agentElement.classList.toggle("is-busy", _0x69b3e3);
    _0x576f7a?.setBusy(_0x69b3e3);
    _0xa85738?.setBusy();
    if (!_0x69b3e3 && (_0x1e4a8b || _0x265548.sessionStore?.getPersistenceError?.())) {
      _0x5c3b58("");
    }
  }
  function _0xe1b1dd(_0x5e8134) {
    if (!_0x5e8134) {
      _0x2aa431?.();
      agentPanelContinuity.rememberClosed();
    }
    agentElement.classList.toggle("is-open", _0x5e8134);
    agentElement.setAttribute("aria-hidden", _0x5e8134 ? "false" : "true");
    stateRoot.classList?.toggle("agent-sidebar-open", _0x5e8134);
    stateRoot.classList?.toggle("agent-sidebar-collapsed", _0x5e8134 && _0x32d3ec);
    fabBtnEl.classList.toggle("is-agent-open", _0x5e8134);
    if (_0x5e8134) {
      _0x265548.sessionStore?.retryPersistence?.();
      _0x3c6208?.sync?.(_0x4919fb?.getSettings?.() || _0x11636e);
      if (!_0x69b3e3 && !agentPanelContinuity.canResume()) {
        _0x914e27({
          preserveNotice: true,
          restorePendingInputRefs: !agentPanelContinuity.isSameConversation()
        });
      }
      _0x3ffb01();
      if (!_0x32d3ec) {
        (agentElement8.querySelector(".agent-message-edit-input") || agentElement36).focus({
          preventScroll: true
        });
      }
      _0x1dfe59({
        preserveNotice: true
      });
    } else {
      _0x289dad();
      _0x5ffb95();
      closeFloatingMenus(agentElement);
      _0x5c3b58("");
    }
  }
  function _0x14c3a0() {
    _0xe1b1dd(!agentElement.classList.contains("is-open"));
  }
  function _0x85f59b(_0x6be459) {
    _0x32d3ec = _0x6be459 === true;
    agentElement.classList.toggle("is-collapsed", _0x32d3ec);
    stateRoot.classList?.toggle("agent-sidebar-collapsed", _0x32d3ec && agentElement.classList.contains("is-open"));
    if (!_0x32d3ec && agentElement.classList.contains("is-open")) {
      agentElement36.focus({
        preventScroll: true
      });
    }
    if (_0x32d3ec) {
      _0x289dad();
      closeFloatingMenus(agentElement);
      _0x5c3b58("");
    }
  }
  function _0x6a0db0(_0x43873d, {
    persist = false
  } = {}) {
    const _0x491f45 = clampAgentSidebarWidth(_0x43873d);
    stateRoot.style?.setProperty?.("--agent-sidebar-width", _0x491f45 + "px");
    if (persist) {
      writeStoredSidebarWidth(_0x491f45, window);
    }
    _0x3ffb01();
    return _0x491f45;
  }
  function _0x5b75c2(event) {
    event.preventDefault?.();
    event.stopPropagation?.();
    const _0x53ad48 = Number(event.clientX);
    const width = agentElement.getBoundingClientRect?.().width || agentElement.offsetWidth || 0;
    if (!Number.isFinite(_0x53ad48) || !width) {
      return;
    }
    stateRoot.classList?.add?.("agent-sidebar-resizing");
    const _0x52a788 = event_3007da => {
      const _0x11120c = Number(event_3007da.clientX);
      if (!Number.isFinite(_0x11120c)) {
        return;
      }
      _0x6a0db0(width + (_0x53ad48 - _0x11120c));
    };
    const _0x2b51b5 = event_53dd99 => {
      _0x2aa431 = null;
      document?.removeEventListener?.("pointermove", _0x52a788);
      document?.removeEventListener?.("pointerup", _0x2b51b5);
      stateRoot.classList?.remove?.("agent-sidebar-resizing");
      const _0x41f0b6 = Number(event_53dd99.clientX);
      if (Number.isFinite(_0x41f0b6)) {
        _0x6a0db0(width + (_0x53ad48 - _0x41f0b6), {
          persist: true
        });
      }
    };
    _0x2aa431?.();
    _0x2aa431 = () => _0x2b51b5({});
    document?.addEventListener?.("pointermove", _0x52a788);
    document?.addEventListener?.("pointerup", _0x2b51b5);
  }
  function _0xe8d8d9() {
    agentPanelContinuity.invalidate();
    _0x289dad();
    _0x265548.startNewConversation?.();
    _0x914e27({
      preserveNotice: true,
      restorePendingInputRefs: true
    });
    _0x1ad907(false);
    setEditorText(agentElement36, "");
    _0x4e59da();
    _0x50c239(false);
    agentElement10.hidden = true;
    _0x5c3b58(agentPanelText("newConversationNotice"));
  }
  function _0x1eaedf(_0x382e94) {
    if (!_0x265548.switchConversation?.(_0x382e94)) {
      return;
    }
    agentPanelContinuity.invalidate();
    _0x289dad();
    setEditorText(agentElement36, "");
    _0x4e59da();
    _0x50c239(false);
    agentElement10.hidden = true;
    _0x914e27({
      restorePendingInputRefs: true
    });
    _0x1ad907(false);
  }
  function _0x3de0cd(_0x2a4bd7) {
    const _0x367c71 = _0x2a4bd7 === _0x265548.getActiveConversation?.()?.id;
    if (_0x367c71) {
      agentPanelContinuity.invalidate();
      _0x289dad();
    }
    _0x265548.deleteConversation?.(_0x2a4bd7);
    if (_0x367c71) {
      setEditorText(agentElement36, "");
      _0x4e59da();
      _0x50c239(false);
      _0x914e27({
        restorePendingInputRefs: true
      });
      _0x1ad907(false);
    }
    renderHistory(agentElement10, _0x265548, {
      onSelect: _0x1eaedf,
      onDelete: _0x3de0cd
    });
  }
  async function _0x295355(_0x2b0f62, _0x1c1f55) {
    if (typeof _0x265548?.updatePendingGenerationParams !== "function") {
      return;
    }
    const _0x27a64 = agentPanelContinuity.capture();
    _0x1ad907(true);
    try {
      const _0x47f9d3 = await _0x265548.updatePendingGenerationParams({
        params: {
          [_0x2b0f62]: _0x1c1f55
        }
      });
      if (!agentPanelContinuity.isCurrent(_0x27a64) || _0x47f9d3?.stale) {
        return;
      }
      if (_0x47f9d3?.ok && _0x47f9d3.plan) {
        renderPlanPreview(agentElement26, _0x47f9d3.plan, {
          onParamChange: _0x295355,
          onOpenParamOptions: _0x27a727
        });
        _0x576f7a?.acknowledgeSessionState?.();
        _0x5c3b58("");
        return;
      }
      _0x5c3b58(_0x47f9d3?.message || _0x47f9d3?.reply || agentPanelText("paramUpdateFailed"));
    } catch (error_2f1017) {
      if (agentPanelContinuity.isCurrent(_0x27a64)) {
        _0x5c3b58(error_2f1017?.message || agentPanelText("paramUpdateFailed"));
      }
    } finally {
      if (agentPanelContinuity.isCurrent(_0x27a64)) {
        _0x1ad907(false);
      }
    }
  }
  function _0x34461c(_0x3dfb74) {
    if (_0x3dfb74?.stale) {
      return;
    }
    if (_0x3dfb74?.notice) {
      _0x5c3b58(_0x3dfb74.notice);
    }
    if (_0x3dfb74?.reply && !_0x3dfb74.assistantHandled) {
      _0x576f7a.appendMessage("assistant", _0x3dfb74.reply, {
        diagnostic: _0x3dfb74.diagnostic || null
      });
    }
    if (Array.isArray(_0x3dfb74?.taskMessages)) {
      _0x3dfb74.taskMessages.forEach(_0x34d009 => _0x1dc279(_0x34d009));
    }
    agentElement7.hidden = agentElement8.children.length > 0;
    const _0x2de642 = _0x3dfb74?.status === "need_confirmation" ? _0x3dfb74?.plan || null : null;
    renderPlanPreview(agentElement26, _0x2de642, {
      onParamChange: _0x295355,
      onOpenParamOptions: _0x27a727
    });
    _0x390827(_0x3dfb74);
    renderRecovery(agentElement28, _0x3dfb74, _0x265548, _0x34461c, _0x1ad907, {
      editor: agentElement36,
      setNotice: _0x5c3b58
    });
    agentElement29.hidden = _0x3dfb74?.status !== "need_confirmation";
    _0x576f7a.renderRunSteps(_0x265548?.sessionStore?.getState?.() || {});
    _0x48bd85({
      clearWhenMissing: true
    });
    _0x576f7a?.acknowledgeSessionState?.({
      taskMessages: _0x3dfb74?.taskMessages || []
    });
  }
  function _0x390827(_0x2b064a) {
    renderAgentConversationChoices(agentElement27, _0x2b064a, _0x265548, _0x34461c, _0x2ef972 => _0x1ad907(_0x2ef972, {
      stoppable: _0x2ef972 === true
    }), {
      onAnswer: _0x24daae => {
        if (!_0x24daae) {
          return;
        }
        const _0x53a66c = _0xf866c2.slice();
        _0x4e59da();
        _0x576f7a.appendMessage("user", _0x24daae, {
          inputRefs: _0x53a66c
        });
        agentElement7.hidden = true;
      },
      onWaitingStart: () => _0x576f7a.appendWaiting(),
      onWaitingEnd: _0x46ef24 => _0x576f7a.removeWaiting(_0x46ef24)
    });
  }
  async function _0x2f18f7() {
    const editorText = getEditorText(agentElement36);
    if (!editorText) {
      return;
    }
    const _0x36a401 = agentPanelContinuity.capture();
    _0x5c6129();
    _0x5c3b58("");
    _0x289dad();
    const _0x237e42 = _0xf866c2.slice();
    const _0x3b8083 = agentComposerAttachmentController.consumeDocuments();
    const _0xd22b90 = [..._0x237e42, ..._0x3b8083.displayRefs];
    _0x4e59da();
    setEditorText(agentElement36, "");
    _0x50c239(false);
    agentSkillPanel.close();
    _0x156b87(true);
    _0x576f7a.appendMessage("user", editorText, {
      inputRefs: _0xd22b90
    });
    agentElement7.hidden = true;
    agentElement27.hidden = true;
    _0x1ad907(true, {
      stoppable: true
    });
    const _0x12f943 = _0x576f7a.appendWaiting();
    try {
      const _0x3c92de = await _0x265548.handleUserMessage(editorText, {
        inputRefs: _0x237e42,
        ...(_0x3b8083.files.length > 0 ? {
          documentFiles: _0x3b8083.files,
          displayInputRefs: _0xd22b90
        } : {})
      });
      if (agentPanelContinuity.isCurrent(_0x36a401)) {
        _0x34461c(_0x3c92de);
      }
    } catch (error_1578b1) {
      if (!agentPanelContinuity.isCurrent(_0x36a401)) {
        return;
      }
      _0x576f7a.appendMessage("assistant", error_1578b1?.message || "Agent failed.");
    } finally {
      if (agentPanelContinuity.isCurrent(_0x36a401)) {
        const _0x3bd8eb = Boolean(_0x12f943.parentNode);
        _0x576f7a.removeWaiting(_0x12f943);
        if (_0x3bd8eb) {
          _0x1ad907(false);
        }
      }
    }
  }
  const _0x359de1 = event_596d0f => {
    event_596d0f.stopPropagation();
    _0x14c3a0();
  };
  fabBtnEl.addEventListener("click", _0x359de1);
  agentButton3.addEventListener("click", () => _0xe1b1dd(false));
  agentButton.addEventListener("click", _0xe8d8d9);
  agentButton2.addEventListener("click", event_440e53 => {
    event_440e53.stopPropagation?.();
    const _0x5e4a0a = !isAgentPopoverOpen(agentElement10);
    setMenuOpen(agentElement10, _0x5e4a0a, agentElement);
    if (_0x5e4a0a) {
      renderHistory(agentElement10, _0x265548, {
        onSelect: _0x1eaedf,
        onDelete: _0x3de0cd
      });
    }
  });
  agentElement12.addEventListener("click", _0x3872a6 => {
    const _0x291380 = _0x3872a6.target?.closest?.(".agent-quick-card");
    if (!_0x291380) {
      return;
    }
    setEditorText(agentElement36, _0x291380.dataset.prompt || _0x291380.textContent || "");
    agentElement36.focus();
  });
  agentElement12.addEventListener("scroll", _0x3ffb01);
  agentElement12.addEventListener("wheel", _0x570337);
  window?.addEventListener?.("resize", _0x3ffb01);
  agentElement18.addEventListener("click", event => {
    const _0x196854 = event.target?.closest?.("[data-agent-custom-delete-action-id]");
    if (_0x196854) {
      event.preventDefault?.();
      event.stopPropagation?.();
      _0x40a07a(_0x196854.dataset.agentCustomDeleteActionId);
      return;
    }
    const _0x5c02e2 = event.target?.closest?.("[data-agent-custom-action-id]");
    const _0xd5bb6e = String(_0x5c02e2?.dataset?.agentCustomActionId || "").trim();
    _0x21f7e9(_0xd5bb6e);
  });
  agentButton5.addEventListener("click", () => {
    const editorText = getEditorText(agentElement36);
    _0x5a5311(editorText ? {
      label: truncateUiText(editorText, 18),
      prompt: editorText
    } : {});
    agentElement23.focus?.();
  });
  agentButton6.addEventListener("click", _0x527c05);
  agentButton4.addEventListener("click", () => {
    _0x50c239(false);
    agentElement36.focus();
  });
  agentButton9.addEventListener("click", event_35f9a3 => {
    event_35f9a3.stopPropagation();
    setMenuOpen(agentElement40, !agentElement40.classList.contains("show"), agentElement);
  });
  agentElement40.addEventListener("click", event_4081c7 => {
    const _0x416497 = event_4081c7.target?.closest?.("[data-placeholder-action]");
    if (!_0x416497) {
      return;
    }
    event_4081c7.stopPropagation?.();
    const placeholderAction = _0x416497.dataset.placeholderAction;
    if (placeholderAction === "upload") {
      agentComposerAttachmentController.openMaterialPicker();
    } else if (placeholderAction === "document") {
      agentComposerAttachmentController.openDocumentPicker();
    } else if (placeholderAction === "custom") {
      agentSkillPanel.close();
      _0x255e00({
        prefillFromInput: true
      });
    } else if (placeholderAction === "skills") {
      _0x3b2b67();
    }
    agentElement40.classList.remove("show");
  });
  agentPromptAttachmentButton.addEventListener("click", event_485a3c => {
    event_485a3c.stopPropagation?.();
    _0x433f14();
  });
  agentPromptAttachmentButton.addEventListener("keydown", event => {
    if (event.key !== "Enter" && event.key !== " ") {
      return;
    }
    event.preventDefault?.();
    _0x433f14();
  });
  agentElement34.addEventListener("click", _0x121c5c => {
    const _0x21cd7d = _0x121c5c.target?.closest?.("[data-input-ref-remove]");
    const _0x47ec2d = String(_0x21cd7d?.dataset?.inputRefRemove || "").trim();
    if (!_0x47ec2d) {
      return;
    }
    _0xf866c2 = _0xf866c2.filter(_0x57c7e4 => _0x57c7e4.nodeId !== _0x47ec2d);
    agentComposerAttachmentController.removeDocument(_0x47ec2d);
    _0x43043c();
  });
  agentButton12.addEventListener("click", event_290ba7 => {
    if (agentElement48.hidden) {
      return;
    }
    event_290ba7.stopPropagation();
    setMenuOpen(agentElement51, !agentElement51.classList.contains("show"), agentElement);
  });
  agentElement51.addEventListener("click", _0x431993 => {
    const _0x3cb844 = _0x431993.target?.closest?.("[data-execution-mode]");
    if (!_0x3cb844) {
      return;
    }
    const agentExecutionMode = normalizeAgentExecutionMode(_0x3cb844.dataset.executionMode);
    const _0x690271 = _0x4919fb?.updateSettings?.({
      executionMode: agentExecutionMode
    }) || {
      executionMode: agentExecutionMode
    };
    agentElement49.textContent = getAgentExecutionModeLabel(_0x690271.executionMode);
    agentElement51.querySelectorAll("[data-execution-mode]").forEach(element_431c75 => element_431c75.classList.toggle("active", element_431c75.dataset.executionMode === _0x690271.executionMode));
    agentElement51.classList.remove("show");
    _0x5c3b58(agentPanelText("executionModeSaved"));
  });
  agentElement30.addEventListener("submit", event_5160aa => {
    event_5160aa.preventDefault();
    if (_0x69b3e3) {
      return;
    }
    _0x2f18f7();
  });
  agentButton14.addEventListener("click", () => {
    const _0x495880 = _0x265548.stop?.();
    agentElement8.querySelectorAll?.(".agent-message--typing")?.forEach(_0x109cec => _0x576f7a.removeWaiting(_0x109cec));
    _0x1ad907(false);
    _0x5c3b58(_0x495880?.notice || agentPanelText("stopRequested"));
  });
  agentElement36.addEventListener("input", () => {
    if (surface.textOnly) {
      return;
    }
    const _0xf72233 = getEditorText(agentElement36).match(/^\/([^\s]*)$/);
    if (!_0xf72233) {
      setMenuOpen(agentSkillPicker.menu, false, agentElement);
      return;
    }
    agentSkillPanel.close();
    _0x50c239(false);
    agentSkillPicker.openSlash(_0xf72233[1]);
    setMenuOpen(agentSkillPicker.menu, true, agentElement);
  });
  agentElement36.addEventListener("keydown", event => {
    if (isAgentPopoverOpen(agentSkillPicker.menu) && !event.isComposing) {
      if (event.key === "ArrowDown" || event.key === "ArrowUp") {
        event.preventDefault();
        agentSkillPicker.moveActive(event.key === "ArrowUp" ? -1 : 1);
        return;
      }
      if (event.key === "Enter" && !event.shiftKey || event.key === "Tab") {
        event.preventDefault();
        agentSkillPicker.chooseActive();
        return;
      }
      if (event.key === "Escape") {
        event.preventDefault();
        setMenuOpen(agentSkillPicker.menu, false, agentElement);
        agentElement36.focus();
        return;
      }
    }
    if (event.key === "Enter" && !event.shiftKey) {
      event.preventDefault();
      if (_0x69b3e3) {
        return;
      }
      _0x2f18f7();
    }
  });
  agentElement36.addEventListener("paste", event_10417c => {
    if (surface.textOnly) {
      return;
    }
    const pastedImageFile = normalizePastedImageFile(getImageFileFromClipboardData(event_10417c.clipboardData));
    if (!pastedImageFile) {
      return;
    }
    event_10417c.preventDefault?.();
    agentComposerAttachmentController.uploadMaterialFile(pastedImageFile);
  });
  agentElement.addEventListener("copy", _0x2d1242);
  agentElement.addEventListener("contextmenu", _0xb214c => {
    const _0x13f6d5 = _0xb214c.target?.closest?.(".agent-message-media-card");
    if (_0x13f6d5) {
      _0x521682(_0xb214c, [{
        label: agentPanelText("imageResultOpen"),
        icon: "fullscreen",
        shortcutActionId: "context-agent-open-image",
        action: () => _0x9f10c9(_0x13f6d5.dataset.imageUrl || "", _0x13f6d5.dataset.imageName || "")
      }]);
      return;
    }
    const _0xd223d8 = _0xb214c.target?.closest?.(".agent-history-item");
    if (_0xd223d8) {
      const _0x3f5ed7 = String(_0xd223d8.dataset.conversationId || "").trim();
      if (!_0x3f5ed7) {
        return;
      }
      _0x521682(_0xb214c, [{
        label: agentPanelText("historyOpen"),
        icon: "folder-open",
        shortcutActionId: "context-agent-open-history",
        action: () => _0x1eaedf(_0x3f5ed7)
      }, "sep", {
        label: agentPanelText("historyDelete"),
        icon: "delete",
        danger: true,
        shortcutActionId: "context-agent-delete-history",
        action: () => _0x3de0cd(_0x3f5ed7)
      }]);
      return;
    }
    const _0x50b3fd = _0xb214c.target?.closest?.(".agent-message");
    const _0x51fcc4 = _0x50b3fd ? _0x1731bc(_0x50b3fd) : "";
    const _0x7f2eef = _0x51fcc4 || String(_0x50b3fd?.agentMessageCopyText || "").trim();
    if (!_0x7f2eef) {
      return;
    }
    _0x521682(_0xb214c, [{
      label: agentPanelText(_0x51fcc4 ? "copySelection" : "copyMessage"),
      icon: "copy",
      kbd: "Ctrl C",
      shortcutActionId: "copy",
      action: () => void _0x4a0617(_0x7f2eef)
    }]);
  });
  agentElement.addEventListener("pointerdown", event_217ba3 => event_217ba3.stopPropagation());
  agentElement.addEventListener("click", _0x3c830d => {
    if (isAgentMenuSurface(_0x3c830d.target)) {
      return;
    }
    closeFloatingMenus(agentElement);
  });
  const _0x256e50 = _0x33d9df => {
    if (!agentElement.contains(_0x33d9df.target)) {
      closeFloatingMenus(agentElement);
    }
  };
  const _0x5b8971 = event => {
    if (event.key !== "Escape") {
      return;
    }
    if (!hasOpenFloatingMenus(agentElement)) {
      return;
    }
    const isAgentPopoverOpen2 = isAgentPopoverOpen(agentSkillPicker.menu);
    event.preventDefault?.();
    closeFloatingMenus(agentElement);
    if (isAgentPopoverOpen2) {
      agentElement36.focus();
    }
  };
  document?.addEventListener?.("click", _0x256e50);
  document?.addEventListener?.("keydown", _0x5b8971);
  agentElement2.addEventListener("pointerdown", _0x5b75c2);
  agentElement2.addEventListener("keydown", event => {
    if (event.key !== "ArrowLeft" && event.key !== "ArrowRight") {
      return;
    }
    event.preventDefault();
    const width = agentElement.getBoundingClientRect?.().width || agentElement.offsetWidth || 0;
    const _0x987a9c = event.key === "ArrowLeft" ? 24 : -24;
    _0x6a0db0(width + _0x987a9c, {
      persist: true
    });
  });
  agentButton7.addEventListener("click", async () => {
    if (_0x69b3e3) {
      return;
    }
    const _0x1ccbda = agentPanelContinuity.capture();
    const _0xd14517 = agentPanelText("confirmUserMessage");
    _0x576f7a.appendMessage("user", _0xd14517);
    agentElement7.hidden = true;
    agentElement29.hidden = true;
    _0x1ad907(true, {
      stoppable: true
    });
    const _0x4d8d40 = _0x576f7a.appendWaiting();
    try {
      const _0x4b7418 = await _0x265548.confirmPendingPlan({
        displayAnswer: _0xd14517
      });
      if (agentPanelContinuity.isCurrent(_0x1ccbda) && _0x4d8d40.parentNode) {
        _0x34461c(_0x4b7418);
      }
    } catch (error_59705a) {
      if (!agentPanelContinuity.isCurrent(_0x1ccbda) || !_0x4d8d40.parentNode) {
        return;
      }
      _0x576f7a.appendMessage("assistant", error_59705a?.message || "Agent confirmation failed.");
    } finally {
      if (agentPanelContinuity.isCurrent(_0x1ccbda) && _0x4d8d40.parentNode) {
        _0x576f7a.removeWaiting(_0x4d8d40);
        _0x1ad907(false);
      }
    }
  });
  agentButton8.addEventListener("click", () => {
    if (_0x69b3e3) {
      return;
    }
    agentElement29.hidden = true;
    _0x1ad907(true);
    try {
      _0x34461c(_0x265548.cancelPendingPlan());
    } finally {
      _0x1ad907(false);
    }
  });
  _0xa85738 = createAgentConversationActions({
    replyActions: replyActions,
    messagesEl: agentElement8,
    runtime: _0x265548,
    getBusy: () => _0x69b3e3,
    setBusy: _0x1ad907,
    getPresentation: () => _0x576f7a,
    onResult: _0x34461c,
    setNotice: _0x5c3b58
  });
  _0x576f7a = createAgentConversationPresentation({
    messagesEl: agentElement8,
    runStepsEl: agentElement9,
    sessionStore: _0x265548.sessionStore,
    getHistory: _0xe10870,
    onCopy: _0x4a0617,
    onImagePreview: _0x9f10c9,
    copyIconHtml: agentIconSvg("copy"),
    onMessagesChanged: () => {
      _0x527774();
      _0xa85738.render();
      if (!agentElement.classList.contains("is-open")) {
        agentPanelContinuity.rememberClosed();
      }
    },
    onConversationInvalidated: ({
      historyOnly = false
    } = {}) => {
      if (!historyOnly) {
        return _0x914e27({
          preserveNotice: true
        });
      }
      _0x576f7a?.render({
        history: _0xe10870(),
        sessionSnapshot: _0x265548?.sessionStore?.getState?.() || {}
      });
      _0x527774();
    }
  });
  const _0x47d4f5 = onLocaleChange(_0x4c118c);
  _0x914e27({
    restorePendingInputRefs: true
  });
  return {
    panel: agentElement,
    sendMessage: _0x38af8c => {
      if (_0x69b3e3) {
        return;
      }
      setEditorText(agentElement36, _0x38af8c);
      return _0x2f18f7();
    },
    open: () => _0xe1b1dd(true),
    close: () => _0xe1b1dd(false),
    toggle: _0x14c3a0,
    collapse: () => _0x85f59b(true),
    expand: () => _0x85f59b(false),
    reset: _0xe8d8d9,
    setWidth: _0x40cdc7 => _0x6a0db0(_0x40cdc7, {
      persist: true
    }),
    destroy: () => {
      agentPanelContinuity.destroy();
      _0x2aa431?.();
      _0x5ffb95();
      _0x3c6208?.destroy?.();
      agentSkillPicker.destroy();
      agentSkillPanel.destroy();
      _0x576f7a?.destroy?.();
      _0xa85738?.destroy();
      _0x47d4f5();
      _0x289dad();
      agentComposerAttachmentController.clearDocuments({
        notify: false
      });
      _0x32c721();
      document?.removeEventListener?.("click", _0x256e50);
      document?.removeEventListener?.("keydown", _0x5b8971);
      window?.removeEventListener?.("resize", _0x3ffb01);
      fabBtnEl.removeEventListener("click", _0x359de1);
      stateRoot.classList?.remove?.("agent-sidebar-open", "agent-sidebar-collapsed", "agent-sidebar-resizing");
      fabBtnEl.classList?.remove?.("is-agent-open");
      agentElement.remove?.();
      agentElement25.remove?.();
    }
  };
}
