import { renderMarkdownToHtml } from "../../components/aigenText/markdownRenderer.js";
import { localPathToUrl } from "../../utils/localMediaPath.js";
import { formatAgentAssistantMarkdown } from "./agentAssistantMarkdown.js";
import { agentPanelText, formatAgentPanelText } from "./agentPanelText.js";
import { scrollAgentMessageListToEnd } from "./agentConversationScroll.js";
import { createAgentRunStatusPresentation } from "./agentRunStatusPresentation.js";
import { createAgentConversationStreamingPresentation } from "./agentConversationStreamingPresentation.js";
import { createAgentMessageTime } from "./agentMessageTime.js";
export const AGENT_CONVERSATION_INPUT_REF_LIMIT = 12;
export { formatAgentAssistantMarkdown };
function getTaskResultEntryKey(response_15a641 = {}) {
  const _0x27bdcd = String(response_15a641.messageType || response_15a641.type || "").trim();
  if (_0x27bdcd !== "task_result") {
    return "";
  }
  const response_14d088 = response_15a641.task && typeof response_15a641.task === "object" ? response_15a641.task : {};
  const _0x2a1da7 = String(response_14d088.taskId || "").trim();
  const _0x2283cb = String(response_14d088.nodeId || "").trim();
  const _0x4a6043 = String(response_14d088.status || response_15a641.status || "").trim();
  if (!_0x2a1da7 && !_0x2283cb) {
    return "";
  }
  return _0x2a1da7 + "\0" + _0x2283cb + "\0" + _0x4a6043;
}
function createEl(_0x4a9ee7, _0x1f0d08 = "", _0x49e7e3 = "") {
  const element = document.createElement(_0x4a9ee7);
  if (_0x1f0d08) {
    element.className = _0x1f0d08;
  }
  if (_0x49e7e3) {
    element.textContent = _0x49e7e3;
  }
  return element;
}
function normalizeMessageClassSegment(_0x4adc2f = "") {
  return String(_0x4adc2f || "").trim().toLowerCase().replace(/_/g, "-").replace(/[^a-z0-9_-]+/g, "-");
}
export function normalizeAgentRenderableMediaUrl(_0x19dfcb) {
  const _0xb99fee = String(_0x19dfcb || "").trim();
  if (!_0xb99fee) {
    return "";
  }
  if (/^https?:\/\//i.test(_0xb99fee) || _0xb99fee.startsWith("/")) {
    return _0xb99fee;
  }
  if (/^data:image\//i.test(_0xb99fee) && _0xb99fee.length <= 50000) {
    return _0xb99fee;
  }
  return localPathToUrl(_0xb99fee) || "";
}
function normalizeTaskImageMediaItems(_0xbc125a = {}) {
  const media = _0xbc125a?.media;
  if (!media || media.kind !== "image") {
    return [];
  }
  const _0x4d7dc6 = Array.isArray(media.items) && media.items.length > 0 ? media.items : [media];
  return _0x4d7dc6.map(_0x2c82ad => {
    const agentRenderableMediaUrl = normalizeAgentRenderableMediaUrl(_0x2c82ad?.url || _0x2c82ad?.thumbUrl);
    const agentRenderableMediaUrl2 = normalizeAgentRenderableMediaUrl(_0x2c82ad?.thumbUrl || _0x2c82ad?.url);
    if (!agentRenderableMediaUrl && !agentRenderableMediaUrl2) {
      return null;
    }
    return {
      url: agentRenderableMediaUrl || agentRenderableMediaUrl2,
      thumbUrl: agentRenderableMediaUrl2 || agentRenderableMediaUrl,
      name: String(_0x2c82ad?.name || media.name || _0xbc125a.nodeId || "").trim()
    };
  }).filter(Boolean);
}
function buildAgentMessageCopyText(_0x10ceab = "", _0x4a44c4 = null) {
  const _0x6b4fba = [String(_0x10ceab || "").trim()].filter(Boolean);
  const _0x598f1f = _0x4a44c4?.media?.kind === "image" ? Array.isArray(_0x4a44c4.media.items) && _0x4a44c4.media.items.length > 0 ? _0x4a44c4.media.items : [_0x4a44c4.media] : [];
  const _0x5d33bc = String(_0x4a44c4?.media?.name || _0x4a44c4?.nodeId || "").trim();
  if (_0x5d33bc) {
    _0x6b4fba.push("" + agentPanelText("copyMessageNodeLabel") + agentPanelText("copyMessageSeparator") + _0x5d33bc);
  }
  _0x598f1f.forEach((_0x11092d, _0x450467) => {
    const _0x23494b = String(_0x11092d?.url || _0x11092d?.thumbUrl || "").trim();
    if (!_0x23494b) {
      return;
    }
    _0x6b4fba.push("" + agentPanelText("copyMessageImageLabel") + (_0x598f1f.length > 1 ? _0x450467 + 1 : "") + agentPanelText("copyMessageSeparator") + _0x23494b);
  });
  return _0x6b4fba.join("\n");
}
function appendTaskImageMedia(element_e33a8a, _0x36765c = {}, {
  onImagePreview = null
} = {}) {
  const taskImageMediaItems = normalizeTaskImageMediaItems(_0x36765c);
  if (taskImageMediaItems.length === 0) {
    return;
  }
  const el = createEl("div", "agent-message-media-grid");
  el.classList.toggle("is-multiple", taskImageMediaItems.length > 1);
  taskImageMediaItems.forEach((_0xa95322, _0x5b4532) => {
    const el2 = createEl("button", "agent-message-media-card");
    el2.type = "button";
    el2.title = agentPanelText("imageResultOpen");
    el2.setAttribute("aria-label", _0xa95322.name || agentPanelText("imageResultOpen"));
    el2.dataset.imageUrl = _0xa95322.url;
    el2.dataset.imageName = _0xa95322.name || _0x36765c.nodeId || "";
    const el3 = createEl("img", "agent-message-media-image");
    el3.src = _0xa95322.thumbUrl;
    el3.alt = _0xa95322.name || _0x36765c.nodeId || "";
    el3.draggable = false;
    el2.appendChild(el3);
    if (_0xa95322.name) {
      el2.appendChild(createEl("span", "agent-message-media-name", taskImageMediaItems.length > 1 ? _0xa95322.name + " " + (_0x5b4532 + 1) : _0xa95322.name));
    }
    el2.addEventListener("click", event_501324 => {
      event_501324.preventDefault?.();
      event_501324.stopPropagation?.();
      onImagePreview?.(_0xa95322.url, _0xa95322.name || _0x36765c.nodeId || "");
    });
    el.appendChild(el2);
  });
  element_e33a8a.appendChild(el);
}
function appendMessageInputRefs(element_162ca9, _0x260ade = []) {
  const _0x57044a = (Array.isArray(_0x260ade) ? _0x260ade : []).filter(_0x5e5a21 => String(_0x5e5a21?.nodeId || _0x5e5a21?.id || "").trim()).slice(0, AGENT_CONVERSATION_INPUT_REF_LIMIT);
  if (_0x57044a.length === 0) {
    return;
  }
  const el = createEl("div", "agent-message-input-refs");
  el.setAttribute("role", "list");
  _0x57044a.forEach(_0x79d00a => {
    const _0x4357f6 = String(_0x79d00a.nodeId || _0x79d00a.id || "").trim();
    const _0x125079 = String(_0x79d00a.label || _0x79d00a.name || _0x4357f6).trim();
    const el2 = createEl("div", "agent-message-input-ref");
    el2.dataset.inputRefId = _0x4357f6;
    el2.setAttribute("role", "listitem");
    el2.title = _0x125079;
    if (_0x79d00a.thumbUrl) {
      const el3 = createEl("img", "agent-message-input-ref-thumb");
      el3.src = _0x79d00a.thumbUrl;
      el3.alt = _0x125079;
      el3.draggable = false;
      el2.appendChild(el3);
    } else {
      const el3 = createEl("div", "agent-message-input-ref-fallback", String(_0x79d00a.kind || "node").slice(0, 3).toUpperCase());
      el3.setAttribute("aria-hidden", "true");
      el2.appendChild(el3);
    }
    if (_0x125079) {
      el2.appendChild(createEl("span", "agent-message-input-ref-name", _0x125079));
    }
    el.appendChild(el2);
  });
  element_162ca9.appendChild(el);
}
function appendFailureDiagnostic(element_5a3705, _0x38f428 = null) {
  if (!_0x38f428 || typeof _0x38f428 !== "object" || !_0x38f428.summary) {
    return;
  }
  const el = createEl("section", "agent-diagnostic");
  el.hidden = false;
  el.setAttribute("aria-label", agentPanelText("diagnosticTitle"));
  const el2 = createEl("div", "agent-diagnostic-header");
  el2.append(createEl("span", "agent-diagnostic-title", agentPanelText("diagnosticTitle")), createEl("span", "agent-diagnostic-phase", _0x38f428.phaseLabel || _0x38f428.phase || ""));
  const el3 = createEl("div", "agent-diagnostic-summary", _0x38f428.summary);
  const el4 = createEl("div", "agent-diagnostic-meta");
  el4.append(createEl("span", "agent-diagnostic-meta-item", formatAgentPanelText("diagnosticStep", {
    step: Math.max(1, Number(_0x38f428.step || 1))
  })), createEl("span", "agent-diagnostic-meta-item", formatAgentPanelText("diagnosticCompleted", {
    count: Math.max(0, Number(_0x38f428.completedSteps || 0))
  })));
  const el5 = createEl("div", "agent-diagnostic-detail");
  el5.hidden = true;
  if (_0x38f428.detail) {
    el5.appendChild(createEl("div", "", _0x38f428.detail));
  }
  if (_0x38f428.errorCode) {
    el5.appendChild(createEl("code", "agent-diagnostic-code", formatAgentPanelText("diagnosticErrorCode", {
      code: _0x38f428.errorCode
    })));
  }
  const el6 = createEl("button", "agent-diagnostic-toggle", agentPanelText("diagnosticDetails"));
  el6.type = "button";
  el6.setAttribute("aria-expanded", "false");
  el6.addEventListener("click", () => {
    const _0x23d38f = el5.hidden === true;
    el5.hidden = !_0x23d38f;
    el6.setAttribute("aria-expanded", _0x23d38f ? "true" : "false");
    el6.textContent = agentPanelText(_0x23d38f ? "diagnosticDetailsHide" : "diagnosticDetails");
  });
  el.append(el2, el3, el4, el6, el5);
  element_5a3705.appendChild(el);
}
function appendMessageToList(element_4a2912, _0x5f3baa, _0x5b1592, {
  messageType = "text",
  status = "",
  task = null,
  inputRefs = [],
  diagnostic = null,
  onCopy = null,
  onImagePreview = null,
  copyIconHtml = "",
  ts = Date.now()
} = {}) {
  const _0x5dbc00 = String(_0x5f3baa || "") === "user" ? "user" : "assistant";
  const _0x217ec0 = ["agent-message", "agent-message--" + _0x5dbc00];
  const messageClassSegment = normalizeMessageClassSegment(messageType);
  if (messageClassSegment && messageClassSegment !== "text") {
    _0x217ec0.push("agent-message--" + messageClassSegment);
  }
  const messageClassSegment2 = normalizeMessageClassSegment(status);
  if (messageClassSegment2) {
    _0x217ec0.push("agent-message--status-" + messageClassSegment2);
  }
  const el = createEl("div", _0x217ec0.join(" "));
  const _0x496f6f = String(_0x5b1592 || "");
  if (typeof HTMLElement === "undefined" || !(el instanceof HTMLElement)) {
    el.textContent = _0x496f6f;
  }
  const el2 = createEl("div", "agent-message-body");
  el2.textContent = _0x496f6f;
  if (_0x5dbc00 === "assistant" && (!messageClassSegment || messageClassSegment === "text")) {
    el.classList.add("agent-message--rich");
    const _0x59f433 = renderMarkdownToHtml(formatAgentAssistantMarkdown(_0x496f6f));
    if (_0x59f433) {
      el2.innerHTML = _0x59f433;
    }
  }
  const element_2a66cb = _0x5dbc00 === "user" ? createEl("div", "agent-message-bubble") : el;
  if (element_2a66cb !== el) {
    el.appendChild(element_2a66cb);
  }
  element_2a66cb.appendChild(el2);
  appendFailureDiagnostic(element_2a66cb, diagnostic);
  appendMessageInputRefs(element_2a66cb, inputRefs);
  appendTaskImageMedia(element_2a66cb, task, {
    onImagePreview: onImagePreview
  });
  const element_22aded = _0x5dbc00 === "user" ? createEl("div", "agent-message-footer") : null;
  if (element_22aded) {
    const agentMessageTime = createAgentMessageTime(ts);
    if (agentMessageTime) {
      element_22aded.appendChild(agentMessageTime);
    }
    el.appendChild(element_22aded);
  }
  const agentMessageCopyText = buildAgentMessageCopyText(_0x496f6f, task);
  el.agentMessageCopyText = agentMessageCopyText;
  el.agentMessageContent = _0x496f6f;
  if (agentMessageCopyText) {
    const el3 = createEl("button", "agent-message-copy-btn");
    el3.type = "button";
    el3.title = agentPanelText("copyMessage");
    el3.setAttribute("aria-label", agentPanelText("copyMessage"));
    el3.innerHTML = copyIconHtml;
    el3.addEventListener("click", event_1e222f => {
      event_1e222f.preventDefault?.();
      event_1e222f.stopPropagation?.();
      onCopy?.(el.agentMessageCopyText);
    });
    (element_22aded || el).appendChild(el3);
  }
  element_4a2912.appendChild(el);
  scrollAgentMessageListToEnd(element_4a2912);
  return el;
}
function removeElement(_0x19e975) {
  if (!_0x19e975?.parentNode) {
    return;
  }
  if (typeof _0x19e975.remove === "function") {
    _0x19e975.remove();
    return;
  }
  const parentNode = _0x19e975.parentNode;
  const _0x4fde51 = parentNode.children?.indexOf?.(_0x19e975) ?? -1;
  if (_0x4fde51 >= 0) {
    parentNode.children.splice(_0x4fde51, 1);
  }
  _0x19e975.parentNode = null;
}
export function createAgentConversationPresentation({
  messagesEl: element_4d9205,
  runStepsEl: _0x1638dc,
  sessionStore = null,
  getHistory = () => [],
  onCopy = null,
  onImagePreview = null,
  copyIconHtml = "",
  onMessagesChanged = null,
  onConversationInvalidated = null
} = {}) {
  if (!element_4d9205 || !_0x1638dc) {
    throw new TypeError("[agentConversationPresentation] messagesEl and runStepsEl are required");
  }
  let _0x52490f = false;
  let _0x4ad737 = false;
  let _0x4a9f0e = false;
  const set = new Set();
  let _0x5ab0db = false;
  const agentRunStatusPresentation = createAgentRunStatusPresentation({
    root: _0x1638dc
  });
  const agentConversationStreamingPresentation = createAgentConversationStreamingPresentation({
    messagesEl: element_4d9205,
    appendEntry: _0x1c3a7c,
    onSettled: () => {
      _0x4a9f0e = false;
      _0x4ad737 = set.size > 0;
      _0x34c100();
    }
  });
  const _0x544a0a = sessionStore?.subscribeAssistantStream?.(agentConversationStreamingPresentation.handle);
  function _0x34c100() {
    onMessagesChanged?.({
      hasMessages: element_4d9205.children.length > 0
    });
  }
  function _0x38cde8(_0x375cf6, _0x3d046e, _0x5bd917 = {}) {
    const _0x46aecf = appendMessageToList(element_4d9205, _0x375cf6, _0x3d046e, {
      ..._0x5bd917,
      onCopy: _0x5bd917.onCopy || onCopy,
      onImagePreview: _0x5bd917.onImagePreview || onImagePreview,
      copyIconHtml: _0x5bd917.copyIconHtml || copyIconHtml
    });
    _0x34c100();
    return _0x46aecf;
  }
  function _0x1c3a7c(response_466ff6 = {}) {
    return _0x38cde8(response_466ff6.role, response_466ff6.content || response_466ff6.status || "", {
      messageType: response_466ff6.messageType || response_466ff6.type || "text",
      status: response_466ff6.status || "",
      task: response_466ff6.task || null,
      inputRefs: response_466ff6.inputRefs || [],
      diagnostic: response_466ff6.diagnostic || null,
      ts: response_466ff6.ts || null
    });
  }
  function _0x6adc10(_0x1e277a = getHistory()) {
    element_4d9205.replaceChildren();
    (Array.isArray(_0x1e277a) ? _0x1e277a : []).forEach(response_2a79d8 => {
      appendMessageToList(element_4d9205, response_2a79d8.role, response_2a79d8.content || response_2a79d8.status || "", {
        messageType: response_2a79d8.messageType || response_2a79d8.type || "text",
        status: response_2a79d8.status || "",
        task: response_2a79d8.task || null,
        inputRefs: response_2a79d8.inputRefs || [],
        diagnostic: response_2a79d8.diagnostic || null,
        ts: response_2a79d8.ts || null,
        onCopy: onCopy,
        onImagePreview: onImagePreview,
        copyIconHtml: copyIconHtml
      });
    });
    _0x34c100();
  }
  function _0x2c0769(_0x4d9eb5 = {}) {
    agentRunStatusPresentation.render(_0x4d9eb5);
  }
  function _0x403ee8(_0x4e49df = {}) {
    const sessionProjectionParity = _0x4e49df.sessionProjectionParity;
    if (!sessionProjectionParity || typeof sessionProjectionParity !== "object") {
      delete element_4d9205.dataset.sessionProjection;
      delete element_4d9205.dataset.sessionProjectionMismatches;
      return;
    }
    element_4d9205.dataset.sessionProjection = sessionProjectionParity.ok === true ? "matched" : "mismatch";
    if (Array.isArray(sessionProjectionParity.mismatches) && sessionProjectionParity.mismatches.length > 0) {
      element_4d9205.dataset.sessionProjectionMismatches = sessionProjectionParity.mismatches.join(",");
    } else {
      delete element_4d9205.dataset.sessionProjectionMismatches;
    }
  }
  function _0x109a5c({
    history = getHistory(),
    sessionSnapshot = {}
  } = {}) {
    _0x6adc10(history);
    _0x2c0769(sessionSnapshot);
    _0x403ee8(sessionSnapshot);
  }
  function _0x50e24f() {
    const el = createEl("div", "agent-message agent-message--assistant agent-message--typing");
    const el2 = createEl("span", "agent-typing-label", agentPanelText("waiting"));
    const el3 = createEl("span", "agent-typing-dots");
    el3.append(createEl("span"), createEl("span"), createEl("span"));
    el.append(el2, el3);
    element_4d9205.appendChild(el);
    scrollAgentMessageListToEnd(element_4d9205);
    _0x34c100();
    return el;
  }
  function _0x2d8b9c(_0x41c3fe) {
    removeElement(_0x41c3fe);
    _0x34c100();
  }
  function _0x3affbf(_0x410b7e) {
    _0x52490f = _0x410b7e === true;
    if (_0x52490f || !_0x4ad737 || _0x5ab0db) {
      return;
    }
    _0x4ad737 = false;
    _0x4a9f0e = false;
    set.clear();
    onConversationInvalidated?.({
      historyOnly: true
    });
  }
  function _0x536857({
    taskMessages = []
  } = {}) {
    (Array.isArray(taskMessages) ? taskMessages : []).forEach(_0x2007fc => {
      const taskResultEntryKey = getTaskResultEntryKey(_0x2007fc);
      if (taskResultEntryKey) {
        set.delete(taskResultEntryKey);
      }
    });
    _0x4ad737 = _0x4a9f0e || set.size > 0;
  }
  let _0x491caf = true;
  const _0xcd0d33 = sessionStore?.subscribe?.((_0x4c51ed, _0x546229 = {}) => {
    if (_0x491caf) {
      _0x491caf = false;
      return;
    }
    if (_0x5ab0db) {
      return;
    }
    _0x403ee8(_0x4c51ed || {});
    if (_0x546229?.type === "history_replaced") {
      if (!_0x52490f) {
        agentConversationStreamingPresentation.reconcile(getHistory());
      }
      return;
    }
    if (_0x52490f) {
      if (_0x546229?.type === "run_event") {
        _0x2c0769(_0x4c51ed || {});
      }
      const taskResultEntryKey = getTaskResultEntryKey(_0x546229?.entry);
      if (taskResultEntryKey) {
        _0x4ad737 = true;
        set.add(taskResultEntryKey);
      } else if (_0x546229?.type === "history" && _0x546229.entry) {
        _0x4ad737 = true;
        _0x4a9f0e = true;
      }
      return;
    }
    if (_0x546229?.type === "history" && _0x546229.entry) {
      _0x1c3a7c(_0x546229.entry);
      _0x2c0769(_0x4c51ed || {});
      return;
    }
    onConversationInvalidated?.();
  });
  return Object.freeze({
    appendEntry: _0x1c3a7c,
    appendMessage: _0x38cde8,
    appendWaiting: _0x50e24f,
    removeWaiting: _0x2d8b9c,
    render: _0x109a5c,
    renderMessages: _0x6adc10,
    renderRunSteps: _0x2c0769,
    setBusy: _0x3affbf,
    acknowledgeSessionState: _0x536857,
    destroy() {
      _0x5ab0db = true;
      _0x4ad737 = false;
      _0x4a9f0e = false;
      set.clear();
      agentRunStatusPresentation.destroy();
      agentConversationStreamingPresentation.destroy();
      _0x544a0a?.();
      _0xcd0d33?.();
    }
  });
}
